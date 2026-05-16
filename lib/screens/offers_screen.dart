import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_background.dart';
import '../widgets/glass_card.dart';
import '../services/database_service.dart';
import '../services/auth_service.dart';
import 'offer_detail_screen.dart';

class OffersScreen extends StatefulWidget {
  const OffersScreen({super.key});

  @override
  State<OffersScreen> createState() => _OffersScreenState();
}

class _OffersScreenState extends State<OffersScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final DatabaseService _dbService = DatabaseService();
  final AuthService _authService = AuthService();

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
      body: EnhancedGradientBackground(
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
                    Tab(text: 'My Deliveries'),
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
                    _buildAvailableOffers(),
                    _buildMyDeliveries(),
                    _buildCompletedOffers(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Available offers from Firestore
  Widget _buildAvailableOffers() {
    return StreamBuilder<QuerySnapshot>(
      stream: _dbService.getAvailableOffers(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Text(
              'Error loading offers',
              style: AppTheme.bodyLarge.copyWith(color: AppTheme.errorColor),
            ),
          );
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(color: AppTheme.primaryBlue),
          );
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.inventory_2_outlined,
                  size: 64,
                  color: AppTheme.textGrey.withOpacity(0.5),
                ),
                const SizedBox(height: 16),
                Text(
                  'No available offers',
                  style: AppTheme.titleMedium.copyWith(color: AppTheme.textGrey),
                ),
                const SizedBox(height: 8),
                Text(
                  'Check back later for new deliveries',
                  style: AppTheme.bodyLarge.copyWith(color: AppTheme.textMuted),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemCount: snapshot.data!.docs.length,
          itemBuilder: (context, index) {
            final doc = snapshot.data!.docs[index];
            final offer = doc.data() as Map<String, dynamic>;
            offer['id'] = doc.id;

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
                child: _buildOfferCard(offer, 'pending'),
              ),
            );
          },
        );
      },
    );
  }

  // My active deliveries
  Widget _buildMyDeliveries() {
    final user = _authService.currentUser;
    if (user == null) {
      return const Center(child: Text('Please log in'));
    }

    return StreamBuilder<QuerySnapshot>(
      stream: _dbService.getDriverActiveDeliveries(user.uid),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Text(
              'Error loading deliveries',
              style: AppTheme.bodyLarge.copyWith(color: AppTheme.errorColor),
            ),
          );
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(color: AppTheme.primaryBlue),
          );
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.local_shipping_outlined,
                  size: 64,
                  color: AppTheme.textGrey.withOpacity(0.5),
                ),
                const SizedBox(height: 16),
                Text(
                  'No active deliveries',
                  style: AppTheme.titleMedium.copyWith(color: AppTheme.textGrey),
                ),
                const SizedBox(height: 8),
                Text(
                  'Accept an offer to start delivering',
                  style: AppTheme.bodyLarge.copyWith(color: AppTheme.textMuted),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemCount: snapshot.data!.docs.length,
          itemBuilder: (context, index) {
            final doc = snapshot.data!.docs[index];
            final delivery = doc.data() as Map<String, dynamic>;
            delivery['id'] = doc.id;

            // Fetch the offer details
            return FutureBuilder<DocumentSnapshot>(
              future: FirebaseFirestore.instance
                  .collection('offers')
                  .doc(delivery['offerId'])
                  .get(),
              builder: (context, offerSnapshot) {
                if (!offerSnapshot.hasData) {
                  return const SizedBox();
                }

                final offer = offerSnapshot.data!.data() as Map<String, dynamic>;
                offer['id'] = delivery['offerId'];
                offer['deliveryStatus'] = delivery['status'];

                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: _buildOfferCard(offer, delivery['status']),
                );
              },
            );
          },
        );
      },
    );
  }

  // Completed deliveries
  Widget _buildCompletedOffers() {
    final user = _authService.currentUser;
    if (user == null) {
      return const Center(child: Text('Please log in'));
    }

    return StreamBuilder<QuerySnapshot>(
      stream: _dbService.getDriverDeliveryHistory(user.uid),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Text(
              'Error loading history',
              style: AppTheme.bodyLarge.copyWith(color: AppTheme.errorColor),
            ),
          );
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(color: AppTheme.primaryBlue),
          );
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.check_circle_outline,
                  size: 64,
                  color: AppTheme.textGrey.withOpacity(0.5),
                ),
                const SizedBox(height: 16),
                Text(
                  'No completed deliveries',
                  style: AppTheme.titleMedium.copyWith(color: AppTheme.textGrey),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemCount: snapshot.data!.docs.length,
          itemBuilder: (context, index) {
            final doc = snapshot.data!.docs[index];
            final delivery = doc.data() as Map<String, dynamic>;

            return FutureBuilder<DocumentSnapshot>(
              future: FirebaseFirestore.instance
                  .collection('offers')
                  .doc(delivery['offerId'])
                  .get(),
              builder: (context, offerSnapshot) {
                if (!offerSnapshot.hasData) {
                  return const SizedBox();
                }

                final offer = offerSnapshot.data!.data() as Map<String, dynamic>;
                offer['id'] = delivery['offerId'];

                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: _buildOfferCard(offer, 'delivered'),
                );
              },
            );
          },
        );
      },
    );
  }

  Widget _buildOfferCard(Map<String, dynamic> offer, String status) {
    return GlassCard(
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
                      _getIconForStatus(status),
                      color: AppTheme.primaryBlue,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        offer['truckType'] ?? 'Cargo',
                        style: AppTheme.buttonText,
                      ),
                      Text(
                        _formatTimestamp(offer['createdAt']),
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
                  color: _getStatusColor(status).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: _getStatusColor(status)),
                ),
                child: Text(
                  _getStatusText(status),
                  style: AppTheme.bodyLarge.copyWith(
                    fontSize: 12,
                    color: _getStatusColor(status),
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
                child: _buildInfoItem(Icons.location_on, offer['pickupLocation'] ?? 'N/A'),
              ),
              const Icon(Icons.arrow_forward, size: 16, color: AppTheme.textGrey),
              const SizedBox(width: 8),
              Expanded(
                child: _buildInfoItem(Icons.location_on, offer['dropoffLocation'] ?? 'N/A'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (offer['description'] != null)
                Expanded(
                  child: Text(
                    offer['description'],
                    style: AppTheme.bodySmall.copyWith(color: AppTheme.textGrey),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              Text(
                '${offer['price']?.toStringAsFixed(0) ?? '0'} DA',
                style: AppTheme.titleMedium.copyWith(
                  color: AppTheme.primaryBlue,
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ],
      ),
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

  IconData _getIconForStatus(String status) {
    switch (status) {
      case 'in_transit':
      case 'navigating_to_pickup':
      case 'loading':
        return Icons.local_shipping;
      case 'delivered':
        return Icons.check_circle;
      default:
        return Icons.inventory_2;
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'in_transit':
      case 'navigating_to_pickup':
      case 'loading':
        return AppTheme.primaryBlue;
      case 'delivered':
        return Colors.green;
      default:
        return AppTheme.primaryBlue;
    }
  }

  String _getStatusText(String status) {
    switch (status) {
      case 'pending':
        return 'Available';
      case 'accepted':
        return 'Accepted';
      case 'in_transit':
        return 'In Transit';
      case 'navigating_to_pickup':
        return 'Going to Pickup';
      case 'loading':
        return 'Loading';
      case 'delivered':
        return 'Delivered';
      default:
        return status;
    }
  }

  String _formatTimestamp(dynamic timestamp) {
    if (timestamp == null) return 'Just now';
    if (timestamp is Timestamp) {
      final date = timestamp.toDate();
      final now = DateTime.now();
      final difference = now.difference(date);

      if (difference.inDays > 0) {
        return '${difference.inDays}d ago';
      } else if (difference.inHours > 0) {
        return '${difference.inHours}h ago';
      } else if (difference.inMinutes > 0) {
        return '${difference.inMinutes}m ago';
      } else {
        return 'Just now';
      }
    }
    return 'Just now';
  }
}
