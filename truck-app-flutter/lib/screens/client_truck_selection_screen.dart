import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_background.dart';
import '../widgets/animated_button.dart';
import 'client_order_settings_screen.dart';

class ClientTruckSelectionScreen extends StatefulWidget {
  final String pickupLocation;
  final String deliveryLocation;

  const ClientTruckSelectionScreen({
    super.key,
    required this.pickupLocation,
    required this.deliveryLocation,
  });

  @override
  State<ClientTruckSelectionScreen> createState() => _ClientTruckSelectionScreenState();
}

class _ClientTruckSelectionScreenState extends State<ClientTruckSelectionScreen> {
  String? _selectedCategory = 'CAMIO';
  String? _selectedTruckId;
  String? _selectedCapacity;

  // Truck categories and types
  final Map<String, List<Map<String, dynamic>>> _truckCategories = {
    'CAMIO': [
      {
        'id': 'grand_camion_small',
        'name': 'Grand camion',
        'subtitle': 'Petit',
        'image': 'assets/images/trucks/camio/grand_camion_small.png',
      },
      {
        'id': 'grand_camion_large',
        'name': 'Grand camion',
        'subtitle': 'Grand',
        'image': 'assets/images/trucks/camio/grand_camion_large.png',
      },
      {
        'id': 'semi_remorque',
        'name': 'Semi Remorque',
        'subtitle': 'Container',
        'image': 'assets/images/trucks/camio/semi_remorque.png',
      },
    ],
    'Fourgon': [
      {
        'id': 'fourgon_court',
        'name': 'Court',
        'subtitle': 'Petit fourgon',
        'image': 'assets/images/trucks/fourgon/court.png',
      },
      {
        'id': 'fourgon_moyen',
        'name': 'Moyen',
        'subtitle': 'Fourgon moyen',
        'image': 'assets/images/trucks/fourgon/moyen.png',
      },
      {
        'id': 'fourgon_long',
        'name': 'Long',
        'subtitle': 'Grand fourgon',
        'image': 'assets/images/trucks/fourgon/long.png',
      },
    ],
    'Porte char': [
      {
        'id': 'porte_char',
        'name': 'Porte char',
        'subtitle': 'Transport de véhicules',
        'image': 'assets/images/trucks/porte_char/porte_char.png',
      },
    ],
    'Benne': [
      {
        'id': 'benne_special_shacman',
        'name': 'Special Shacman',
        'subtitle': 'Benne grand',
        'image': 'assets/images/trucks/benne/special_shacman.png',
      },
      {
        'id': 'benne_standard',
        'name': 'Standard',
        'subtitle': 'Benne standard',
        'image': 'assets/images/trucks/benne/standard.png',
      },
    ],
    'Depannage': [
      {
        'id': 'depannage_light',
        'name': 'Light-weight',
        'subtitle': 'Dépannage léger',
        'image': 'assets/images/trucks/depannage/light_weight.png',
      },
      {
        'id': 'depannage_mid',
        'name': 'Mid-weight',
        'subtitle': 'Dépannage moyen',
        'image': 'assets/images/trucks/depannage/mid_weight.png',
      },
    ],
    'Citerne': [
      {
        'id': 'citerne_carburant',
        'name': 'Carburant',
        'subtitle': 'Citerne de carburant',
        'image': 'assets/images/trucks/citerne/carburant.png',
      },
      {
        'id': 'citerne_eau',
        'name': 'Eau',
        'subtitle': 'Citerne d\'eau',
        'image': 'assets/images/trucks/citerne/eau.png',
      },
    ],
    'Engins': [
      {
        'id': 'nacelle',
        'name': 'Nacelle',
        'subtitle': 'Sur camion',
        'image': 'assets/images/trucks/engins/nacelle_sur_camion.png',
      },
      {
        'id': 'chariot_telescopique',
        'name': 'Chariot',
        'subtitle': 'Télescopique',
        'image': 'assets/images/trucks/engins/chariot_telescopique.png',
      },
      {
        'id': 'chariot_elevateur',
        'name': 'Chariot',
        'subtitle': 'Élévateur',
        'image': 'assets/images/trucks/engins/chariot_elevateur.png',
      },
      {
        'id': 'grue_mobile',
        'name': 'Grue',
        'subtitle': 'Mobile',
        'image': 'assets/images/trucks/engins/grue_mobile.png',
      },
    ],
  };

  final List<String> _capacities = ['1T', '2T', '3T', '5T', '10T+'];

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
                  children: [
                    AnimatedIconButton(
                      icon: Icons.arrow_back_rounded,
                      onPressed: () => Navigator.pop(context),
                      size: 40,
                    ),
                    const SizedBox(width: AppTheme.spacingM),
                    Text(
                      "Sélectionner le véhicule",
                      style: AppTheme.titleLarge.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),

              // Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppTheme.spacingL),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Choisissez le type de véhicule",
                        style: AppTheme.titleMedium.copyWith(
                          fontSize: 18,
                          color: AppTheme.textMuted,
                        ),
                      ),
                      const SizedBox(height: AppTheme.spacingL),

                      // Category Tabs
                      _buildCategoryTabs(),

                      const SizedBox(height: AppTheme.spacingXL),

                      // Truck Types Grid
                      if (_selectedCategory != null) ...[
                        _buildTruckGrid(),
                        const SizedBox(height: AppTheme.spacingXL),
                      ],

                      // Capacity Selection
                      if (_selectedTruckId != null) ...[
                        _buildCapacitySection(),
                        const SizedBox(height: 100),
                      ],
                    ],
                  ),
                ),
              ),

              // Continue Button
              if (_selectedTruckId != null && _selectedCapacity != null)
                Container(
                  padding: const EdgeInsets.all(AppTheme.spacingL),
                  decoration: BoxDecoration(
                    color: AppTheme.darkBackgroundStart,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.5),
                        blurRadius: 20,
                        offset: const Offset(0, -10),
                      ),
                    ],
                  ),
                  child: SafeArea(
                    top: false,
                    child: AnimatedGradientButton(
                      text: "Continuer",
                      onPressed: () {
                        final selectedTruck = _getSelectedTruck();
                        Navigator.push(
                          context,
                          PageRouteBuilder(
                            pageBuilder: (context, animation, secondaryAnimation) =>
                                ClientOrderSettingsScreen(
                              pickupLocation: widget.pickupLocation,
                              deliveryLocation: widget.deliveryLocation,
                              truckType: selectedTruck['name'],
                              capacity: _selectedCapacity!,
                            ),
                            transitionsBuilder: (context, animation, secondaryAnimation, child) {
                              return FadeTransition(opacity: animation, child: child);
                            },
                            transitionDuration: AppTheme.animationNormal,
                          ),
                        );
                      },
                      width: double.infinity,
                      height: AppTheme.buttonHeightL,
                      icon: Icons.arrow_forward_rounded,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryTabs() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: _truckCategories.keys.map((category) {
          final isSelected = _selectedCategory == category;
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedCategory = category;
                _selectedTruckId = null;
                _selectedCapacity = null;
              });
            },
            child: AnimatedContainer(
              duration: AppTheme.animationFast,
              margin: const EdgeInsets.only(right: AppTheme.spacingM),
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.spacingL,
                vertical: AppTheme.spacingM,
              ),
              decoration: BoxDecoration(
                gradient: isSelected ? AppTheme.primaryGradient : null,
                color: isSelected ? null : AppTheme.surfaceColor,
                borderRadius: BorderRadius.circular(AppTheme.radiusL),
                border: Border.all(
                  color: isSelected ? AppTheme.primaryBlue : AppTheme.glassBorder,
                  width: isSelected ? 0 : 1,
                ),
                boxShadow: isSelected ? AppTheme.glowShadow(AppTheme.primaryBlue) : null,
              ),
              child: Text(
                category,
                style: AppTheme.bodyLarge.copyWith(
                  color: Colors.white,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildTruckGrid() {
    final trucks = _truckCategories[_selectedCategory]!;
    
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppTheme.spacingM,
        mainAxisSpacing: AppTheme.spacingM,
        childAspectRatio: 0.85,
      ),
      itemCount: trucks.length,
      itemBuilder: (context, index) {
        return _buildTruckCard(trucks[index]);
      },
    );
  }

  Widget _buildTruckCard(Map<String, dynamic> truck) {
    final isSelected = _selectedTruckId == truck['id'];

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTruckId = truck['id'];
          _selectedCapacity = null;
        });
      },
      child: AnimatedContainer(
        duration: AppTheme.animationFast,
        padding: const EdgeInsets.all(AppTheme.spacingM),
        decoration: BoxDecoration(
          gradient: isSelected ? AppTheme.primaryGradient : null,
          color: isSelected ? null : AppTheme.surfaceColor,
          borderRadius: BorderRadius.circular(AppTheme.radiusL),
          border: Border.all(
            color: isSelected ? AppTheme.primaryBlue : AppTheme.glassBorder,
            width: isSelected ? 0 : 1,
          ),
          boxShadow: isSelected ? AppTheme.glowShadow(AppTheme.primaryBlue) : AppTheme.shadowSM,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Truck Image
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(AppTheme.spacingS),
                child: Image.asset(
                  truck['image'],
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: AppTheme.spacingM),
            // Truck Name
            Text(
              truck['name'],
              style: AppTheme.titleSmall.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            // Truck Subtitle
            Text(
              truck['subtitle'],
              style: AppTheme.bodySmall.copyWith(
                color: isSelected ? Colors.white.withOpacity(0.8) : AppTheme.textMuted,
                fontSize: 11,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            if (isSelected) ...[
              const SizedBox(height: AppTheme.spacingS),
              const Icon(
                Icons.check_circle_rounded,
                color: Colors.white,
                size: 20,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildCapacitySection() {
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacingXL),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(AppTheme.radiusXL),
        border: Border.all(color: AppTheme.glassBorder),
        boxShadow: AppTheme.shadowLG,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Sélectionner la capacité",
            style: AppTheme.titleMedium.copyWith(fontSize: 16),
          ),
          const SizedBox(height: AppTheme.spacingL),
          Wrap(
            spacing: AppTheme.spacingM,
            runSpacing: AppTheme.spacingM,
            children: _capacities.map((capacity) {
              final isSelected = _selectedCapacity == capacity;
              return GestureDetector(
                onTap: () => setState(() => _selectedCapacity = capacity),
                child: AnimatedContainer(
                  duration: AppTheme.animationFast,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    gradient: isSelected ? AppTheme.primaryGradient : null,
                    color: isSelected ? null : Colors.transparent,
                    borderRadius: BorderRadius.circular(AppTheme.radiusM),
                    border: Border.all(
                      color: isSelected ? AppTheme.primaryBlue : AppTheme.glassBorder,
                    ),
                  ),
                  child: Text(
                    capacity,
                    style: AppTheme.bodyMedium.copyWith(
                      color: isSelected ? Colors.white : AppTheme.textGrey,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Map<String, dynamic> _getSelectedTruck() {
    for (var trucks in _truckCategories.values) {
      for (var truck in trucks) {
        if (truck['id'] == _selectedTruckId) {
          return truck;
        }
      }
    }
    return {};
  }
}
