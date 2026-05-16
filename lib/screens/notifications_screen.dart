import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_background.dart';
import '../widgets/glass_card.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: EnhancedGradientBackground(
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppTheme.glassBorder),
                        ),
                        child: const Icon(Icons.arrow_back, color: Colors.white),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        "Notifications",
                        style: AppTheme.titleLarge,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryBlue.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.settings, color: AppTheme.primaryBlue, size: 20),
                    ),
                  ],
                ),
              ),

              // Notifications List
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: _notifications.length,
                  itemBuilder: (context, index) {
                    final notification = _notifications[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: GlassCard(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: _getNotificationColor(notification['type']!).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                _getNotificationIcon(notification['type']!),
                                color: _getNotificationColor(notification['type']!),
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          notification['title']!,
                                          style: AppTheme.buttonText.copyWith(fontSize: 15),
                                        ),
                                      ),
                                      Text(
                                        notification['time']!,
                                        style: AppTheme.bodyLarge.copyWith(
                                          fontSize: 12,
                                          color: AppTheme.textGrey,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    notification['message']!,
                                    style: AppTheme.bodyLarge.copyWith(fontSize: 14),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getNotificationIcon(String type) {
    switch (type) {
      case 'offer':
        return Icons.local_shipping;
      case 'payment':
        return Icons.payment;
      case 'alert':
        return Icons.warning;
      default:
        return Icons.notifications;
    }
  }

  Color _getNotificationColor(String type) {
    switch (type) {
      case 'offer':
        return AppTheme.primaryBlue;
      case 'payment':
        return AppTheme.primaryBlue;
      case 'alert':
        return Colors.orange;
      default:
        return AppTheme.textGrey;
    }
  }

  static final List<Map<String, String>> _notifications = [
    {
      'type': 'offer',
      'title': 'New Cargo Offer',
      'message': 'Algiers to Oran - 45,000 DA',
      'time': '5m ago',
    },
    {
      'type': 'payment',
      'title': 'Payment Received',
      'message': 'You received 22,000 DA for Cargo #2835',
      'time': '1h ago',
    },
    {
      'type': 'offer',
      'title': 'Urgent Delivery',
      'message': 'Constantine to Annaba - High Priority',
      'time': '2h ago',
    },
    {
      'type': 'alert',
      'title': 'Document Expiring Soon',
      'message': 'Your vehicle insurance expires in 7 days',
      'time': '1d ago',
    },
    {
      'type': 'payment',
      'title': 'Payment Received',
      'message': 'You received 18,000 DA for Cargo #2843',
      'time': '2d ago',
    },
  ];
}
