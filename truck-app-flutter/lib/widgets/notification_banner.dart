import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/notification_service.dart';

/// Shows a slide-in banner from the top whenever the current user
/// receives a new (unread) notification in Firestore.
///
/// Usage: wrap your home/main page body with [NotificationBannerWrapper].
class NotificationBannerWrapper extends StatefulWidget {
  final Widget child;
  const NotificationBannerWrapper({super.key, required this.child});

  @override
  State<NotificationBannerWrapper> createState() => _NotificationBannerWrapperState();
}

class _NotificationBannerWrapperState extends State<NotificationBannerWrapper> {
  final _svc = DeliveryNotificationService();
  StreamSubscription<List<Map<String, dynamic>>>? _sub;
  String? _lastSeenId;

  @override
  void initState() {
    super.initState();
    // Wait one frame so the Overlay is ready
    WidgetsBinding.instance.addPostFrameCallback((_) => _startListening());
  }

  void _startListening() {
    _sub = _svc.streamForCurrentUser().listen((notifications) {
      if (notifications.isEmpty) return;
      final latest = notifications.first;
      final id   = latest['id'] as String? ?? '';
      final read = latest['read'] as bool? ?? true;

      // Only show if it's a new unread notification we haven't shown yet
      if (!read && id != _lastSeenId && id.isNotEmpty) {
        _lastSeenId = id;
        _showBanner(latest);
        // Auto-mark as read after 5 s
        Future.delayed(const Duration(seconds: 5), () => _svc.markRead(id));
      }
    });
  }

  void _showBanner(Map<String, dynamic> notification) {
    final overlay = Overlay.of(context);
    late OverlayEntry entry;
    entry = OverlayEntry(
      builder: (_) => _BannerOverlay(
        notification: notification,
        onDismiss: () {
          entry.remove();
        },
      ),
    );
    overlay.insert(entry);
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

// ─── The actual animated banner ──────────────────────────────────────────────
class _BannerOverlay extends StatefulWidget {
  final Map<String, dynamic> notification;
  final VoidCallback onDismiss;

  const _BannerOverlay({required this.notification, required this.onDismiss});

  @override
  State<_BannerOverlay> createState() => _BannerOverlayState();
}

class _BannerOverlayState extends State<_BannerOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<Offset> _slide;
  late Animation<double>  _fade;
  Timer? _autoTimer;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 420));
    _slide = Tween<Offset>(begin: const Offset(0, -1), end: Offset.zero)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));
    _fade = Tween<double>(begin: 0, end: 1)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));

    _ctrl.forward();
    _autoTimer = Timer(const Duration(seconds: 5), _dismiss);
  }

  void _dismiss() async {
    _autoTimer?.cancel();
    await _ctrl.reverse();
    widget.onDismiss();
  }

  @override
  void dispose() {
    _autoTimer?.cancel();
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final type  = widget.notification['type']  as String? ?? '';
    final title = widget.notification['title'] as String? ?? '';
    final body  = widget.notification['body']  as String? ?? '';

    final (color, icon) = _typeStyle(type);

    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: SlideTransition(
        position: _slide,
        child: FadeTransition(
          opacity: _fade,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: GestureDetector(
                onTap: _dismiss,
                onVerticalDragEnd: (d) {
                  if (d.primaryVelocity != null && d.primaryVelocity! < 0) _dismiss();
                },
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A1A1E),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: color.withOpacity(0.4), width: 1.5),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.5), blurRadius: 20, offset: const Offset(0, 8)),
                        BoxShadow(color: color.withOpacity(0.15), blurRadius: 12),
                      ],
                    ),
                    child: Row(
                      children: [
                        // Icon
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: color.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(icon, color: color, size: 22),
                        ),
                        const SizedBox(width: 14),
                        // Text
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                title,
                                style: GoogleFonts.inter(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 3),
                              Text(
                                body,
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  color: Colors.white.withOpacity(0.65),
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        // Dismiss
                        GestureDetector(
                          onTap: _dismiss,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: Icon(Icons.close_rounded, color: Colors.white.withOpacity(0.3), size: 18),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  (Color, IconData) _typeStyle(String type) {
    switch (type) {
      case 'offer_accepted'    : return (const Color(0xFF0066FF), Icons.handshake_rounded);
      case 'arrived_pickup'    : return (const Color(0xFFFF9500), Icons.location_on_rounded);
      case 'trip_started'      : return (const Color(0xFF30D158), Icons.local_shipping_rounded);
      case 'delivery_completed': return (const Color(0xFF34C759), Icons.check_circle_rounded);
      default                  : return (const Color(0xFF636366), Icons.notifications_rounded);
    }
  }
}
