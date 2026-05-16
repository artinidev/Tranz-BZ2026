import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_background.dart';
import '../widgets/animated_button.dart';
import 'verification_step3_documents.dart';

class VerificationStep2Vehicle extends StatefulWidget {
  const VerificationStep2Vehicle({super.key});

  @override
  State<VerificationStep2Vehicle> createState() => _VerificationStep2VehicleState();
}

class _VerificationStep2VehicleState extends State<VerificationStep2Vehicle>
    with SingleTickerProviderStateMixin {
  final TextEditingController _registrationController = TextEditingController();
  String? _selectedTruckId;
  String? _selectedTruckName;
  String? _selectedCapacity;
  bool _showCapacityDropdown = false;
  
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  // Complete truck catalog matching the client selection screen
  final Map<String, List<Map<String, dynamic>>> _truckCategories = {
    'CAMIO': [
      {
        'id': 'grand_camion_small',
        'name': 'Grand camion (Petit)',
        'capacities': ['5T', '10T', '15T'],
      },
      {
        'id': 'grand_camion_large',
        'name': 'Grand camion (Grand)',
        'capacities': ['15T', '20T', '25T'],
      },
      {
        'id': 'semi_remorque',
        'name': 'Semi Remorque',
        'capacities': ['20T', '30T', '40T'],
      },
    ],
    'Fourgon': [
      {
        'id': 'fourgon_court',
        'name': 'Fourgon Court',
        'capacities': ['500kg', '1T', '1.5T'],
      },
      {
        'id': 'fourgon_moyen',
        'name': 'Fourgon Moyen',
        'capacities': ['1T', '2T', '3T'],
      },
      {
        'id': 'fourgon_long',
        'name': 'Fourgon Long',
        'capacities': ['2T', '3T', '5T'],
      },
    ],
    'Porte char': [
      {
        'id': 'porte_char',
        'name': 'Porte char',
        'capacities': ['1 véhicule', '2 véhicules', '3 véhicules'],
      },
    ],
    'Benne': [
      {
        'id': 'benne_special_shacman',
        'name': 'Benne Special Shacman',
        'capacities': ['10T', '15T', '20T'],
      },
      {
        'id': 'benne_standard',
        'name': 'Benne Standard',
        'capacities': ['5T', '8T', '10T'],
      },
    ],
    'Depannage': [
      {
        'id': 'depannage_light',
        'name': 'Dépannage Light-weight',
        'capacities': ['Voiture', 'SUV', 'Van'],
      },
      {
        'id': 'depannage_mid',
        'name': 'Dépannage Mid-weight',
        'capacities': ['Camionnette', 'Petit camion', 'Bus'],
      },
    ],
    'Citerne': [
      {
        'id': 'citerne_carburant',
        'name': 'Citerne Carburant',
        'capacities': ['5000L', '10000L', '15000L'],
      },
      {
        'id': 'citerne_eau',
        'name': 'Citerne Eau',
        'capacities': ['5000L', '10000L', '20000L'],
      },
    ],
  };

  List<String> get _capacityOptions {
    if (_selectedTruckId == null) return [];
    
    // Find the truck in all categories
    for (var category in _truckCategories.values) {
      for (var truck in category) {
        if (truck['id'] == _selectedTruckId) {
          return List<String>.from(truck['capacities']);
        }
      }
    }
    return [];
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.2, 0.8, curve: Curves.easeOutCubic),
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _registrationController.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _showTruckTypeSelector() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: BoxDecoration(
          color: AppTheme.darkBackgroundEnd,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          border: Border.all(color: AppTheme.glassBorder),
        ),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppTheme.textGrey,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                "Select Your Truck Type",
                style: GoogleFonts.inter(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                children: _truckCategories.entries.map((categoryEntry) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Text(
                          categoryEntry.key,
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.primaryBlue,
                          ),
                        ),
                      ),
                      ...categoryEntry.value.map((truck) {
                        final isSelected = _selectedTruckId == truck['id'];
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedTruckId = truck['id'];
                              _selectedTruckName = truck['name'];
                              _selectedCapacity = null; // Reset capacity
                            });
                            Navigator.pop(context);
                          },
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppTheme.primaryBlue.withOpacity(0.2)
                                  : AppTheme.surfaceColor,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isSelected
                                    ? AppTheme.primaryBlue
                                    : AppTheme.glassBorder,
                                width: isSelected ? 2 : 1,
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.local_shipping_outlined,
                                  color: isSelected
                                      ? AppTheme.primaryBlue
                                      : AppTheme.textGrey,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    truck['name'],
                                    style: GoogleFonts.inter(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                if (isSelected)
                                  const Icon(
                                    Icons.check_circle,
                                    color: AppTheme.primaryBlue,
                                  ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                      const SizedBox(height: 8),
                    ],
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkBackgroundStart,
      body: EnhancedGradientBackground(
        showParticles: true,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppTheme.spacingXL),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Back Button
                Align(
                  alignment: Alignment.centerLeft,
                  child: AnimatedIconButton(
                    icon: Icons.arrow_back_rounded,
                    onPressed: () => Navigator.pop(context),
                    size: 40,
                  ),
                ),

                const SizedBox(height: AppTheme.spacingXL),

                // Progress Indicator
                SlideTransition(
                  position: _slideAnimation,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 4,
                            decoration: BoxDecoration(
                              color: AppTheme.primaryBlue,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                        const SizedBox(width: AppTheme.spacingS),
                        Expanded(
                          child: Container(
                            height: 4,
                            decoration: BoxDecoration(
                              gradient: AppTheme.primaryGradient,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                        const SizedBox(width: AppTheme.spacingS),
                        Expanded(
                          child: Container(
                            height: 4,
                            decoration: BoxDecoration(
                              color: AppTheme.glassBorder,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: AppTheme.spacingXL),

                // Title
                SlideTransition(
                  position: _slideAnimation,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Vehicle Details",
                          style: AppTheme.displayMedium.copyWith(
                            fontSize: 28,
                          ),
                        ),
                        const SizedBox(height: AppTheme.spacingS),
                        Text(
                          "Enter your truck information",
                          style: AppTheme.bodyLarge.copyWith(
                            color: AppTheme.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: AppTheme.spacingXXL),

                // Form Fields
                Expanded(
                  child: SingleChildScrollView(
                    child: SlideTransition(
                      position: _slideAnimation,
                      child: FadeTransition(
                        opacity: _fadeAnimation,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Registration Number
                            _buildLabel("Registration Number"),
                            const SizedBox(height: AppTheme.spacingS),
                            _buildTextField(
                              controller: _registrationController,
                              hint: "4254B2EX",
                            ),

                            const SizedBox(height: AppTheme.spacingL),

                            // Truck Type
                            _buildLabel("Truck Type"),
                            const SizedBox(height: AppTheme.spacingS),
                            _buildDropdown(
                              value: _selectedTruckName,
                              hint: "Select Type",
                              onTap: _showTruckTypeSelector,
                            ),

                            const SizedBox(height: AppTheme.spacingL),

                            // Capacity
                            _buildLabel("Load Capacity"),
                            const SizedBox(height: AppTheme.spacingS),
                            _buildDropdown(
                              value: _selectedCapacity,
                              hint: "Select Capacity",
                              onTap: () {
                                if (_selectedTruckId != null) {
                                  setState(() {
                                    _showCapacityDropdown = !_showCapacityDropdown;
                                  });
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: const Text("Please select truck type first"),
                                      backgroundColor: AppTheme.warningColor,
                                      behavior: SnackBarBehavior.floating,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                  );
                                }
                              },
                              isOpen: _showCapacityDropdown,
                            ),

                            if (_showCapacityDropdown && _capacityOptions.isNotEmpty)
                              Container(
                                margin: const EdgeInsets.only(top: AppTheme.spacingS),
                                padding: const EdgeInsets.all(AppTheme.spacingS),
                                decoration: BoxDecoration(
                                  color: AppTheme.surfaceColor,
                                  borderRadius: BorderRadius.circular(AppTheme.radiusL),
                                  border: Border.all(color: AppTheme.glassBorder),
                                  boxShadow: AppTheme.shadowMD,
                                ),
                                child: Column(
                                  children: _capacityOptions.map((capacity) {
                                    return InkWell(
                                      onTap: () {
                                        setState(() {
                                          _selectedCapacity = capacity;
                                          _showCapacityDropdown = false;
                                        });
                                      },
                                      borderRadius: BorderRadius.circular(AppTheme.radiusM),
                                      child: Container(
                                        padding: const EdgeInsets.all(AppTheme.spacingM),
                                        decoration: BoxDecoration(
                                          color: _selectedCapacity == capacity
                                              ? AppTheme.primaryBlue.withOpacity(0.2)
                                              : Colors.transparent,
                                          borderRadius: BorderRadius.circular(AppTheme.radiusM),
                                        ),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.scale,
                                              color: _selectedCapacity == capacity
                                                  ? AppTheme.primaryBlue
                                                  : AppTheme.textGrey,
                                              size: 20,
                                            ),
                                            const SizedBox(width: 12),
                                            Text(
                                              capacity,
                                              style: AppTheme.bodyLarge.copyWith(
                                                color: _selectedCapacity == capacity
                                                    ? AppTheme.primaryBlue
                                                    : AppTheme.textWhite,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            if (_selectedCapacity == capacity) ...[
                                              const Spacer(),
                                              const Icon(
                                                Icons.check_circle,
                                                color: AppTheme.primaryBlue,
                                                size: 20,
                                              ),
                                            ],
                                          ],
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // Continue Button
                SlideTransition(
                  position: _slideAnimation,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: AnimatedGradientButton(
                      text: "Continue",
                      onPressed: () {
                        if (_registrationController.text.isEmpty ||
                            _selectedTruckId == null ||
                            _selectedCapacity == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: const Text("Please fill all fields"),
                              backgroundColor: AppTheme.warningColor,
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          );
                          return;
                        }
                        
                        Navigator.push(
                          context,
                          PageRouteBuilder(
                            pageBuilder: (context, animation, secondaryAnimation) =>
                                const VerificationStep3Documents(),
                            transitionsBuilder:
                                (context, animation, secondaryAnimation, child) {
                              return FadeTransition(
                                opacity: animation,
                                child: child,
                              );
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

                const SizedBox(height: AppTheme.spacingL),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: AppTheme.bodyMedium.copyWith(
        color: AppTheme.textGrey,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(AppTheme.radiusL),
        border: Border.all(color: AppTheme.glassBorder),
        boxShadow: AppTheme.shadowSM,
      ),
      child: TextField(
        controller: controller,
        style: AppTheme.bodyLarge.copyWith(fontWeight: FontWeight.w600),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: AppTheme.bodyLarge.copyWith(color: AppTheme.textMuted),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(AppTheme.spacingL),
        ),
      ),
    );
  }

  Widget _buildDropdown({
    required String? value,
    required String hint,
    required VoidCallback onTap,
    bool isOpen = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppTheme.animationFast,
        padding: const EdgeInsets.all(AppTheme.spacingL),
        decoration: BoxDecoration(
          color: AppTheme.surfaceColor,
          borderRadius: BorderRadius.circular(AppTheme.radiusL),
          border: Border.all(
            color: isOpen ? AppTheme.primaryBlue : AppTheme.glassBorder,
          ),
          boxShadow: isOpen
              ? AppTheme.glowShadow(AppTheme.primaryBlue)
              : AppTheme.shadowSM,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              value ?? hint,
              style: AppTheme.bodyLarge.copyWith(
                color: value == null ? AppTheme.textMuted : AppTheme.textWhite,
                fontWeight: FontWeight.w600,
              ),
            ),
            Icon(
              isOpen ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
              color: isOpen ? AppTheme.primaryBlue : AppTheme.textGrey,
            ),
          ],
        ),
      ),
    );
  }
}
