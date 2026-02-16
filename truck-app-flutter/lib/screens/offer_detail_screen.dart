import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_background.dart';
import '../widgets/glass_card.dart';
import '../widgets/neon_button.dart';
import '../utils/data_manager.dart';
import 'navigate_to_pickup_screen.dart';

class OfferDetailScreen extends StatelessWidget {
  final Map<String, String> offer;

  const OfferDetailScreen({super.key, required this.offer});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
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
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            offer['title']!,
                            style: AppTheme.titleMedium,
                          ),
                          Text(
                            offer['company']!,
                            style: AppTheme.bodyLarge.copyWith(color: AppTheme.textGrey),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryBlue.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppTheme.primaryBlue),
                      ),
                      child: Text(
                        offer['status']!,
                        style: AppTheme.bodyLarge.copyWith(
                          fontSize: 12,
                          color: AppTheme.primaryBlue,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Map Placeholder
                      GlassCard(
                        padding: EdgeInsets.zero,
                        child: Container(
                          height: 200,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.05),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.map, size: 48, color: AppTheme.textGrey),
                                SizedBox(height: 8),
                                Text(
                                  'Route Map',
                                  style: TextStyle(color: AppTheme.textGrey),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Route Details
                      Text(
                        'Route Details',
                        style: AppTheme.titleMedium,
                      ),
                      const SizedBox(height: 16),
                      GlassCard(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            _buildRoutePoint(
                              Icons.circle,
                              'Pickup Location',
                              offer['from']!,
                              AppTheme.neonGreen,
                            ),
                            Container(
                              margin: const EdgeInsets.symmetric(vertical: 12),
                              height: 40,
                              width: 2,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    AppTheme.neonGreen,
                                    AppTheme.primaryBlue,
                                  ],
                                ),
                              ),
                            ),
                            _buildRoutePoint(
                              Icons.location_on,
                              'Delivery Location',
                              offer['to']!,
                              AppTheme.primaryBlue,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Cargo Information
                      Text(
                        'Cargo Information',
                        style: AppTheme.titleMedium,
                      ),
                      const SizedBox(height: 16),
                      GlassCard(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            _buildInfoRow(Icons.straighten, 'Distance', offer['distance']!),
                            const Divider(color: AppTheme.glassBorder, height: 24),
                            _buildInfoRow(Icons.access_time, 'Estimated Time', offer['time']!),
                            const Divider(color: AppTheme.glassBorder, height: 24),
                            _buildInfoRow(Icons.inventory_2, 'Cargo Type', 'General Freight'),
                            const Divider(color: AppTheme.glassBorder, height: 24),
                            _buildInfoRow(Icons.scale, 'Weight', '2.5 tons'),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Payment Details
                      Text(
                        'Payment Details',
                        style: AppTheme.titleMedium,
                      ),
                      const SizedBox(height: 16),
                      GlassCard(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Total Payment',
                                  style: AppTheme.bodyLarge,
                                ),
                                Text(
                                  offer['price']!,
                                  style: AppTheme.titleLarge.copyWith(
                                    color: AppTheme.neonGreen,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Payment Method',
                                  style: AppTheme.bodyLarge.copyWith(
                                    color: AppTheme.textGrey,
                                    fontSize: 14,
                                  ),
                                ),
                                Text(
                                  'Cash on Delivery',
                                  style: AppTheme.bodyLarge.copyWith(fontSize: 14),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 32),

                      // Action Buttons
                      if (offer['status'] == 'New' || offer['status'] == 'Urgent')
                        Column(
                          children: [
                            NeonButton(
                              text: 'Accept Offer',
                              onPressed: () {
                                _showAcceptDialog(context);
                              },
                            ),
                            const SizedBox(height: 12),
                            OutlinedButton(
                              onPressed: () {
                                // Contact company
                              },
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppTheme.primaryBlue,
                                side: const BorderSide(color: AppTheme.primaryBlue),
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(Icons.phone),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Contact Company',
                                    style: AppTheme.buttonText,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRoutePoint(IconData icon, String label, String location, Color color) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: color),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTheme.bodyLarge.copyWith(
                  fontSize: 13,
                  color: AppTheme.textGrey,
                ),
              ),
              Text(
                location,
                style: AppTheme.buttonText.copyWith(fontSize: 16),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, size: 20, color: AppTheme.textGrey),
            const SizedBox(width: 12),
            Text(
              label,
              style: AppTheme.bodyLarge.copyWith(color: AppTheme.textGrey),
            ),
          ],
        ),
        Text(
          value,
          style: AppTheme.buttonText.copyWith(fontSize: 15),
        ),
      ],
    );
  }

  void _showAcceptDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF0A0A15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: AppTheme.glassBorder),
        ),
        title: Text(
          'Accept Offer?',
          style: AppTheme.titleMedium,
        ),
        content: Text(
          'Are you sure you want to accept this cargo delivery offer?',
          style: AppTheme.bodyLarge,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: AppTheme.bodyLarge.copyWith(color: AppTheme.textGrey),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              // Add to accepted offers
              DataManager().addOffer(offer);
              
              Navigator.pop(context); // Close dialog
              
              // Show success message
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Row(
                    children: [
                      const Icon(Icons.check_circle, color: Colors.white),
                      const SizedBox(width: 12),
                      Text(
                        'Offer accepted successfully!',
                        style: AppTheme.bodyLarge.copyWith(color: Colors.black),
                      ),
                    ],
                  ),
                  backgroundColor: AppTheme.neonGreen,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              );
              
              // Navigate to Pickup
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => NavigateToPickupScreen(offer: offer),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryBlue,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text('Accept', style: AppTheme.buttonText),
          ),
        ],
      ),
    );
  }
}
