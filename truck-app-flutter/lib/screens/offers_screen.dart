import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_background.dart';
import '../widgets/glass_card.dart';
import 'offer_detail_screen.dart';

class OffersScreen extends StatefulWidget {
  const OffersScreen({super.key});

  @override
  State<OffersScreen> createState() => _OffersScreenState();
}

class _OffersScreenState extends State<OffersScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Cargo Offers",
                          style: AppTheme.titleLarge,
                        ),
                        Text(
                          "Find your next delivery",
                          style: AppTheme.bodyLarge.copyWith(color: AppTheme.textGrey),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppTheme.glassBorder),
                      ),
                      child: const Icon(Icons.filter_list, color: AppTheme.primaryBlue),
                    ),
                  ],
                ),
              ),

              // Tabs
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppTheme.glassBorder),
                ),
                child: TabBar(
                  controller: _tabController,
                  indicator: BoxDecoration(
                    color: AppTheme.primaryBlue,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  dividerColor: Colors.transparent,
                  labelColor: Colors.white,
                  unselectedLabelColor: AppTheme.textGrey,
                  labelStyle: AppTheme.buttonText.copyWith(fontSize: 14),
                  tabs: const [
                    Tab(text: 'Available'),
                    Tab(text: 'Active'),
                    Tab(text: 'Completed'),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Offers List
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildOffersList('available'),
                    _buildOffersList('active'),
                    _buildOffersList('completed'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOffersList(String type) {
    final offers = _getOffersForType(type);
    
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: offers.length,
      itemBuilder: (context, index) {
        final offer = offers[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => OfferDetailScreen(offer: offer),
                ),
              );
            },
            child: GlassCard(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppTheme.primaryBlue.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              _getIconForType(type),
                              color: AppTheme.primaryBlue,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                offer['title']!,
                                style: AppTheme.buttonText,
                              ),
                              Text(
                                offer['company']!,
                                style: AppTheme.bodyLarge.copyWith(
                                  fontSize: 13,
                                  color: AppTheme.textGrey,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: _getStatusColor(type).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: _getStatusColor(type)),
                        ),
                        child: Text(
                          offer['status']!,
                          style: AppTheme.bodyLarge.copyWith(
                            fontSize: 12,
                            color: _getStatusColor(type),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _buildInfoItem(Icons.location_on, offer['from']!),
                      ),
                      const Icon(Icons.arrow_forward, size: 16, color: AppTheme.textGrey),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _buildInfoItem(Icons.location_on, offer['to']!),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildInfoItem(Icons.straighten, offer['distance']!),
                      _buildInfoItem(Icons.access_time, offer['time']!),
                      Text(
                        offer['price']!,
                        style: AppTheme.titleMedium.copyWith(
                          color: AppTheme.neonGreen,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildInfoItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppTheme.textGrey),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            text,
            style: AppTheme.bodyLarge.copyWith(fontSize: 13),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  IconData _getIconForType(String type) {
    switch (type) {
      case 'active':
        return Icons.local_shipping;
      case 'completed':
        return Icons.check_circle;
      default:
        return Icons.inventory_2;
    }
  }

  Color _getStatusColor(String type) {
    switch (type) {
      case 'active':
        return AppTheme.neonGreen;
      case 'completed':
        return Colors.grey;
      default:
        return AppTheme.primaryBlue;
    }
  }

  List<Map<String, String>> _getOffersForType(String type) {
    if (type == 'available') {
      return [
        {
          'title': 'Cargo #2841',
          'company': 'LogiTrans SA',
          'from': 'Algiers',
          'to': 'Oran',
          'distance': '432 km',
          'time': '6-8 hrs',
          'price': '45,000 DA',
          'status': 'New',
        },
        {
          'title': 'Cargo #2842',
          'company': 'Express Freight',
          'from': 'Constantine',
          'to': 'Annaba',
          'distance': '155 km',
          'time': '3-4 hrs',
          'price': '22,000 DA',
          'status': 'Urgent',
        },
        {
          'title': 'Cargo #2843',
          'company': 'Trans Algeria',
          'from': 'Setif',
          'to': 'Bejaia',
          'distance': '112 km',
          'time': '2-3 hrs',
          'price': '18,000 DA',
          'status': 'New',
        },
      ];
    } else if (type == 'active') {
      return [
        {
          'title': 'Cargo #2838',
          'company': 'Fast Delivery',
          'from': 'Algiers',
          'to': 'Blida',
          'distance': '52 km',
          'time': '1-2 hrs',
          'price': '12,000 DA',
          'status': 'In Transit',
        },
      ];
    } else {
      return [
        {
          'title': 'Cargo #2835',
          'company': 'LogiTrans SA',
          'from': 'Oran',
          'to': 'Tlemcen',
          'distance': '145 km',
          'time': '2-3 hrs',
          'price': '19,000 DA',
          'status': 'Delivered',
        },
        {
          'title': 'Cargo #2832',
          'company': 'Express Freight',
          'from': 'Algiers',
          'to': 'Tipaza',
          'distance': '68 km',
          'time': '1-2 hrs',
          'price': '14,000 DA',
          'status': 'Delivered',
        },
      ];
    }
  }
}
