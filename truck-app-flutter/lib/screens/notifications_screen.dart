import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/notification_service.dart';
import '../theme/app_theme.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final _svc = DeliveryNotificationService();

  static const Color _bg    = Color(0xFF0C0C0E);
  static const Color _card  = Color(0xFF1A1A1E);
  static const Color _border = Color(0x0FFFFFFF);

  @override
  void initState() {
    super.initState();
    // Mark all as read when screen opens
    Future.delayed(const Duration(seconds: 1), () => _svc.markAllRead());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: Column(
          children: [
            // ── Header ──────────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40, height: 40,
                      decoration: BoxDecoration(
                        color: const Color(0xFF1F1F24),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 18),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      'Notifications',
                      style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white),
                    ),
                  ),
                  // Mark all read
                  GestureDetector(
                    onTap: () async {
                      await _svc.markAllRead();
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('All marked as read', style: GoogleFonts.inter(color: Colors.white)),
                            backgroundColor: AppTheme.primaryBlue,
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                        );
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryBlue.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppTheme.primaryBlue.withOpacity(0.3)),
                      ),
                      child: Text(
                        'Mark all read',
                        style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: AppTheme.primaryBlue),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ── Live list ────────────────────────────────────────────────────
            Expanded(
              child: StreamBuilder<List<Map<String, dynamic>>>(
                stream: _svc.streamForCurrentUser(),
                builder: (context, snap) {
                  if (snap.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator(color: AppTheme.primaryBlue));
                  }

                  final items = snap.data ?? [];

                  if (items.isEmpty) {
                    return _buildEmpty();
                  }

                  return ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                    itemCount: items.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, i) => _buildItem(items[i]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Single notification card ─────────────────────────────────────────────
  Widget _buildItem(Map<String, dynamic> n) {
    final id    = n['id']    as String? ?? '';
    final title = n['title'] as String? ?? '';
    final body  = n['body']  as String? ?? '';
    final type  = n['type']  as String? ?? '';
    final read  = n['read']  as bool?   ?? true;
    final ts    = n['createdAt'] as Timestamp?;
    final time  = ts != null ? _formatTime(ts.toDate()) : '';

    final (color, icon) = _typeStyle(type);

    return GestureDetector(
      onTap: () => _svc.markRead(id),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: read ? _card : _card.withOpacity(0.95),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: read ? _border : color.withOpacity(0.35),
            width: read ? 1 : 1.5,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon
            Container(
              width: 44, height: 44,
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(width: 12),
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: read ? FontWeight.w500 : FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      if (!read)
                        Container(
                          width: 8, height: 8,
                          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    body,
                    style: GoogleFonts.inter(fontSize: 13, color: Colors.white.withOpacity(0.6)),
                  ),
                  if (time.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      time,
                      style: GoogleFonts.inter(fontSize: 11, color: Colors.white.withOpacity(0.35)),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Empty state ─────────────────────────────────────────────────────────
  Widget _buildEmpty() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 80, height: 80,
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1E),
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0x0FFFFFFF)),
            ),
            child: const Icon(Icons.notifications_off_rounded, color: Color(0x66FFFFFF), size: 36),
          ),
          const SizedBox(height: 20),
          Text('No notifications yet', style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w600, color: Colors.white)),
          const SizedBox(height: 8),
          Text("You'll see delivery updates here", style: GoogleFonts.inter(fontSize: 14, color: Colors.white.withOpacity(0.4))),
        ],
      ),
    );
  }

  // ─── Helpers ─────────────────────────────────────────────────────────────
  String _formatTime(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 1)  return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours   < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }

  (Color, IconData) _typeStyle(String type) {
    switch (type) {
      case 'offer_accepted'    : return (AppTheme.primaryBlue,          Icons.handshake_rounded);
      case 'arrived_pickup'    : return (const Color(0xFFFF9500),       Icons.location_on_rounded);
      case 'trip_started'      : return (const Color(0xFF30D158),       Icons.local_shipping_rounded);
      case 'delivery_completed': return (const Color(0xFF34C759),       Icons.check_circle_rounded);
      default                  : return (const Color(0xFF636366),       Icons.notifications_rounded);
    }
  }
}
