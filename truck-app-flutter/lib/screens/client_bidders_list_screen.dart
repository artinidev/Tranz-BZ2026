import 'dart:async';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_background.dart';
import '../widgets/animated_button.dart';
import 'client_driver_details_screen.dart';

class ClientBiddersListScreen extends StatefulWidget {
  final String cargoTitle;
  final String pickupLocation;
  final String deliveryLocation;
  final String truckType;
  final String capacity;

  const ClientBiddersListScreen({
    super.key,
    required this.cargoTitle,
    required this.pickupLocation,
    required this.deliveryLocation,
    required this.truckType,
    required this.capacity,
  });

  @override
  State<ClientBiddersListScreen> createState() => _ClientBiddersListScreenState();
}

class _ClientBiddersListScreenState extends State<ClientBiddersListScreen> {
  final List<Map<String, dynamic>> _bidders = [];
  Timer? _bidderTimer;

  // Sample bidders data
  final List<Map<String, dynamic>> _sampleBidders = [
    {
      'id': '1',
      'name': 'Arfino S.',
      'rating': 4.8,
      'trips': 234,
      'price': 3500,
      'distance': '12 km',
      'eta': '15 min',
      'truckType': 'Commercial',
      'truckNumber': 'ABC-1234',
      'phone': '+213 555 123 456',
    },
    {
      'id': '2',
      'name': 'Mohamed K.',
      'rating': 4.9,
      'trips': 456,
      'price': 2500,
      'distance': '8 km',
      'eta': '10 min',
      'truckType': 'Fourgon',
      'truckNumber': 'XYZ-5678',
      'phone': '+213 555 789 012',
    },
    {
      'id': '3',
      'name': 'Ahmed B.',
      'rating': 4.7,
      'trips': 189,
      'price': 4200,
      'distance': '20 km',
      'eta': '25 min',
      'truckType': 'Camion',
      'truckNumber': 'DEF-9012',
      'phone': '+213 555 345 678',
    },
  ];

  @override
  void initState() {
    super.initState();
    _startAddingBidders();
  }

  void _startAddingBidders() {
    // Add bidders one by one with animation
    _bidderTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }

      if (_bidders.length < _sampleBidders.length) {
        setState(() {
          _bidders.add(_sampleBidders[_bidders.length]);
        });
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _bidderTimer?.cancel();
    super.dispose();
  }

  int get _bestPriceIndex {
    if (_bidders.isEmpty) return -1;
    int bestIndex = 0;
    for (int i = 1; i < _bidders.length; i++) {
      if (_bidders[i]['price'] < _bidders[bestIndex]['price']) {
        bestIndex = i;
      }
    }
    return bestIndex;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkBackgroundStart,
      body: EnhancedGradientBackground(
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(AppTheme.spacingL),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Your Order",
                      style: AppTheme.displayMedium.copyWith(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryBlue.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(AppTheme.radiusS),
                        border: Border.all(
                          color: AppTheme.primaryBlue.withOpacity(0.5),
                        ),
                        boxShadow: AppTheme.glowShadow(AppTheme.primaryBlue.withOpacity(0.2)),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: AppTheme.primaryBlue,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "Receiving Bids",
                            style: AppTheme.bodySmall.copyWith(
                              color: AppTheme.primaryBlue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppTheme.spacingM),

              // Cargo Title Card
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingL),
                child: Container(
                  padding: const EdgeInsets.all(AppTheme.spacingL),
                  decoration: BoxDecoration(
                    gradient: AppTheme.primaryGradient,
                    borderRadius: BorderRadius.circular(AppTheme.radiusL),
                    boxShadow: AppTheme.glowShadow(AppTheme.primaryBlue),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Cargo Title",
                              style: AppTheme.bodySmall.copyWith(
                                color: Colors.white.withOpacity(0.7),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              widget.cargoTitle,
                              style: AppTheme.titleMedium.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: AppTheme.spacingM),
                            Row(
                              children: [
                                Icon(Icons.my_location_rounded, color: Colors.white.withOpacity(0.9), size: 16),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    widget.pickupLocation,
                                    style: AppTheme.bodySmall.copyWith(color: Colors.white),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Icon(Icons.location_on_rounded, color: Colors.white.withOpacity(0.9), size: 16),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    widget.deliveryLocation,
                                    style: AppTheme.bodySmall.copyWith(color: Colors.white),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Colors.white.withOpacity(0.7),
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: AppTheme.spacingXL),

              // Bidders List Title
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingL),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Bidders list",
                      style: AppTheme.titleMedium.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (_bidders.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppTheme.surfaceColor,
                          borderRadius: BorderRadius.circular(AppTheme.radiusM),
                          border: Border.all(color: AppTheme.glassBorder),
                        ),
                        child: Text(
                          "${_bidders.length} ${_bidders.length == 1 ? 'bid' : 'bids'}",
                          style: AppTheme.bodySmall.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              const SizedBox(height: AppTheme.spacingM),

              // Bidders List
              Expanded(
                child: _bidders.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const CircularProgressIndicator(
                              color: AppTheme.primaryBlue,
                            ),
                            const SizedBox(height: AppTheme.spacingL),
                            Text(
                              "Waiting for drivers to bid...",
                              style: AppTheme.bodyLarge.copyWith(
                                color: AppTheme.textMuted,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingL),
                        itemCount: _bidders.length,
                        itemBuilder: (context, index) {
                          final bidder = _bidders[index];
                          final isBestPrice = index == _bestPriceIndex;
                          return _buildBidderCard(bidder, isBestPrice);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBidderCard(Map<String, dynamic> bidder, bool isBestPrice) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) => ClientDriverDetailsScreen(
              driverData: bidder,
              pickupLocation: widget.pickupLocation,
              deliveryLocation: widget.deliveryLocation,
            ),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(opacity: animation, child: child);
            },
            transitionDuration: AppTheme.animationNormal,
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: AppTheme.spacingM),
        padding: const EdgeInsets.all(AppTheme.spacingL),
        decoration: BoxDecoration(
          gradient: isBestPrice
              ? LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppTheme.primaryBlue.withOpacity(0.2),
                    AppTheme.surfaceColor,
                  ],
                )
              : LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppTheme.surfaceColor,
                    AppTheme.surfaceColor.withOpacity(0.8),
                  ],
                ),
          borderRadius: BorderRadius.circular(AppTheme.radiusL),
          border: Border.all(
            color: isBestPrice ? AppTheme.primaryBlue : AppTheme.glassBorder,
            width: isBestPrice ? 2 : 1,
          ),
          boxShadow: isBestPrice ? AppTheme.glowShadow(AppTheme.primaryBlue.withOpacity(0.2)) : AppTheme.shadowSM,
        ),
        child: Column(
          children: [
            Row(
              children: [
                // Driver Avatar
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    gradient: AppTheme.primaryGradient,
                    shape: BoxShape.circle,
                    boxShadow: AppTheme.glowShadow(AppTheme.primaryBlue),
                  ),
                  child: Center(
                    child: Text(
                      bidder['name'].substring(0, 1),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: AppTheme.spacingM),

                // Driver Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            bidder['name'],
                            style: AppTheme.titleMedium.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (isBestPrice) ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: AppTheme.primaryBlue,
                                borderRadius: BorderRadius.circular(AppTheme.radiusS),
                              ),
                              child: Text(
                                "BEST PRICE",
                                style: AppTheme.bodySmall.copyWith(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(
                            Icons.star_rounded,
                            color: Colors.amber,
                            size: 16,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            "${bidder['rating']}",
                            style: AppTheme.bodySmall.copyWith(
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            "${bidder['trips']} trips",
                            style: AppTheme.bodySmall.copyWith(
                              color: AppTheme.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Price
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "${bidder['price']} DA",
                      style: AppTheme.titleLarge.copyWith(
                        color: AppTheme.primaryBlue,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      bidder['distance'],
                      style: AppTheme.bodySmall.copyWith(
                        color: AppTheme.textMuted,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
