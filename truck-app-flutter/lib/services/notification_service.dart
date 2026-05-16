import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// Writes Firestore notification documents for BOTH driver and client
/// at each key delivery event. Any screen that listens to the stream
/// will receive the notification and show an in-app banner.
class DeliveryNotificationService {
  static const _col = 'notifications';

  final _db   = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  String get _driverUid => _auth.currentUser?.uid ?? '';

  String _clientUid(Map<String, dynamic> offer) =>
      (offer['userId'] ?? offer['clientId'] ?? offer['clientUid'] ?? '') as String;

  Future<void> _write({
    required String userId,
    required String title,
    required String body,
    required String type,
    String offerId = '',
  }) async {
    if (userId.isEmpty) return;
    await _db.collection(_col).add({
      'userId'    : userId,
      'title'     : title,
      'body'      : body,
      'type'      : type,
      'offerId'   : offerId,
      'read'      : false,
      'createdAt' : FieldValue.serverTimestamp(),
    });
  }

  // ── Event 1: Driver accepts offer ─────────────────────────────────────────
  Future<void> notifyOfferAccepted(Map<String, dynamic> offer) async {
    final from    = offer['from']    as String? ?? 'pickup';
    final to      = offer['to']      as String? ?? 'destination';
    final oid     = (offer['id']     ?? offer['offerId'] ?? '').toString();
    final company = offer['company'] as String? ?? 'Client';

    // → Driver
    await _write(
      userId  : _driverUid,
      title   : '✅ Offer Accepted',
      body    : 'You accepted the delivery: $from → $to',
      type    : 'offer_accepted',
      offerId : oid,
    );

    // → Client
    final cid = _clientUid(offer);
    if (cid.isNotEmpty) {
      await _write(
        userId  : cid,
        title   : '🚛 Driver Accepted Your Offer',
        body    : 'Your shipment $from → $to has been confirmed.',
        type    : 'offer_accepted',
        offerId : oid,
      );
    }
  }

  // ── Event 2: Driver arrived at pickup ─────────────────────────────────────
  Future<void> notifyArrivedAtPickup(Map<String, dynamic> offer) async {
    final from = offer['from'] as String? ?? 'pickup location';
    final oid  = (offer['id'] ?? offer['offerId'] ?? '').toString();

    await _write(
      userId  : _driverUid,
      title   : '📍 Arrived at Pickup',
      body    : 'You have arrived at $from. Ready to load goods.',
      type    : 'arrived_pickup',
      offerId : oid,
    );

    final cid = _clientUid(offer);
    if (cid.isNotEmpty) {
      await _write(
        userId  : cid,
        title   : '📍 Driver at Your Location',
        body    : 'Your driver has arrived at $from and is ready to load.',
        type    : 'arrived_pickup',
        offerId : oid,
      );
    }
  }

  // ── Event 3: Trip / travel started ───────────────────────────────────────
  Future<void> notifyTripStarted(Map<String, dynamic> offer) async {
    final from = offer['from'] as String? ?? 'origin';
    final to   = offer['to']   as String? ?? 'destination';
    final oid  = (offer['id'] ?? offer['offerId'] ?? '').toString();

    await _write(
      userId  : _driverUid,
      title   : '🚀 Trip Started',
      body    : 'Delivery $from → $to is now underway.',
      type    : 'trip_started',
      offerId : oid,
    );

    final cid = _clientUid(offer);
    if (cid.isNotEmpty) {
      await _write(
        userId  : cid,
        title   : '🚀 Shipment Is On Its Way',
        body    : 'Driver departed from $from heading to $to.',
        type    : 'trip_started',
        offerId : oid,
      );
    }
  }

  // ── Event 4: Delivery completed ───────────────────────────────────────────
  Future<void> notifyDeliveryCompleted(Map<String, dynamic> offer) async {
    final to  = offer['to']  as String? ?? 'destination';
    final oid = (offer['id'] ?? offer['offerId'] ?? '').toString();

    await _write(
      userId  : _driverUid,
      title   : '🎉 Delivery Completed',
      body    : 'You successfully delivered to $to. Great job!',
      type    : 'delivery_completed',
      offerId : oid,
    );

    final cid = _clientUid(offer);
    if (cid.isNotEmpty) {
      await _write(
        userId  : cid,
        title   : '🎉 Shipment Delivered',
        body    : 'Your shipment has been successfully delivered to $to.',
        type    : 'delivery_completed',
        offerId : oid,
      );
    }
  }

  // ── Real-time stream for the current user ─────────────────────────────────
  Stream<List<Map<String, dynamic>>> streamForCurrentUser() {
    final uid = _driverUid;
    if (uid.isEmpty) return const Stream.empty();
    return _db
        .collection(_col)
        .where('userId', isEqualTo: uid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs
            .map((d) => {'id': d.id, ...d.data()})
            .toList());
  }

  // ── Mark a single notification as read ───────────────────────────────────
  Future<void> markRead(String notificationId) async {
    await _db.collection(_col).doc(notificationId).update({'read': true});
  }

  // ── Mark all as read ─────────────────────────────────────────────────────
  Future<void> markAllRead() async {
    final uid = _driverUid;
    if (uid.isEmpty) return;
    final snap = await _db
        .collection(_col)
        .where('userId', isEqualTo: uid)
        .where('read', isEqualTo: false)
        .get();
    final batch = _db.batch();
    for (final doc in snap.docs) {
      batch.update(doc.reference, {'read': true});
    }
    await batch.commit();
  }
}
