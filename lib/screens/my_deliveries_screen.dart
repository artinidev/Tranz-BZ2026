import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_background.dart';
import '../widgets/glass_card.dart';
import 'delivery_tracking_screen.dart';

import 'package:provider/provider.dart';
import '../providers/delivery_provider.dart';

class MyDeliveriesScreen extends StatelessWidget {
  const MyDeliveriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final acceptedOffers = Provider.of<DeliveryProvider>(context).acceptedOffers;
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
                    Text(
                      "My Deliveries",
                      style: AppTheme.titleLarge,
                    ),
                  ],
                ),
              ),

              // List
              Expanded(
                child: acceptedOffers.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.local_shipping_outlined, size: 64, color: AppTheme.textGrey.withOpacity(0.5)),
                            const SizedBox(height: 16),
                            Text(
                              "No active deliveries",
                              style: AppTheme.bodyLarge,
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(20),
                        itemCount: acceptedOffers.length,
                        itemBuilder: (context, index) {
                          final offer = acceptedOffers[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => DeliveryTrackingScreen(offer: offer),
                                  ),
                                );
                              },
                              child: GlassCard(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          offer['title']?.toString() ?? 'Cargo',
                                          style: AppTheme.buttonText,
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                          decoration: BoxDecoration(
                                            color: AppTheme.primaryBlue.withOpacity(0.1),
                                            borderRadius: BorderRadius.circular(8),
                                            border: Border.all(color: AppTheme.primaryBlue),
                                          ),
                                          child: Text(
                                            "In Progress",
                                            style: AppTheme.bodyLarge.copyWith(
                                              fontSize: 12,
                                              color: AppTheme.primaryBlue,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 12),
                                    Row(
                                      children: [
                                        const Icon(Icons.location_on, size: 16, color: AppTheme.textGrey),
                                        const SizedBox(width: 8),
                                        Text(
                                          "${offer['from']} → ${offer['to']}",
                                          style: AppTheme.bodyLarge,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      offer['price']?.toString() ?? '',
                                      style: AppTheme.titleMedium.copyWith(fontSize: 16, color: AppTheme.primaryBlue),
                                    ),
                                  ],
                                ),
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
}
