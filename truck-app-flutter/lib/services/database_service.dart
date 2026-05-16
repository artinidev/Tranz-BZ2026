import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../utils/app_logger.dart';

class DatabaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // ==================== OFFERS ====================
  
  Future<String> createOffer(Map<String, dynamic> offerData) async {
    try {
      final dataToSave = {
        ...offerData,
        'status': offerData['status'] ?? 'pending',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      };
      
      final docRef = await _firestore.collection('offers').add(dataToSave);
      return docRef.id;
    } catch (e) {
      AppLogger.error('Create Offer Error', e);
      rethrow;
    }
  }

  Stream<QuerySnapshot> getMyOffers() {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return const Stream.empty();
    return _firestore
        .collection('offers')
        .where('clientId', isEqualTo: uid)
        .snapshots();
  }

  Future<Map<String, dynamic>?> getOffer(String offerId) async {
    try {
      final doc = await _firestore.collection('offers').doc(offerId).get();
      if (doc.exists) {
        final data = doc.data() as Map<String, dynamic>;
        data['id'] = doc.id;
        return data;
      }
      return null;
    } catch (e) {
      AppLogger.error('Get Offer Error', e);
      return null;
    }
  }

  Stream<QuerySnapshot> getAvailableOffers() {
    return _firestore
        .collection('offers')
        .where('status', isEqualTo: 'pending')
        .snapshots();
  }

  Future<void> acceptOffer({
    required String offerId,
  }) async {
    try {
      final driverId = _auth.currentUser?.uid;
      if (driverId == null) throw Exception('Not authenticated');

      await _firestore.collection('offers').doc(offerId).update({
        'driverId': driverId,
        'status': 'accepted',
        'updatedAt': FieldValue.serverTimestamp(),
        'acceptedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      AppLogger.error('Accept Offer Error', e);
      rethrow;
    }
  }

  Future<void> updateOfferStatus({
    required String offerId,
    required String status,
  }) async {
    try {
      await _firestore.collection('offers').doc(offerId).update({
        'status': status,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      AppLogger.error('Update Offer Status Error', e);
      rethrow;
    }
  }

  // ==================== DELIVERIES ====================

  Future<String> createDelivery({
    required String offerId,
    required String clientId,
  }) async {
    try {
      final driverId = _auth.currentUser?.uid;
      if (driverId == null) throw Exception('Not authenticated');

      final docRef = await _firestore.collection('deliveries').add({
        'offerId': offerId,
        'driverId': driverId,
        'clientId': clientId,
        'status': 'navigating_to_pickup',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
      return docRef.id;
    } catch (e) {
      AppLogger.error('Create Delivery Error', e);
      rethrow;
    }
  }

  Future<void> updateDeliveryStatus({
    required String deliveryId,
    required String status,
  }) async {
    try {
      await _firestore.collection('deliveries').doc(deliveryId).update({
        'status': status,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      AppLogger.error('Update Delivery Status Error', e);
      rethrow;
    }
  }

  Stream<QuerySnapshot> getDriverActiveDeliveries() {
    final driverId = _auth.currentUser?.uid;
    if (driverId == null) return const Stream.empty();
    
    return _firestore
        .collection('deliveries')
        .where('driverId', isEqualTo: driverId)
        .where('status', whereIn: ['navigating_to_pickup', 'loading', 'in_transit'])
        .snapshots();
  }

  Stream<QuerySnapshot> getDriverDeliveryHistory() {
    final driverId = _auth.currentUser?.uid;
    if (driverId == null) return const Stream.empty();

    return _firestore
        .collection('deliveries')
        .where('driverId', isEqualTo: driverId)
        .where('status', isEqualTo: 'delivered')
        .snapshots();
  }

  // ==================== DRIVERS LOCATION ====================

  Future<void> updateDriverLocation(double lat, double lng) async {
    try {
      final driverId = _auth.currentUser?.uid;
      if (driverId == null) return; // Silent return if not logged in

      await _firestore.collection('driver_locations').doc(driverId).set({
        'driverId': driverId,
        'latitude': lat,
        'longitude': lng,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      AppLogger.error('Location Update Error', e);
    }
  }

  Stream<DocumentSnapshot> getDriverLocation(String driverId) {
    return _firestore.collection('driver_locations').doc(driverId).snapshots();
  }
}
