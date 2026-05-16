import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_background.dart';
import '../widgets/glass_card.dart';
import '../widgets/animated_button.dart';

class VehicleDetailsScreen extends StatefulWidget {
  const VehicleDetailsScreen({super.key});

  @override
  State<VehicleDetailsScreen> createState() => _VehicleDetailsScreenState();
}

class _VehicleDetailsScreenState extends State<VehicleDetailsScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _brandController = TextEditingController();
  final TextEditingController _modelController = TextEditingController();
  final TextEditingController _plateController = TextEditingController();
  
  String? _selectedCategory;
  String? _selectedTruckType;
  String? _selectedCapacity;

  // Complete truck catalog matching the client selection screen
  final Map<String, List<Map<String, dynamic>>> _truckCategories = {
    'CAMIO': [
      {
        'id': 'grand_camion_small',
        'name': 'Grand camion (Petit)',
        'image': 'assets/images/trucks/camio/grand_camion_small.png',
        'capacities': ['5T', '10T', '15T'],
        'description': 'Idéal pour les charges moyennes',
      },
      {
        'id': 'grand_camion_large',
        'name': 'Grand camion (Grand)',
        'image': 'assets/images/trucks/camio/grand_camion_large.png',
        'capacities': ['15T', '20T', '25T'],
        'description': 'Pour les charges lourdes',
      },
      {
        'id': 'semi_remorque',
        'name': 'Semi Remorque',
        'image': 'assets/images/trucks/camio/semi_remorque.png',
        'capacities': ['20T', '30T', '40T'],
        'description': 'Transport de containers',
      },
    ],
    'Fourgon': [
      {
        'id': 'fourgon_court',
        'name': 'Fourgon Court',
        'image': 'assets/images/trucks/fourgon/court.png',
        'capacities': ['500kg', '1T', '1.5T'],
        'description': 'Livraisons urbaines',
      },
      {
        'id': 'fourgon_moyen',
        'name': 'Fourgon Moyen',
        'image': 'assets/images/trucks/fourgon/moyen.png',
        'capacities': ['1T', '2T', '3T'],
        'description': 'Transport polyvalent',
      },
      {
        'id': 'fourgon_long',
        'name': 'Fourgon Long',
        'image': 'assets/images/trucks/fourgon/long.png',
        'capacities': ['2T', '3T', '5T'],
        'description': 'Grands volumes',
      },
    ],
    'Porte char': [
      {
        'id': 'porte_char',
        'name': 'Porte char',
        'image': 'assets/images/trucks/porte_char/porte_char.png',
        'capacities': ['1 véhicule', '2 véhicules', '3 véhicules'],
        'description': 'Transport de voitures',
      },
    ],
    'Benne': [
      {
        'id': 'benne_special_shacman',
        'name': 'Benne Special Shacman',
        'image': 'assets/images/trucks/benne/special_shacman.png',
        'capacities': ['10T', '15T', '20T'],
        'description': 'Matériaux de construction',
      },
      {
        'id': 'benne_standard',
        'name': 'Benne Standard',
        'image': 'assets/images/trucks/benne/standard.png',
        'capacities': ['5T', '8T', '10T'],
        'description': 'Gravats et déchets',
      },
    ],
    'Depannage': [
      {
        'id': 'depannage_light',
        'name': 'Dépannage Light-weight',
        'image': 'assets/images/trucks/depannage/light_weight.png',
        'capacities': ['Voiture', 'SUV', 'Van'],
        'description': 'Véhicules légers',
      },
      {
        'id': 'depannage_mid',
        'name': 'Dépannage Mid-weight',
        'image': 'assets/images/trucks/depannage/mid_weight.png',
        'capacities': ['Camionnette', 'Petit camion', 'Bus'],
        'description': 'Véhicules moyens',
      },
    ],
    'Citerne': [
      {
        'id': 'citerne_carburant',
        'name': 'Citerne Carburant',
        'image': 'assets/images/trucks/citerne/carburant.png',
        'capacities': ['5000L', '10000L', '15000L'],
        'description': 'Transport de carburant',
      },
      {
        'id': 'citerne_eau',
        'name': 'Citerne Eau',
        'image': 'assets/images/trucks/citerne/eau.png',
        'capacities': ['5000L', '10000L', '20000L'],
        'description': 'Transport d\'eau',
      },
    ],
  };

  List<Map<String, dynamic>> get _availableTruckTypes {
    if (_selectedCategory == null) return [];
    return _truckCategories[_selectedCategory]!;
  }

  List<String> get _availableCapacities {
    if (_selectedTruckType == null) return [];
    final truck = _availableTruckTypes.firstWhere(
      (t) => t['id'] == _selectedTruckType,
      orElse: () => {'capacities': []},
    );
    return List<String>.from(truck['capacities'] ?? []);
  }

  String? get _selectedTruckImage {
    if (_selectedTruckType == null) return null;
    final truck = _availableTruckTypes.firstWhere(
      (t) => t['id'] == _selectedTruckType,
      orElse: () => {},
    );
    return truck['image'];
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
                    Text(
                      "Vehicle Details",
                      style: AppTheme.titleMedium,
                    ),
                  ],
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Vehicle Image Display
                        Container(
                          height: 200,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.05),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: AppTheme.glassBorder),
                          ),
                          child: _selectedTruckImage != null
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(20),
                                  child: Image.asset(
                                    _selectedTruckImage!,
                                    fit: BoxFit.contain,
                                  ),
                                )
                              : Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.local_shipping, 
                                        size: 64, 
                                        color: AppTheme.textGrey.withOpacity(0.5)),
                                    const SizedBox(height: 16),
                                    Text(
                                      "Select truck type to see image",
                                      style: AppTheme.bodyLarge.copyWith(
                                        color: AppTheme.textGrey,
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                        const SizedBox(height: 32),

                        // Category Selection
                        Text(
                          "Truck Category",
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 12),
                        _buildCategoryGrid(),
                        
                        const SizedBox(height: 24),

                        // Truck Type Selection
                        if (_selectedCategory != null) ...[
                          Text(
                            "Truck Type",
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _buildTruckTypeDropdown(),
                          const SizedBox(height: 20),
                        ],

                        // Capacity Selection
                        if (_selectedTruckType != null) ...[
                          Text(
                            "Capacity",
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _buildCapacitySelection(),
                          const SizedBox(height: 20),
                        ],

                        // Vehicle Details
                        if (_selectedCapacity != null) ...[
                          Text(
                            "Vehicle Information",
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: _buildTextField(
                                  "Brand", 
                                  _brandController, 
                                  Icons.branding_watermark,
                                  "e.g., Renault, Mercedes"
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: _buildTextField(
                                  "Model", 
                                  _modelController, 
                                  Icons.model_training,
                                  "e.g., K Range"
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          _buildTextField(
                            "License Plate", 
                            _plateController, 
                            Icons.confirmation_number,
                            "e.g., 16-12345-00"
                          ),
                          const SizedBox(height: 40),
                        ],

                        // Save Button
                        if (_selectedCapacity != null)
                          SizedBox(
                            width: double.infinity,
                            child: AnimatedGradientButton(
                              text: "Save Vehicle Details",
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: const Text("Vehicle details saved successfully!"),
                                      backgroundColor: AppTheme.primaryBlue,
                                      behavior: SnackBarBehavior.floating,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                  );
                                  Navigator.pop(context);
                                }
                              },
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryGrid() {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: _truckCategories.keys.map((category) {
        final isSelected = _selectedCategory == category;
        return GestureDetector(
          onTap: () {
            setState(() {
              _selectedCategory = category;
              _selectedTruckType = null;
              _selectedCapacity = null;
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              gradient: isSelected
                  ? LinearGradient(
                      colors: [
                        AppTheme.primaryBlue,
                        AppTheme.primaryBlue.withOpacity(0.7),
                      ],
                    )
                  : null,
              color: isSelected ? null : Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected 
                    ? AppTheme.primaryBlue 
                    : AppTheme.glassBorder,
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Text(
              category,
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildTruckTypeDropdown() {
    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedTruckType,
          hint: Text(
            "Select truck type",
            style: GoogleFonts.inter(color: AppTheme.textGrey),
          ),
          dropdownColor: AppTheme.darkBackgroundEnd,
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down, color: AppTheme.primaryBlue),
          style: GoogleFonts.inter(color: Colors.white),
          items: _availableTruckTypes.map((truck) {
            return DropdownMenuItem<String>(
              value: truck['id'],
              child: Row(
                children: [
                  const Icon(Icons.local_shipping_outlined, 
                      color: AppTheme.primaryBlue, size: 20),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          truck['name'],
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          truck['description'],
                          style: GoogleFonts.inter(
                            fontSize: 11,
                            color: AppTheme.textGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
          onChanged: (newValue) {
            setState(() {
              _selectedTruckType = newValue;
              _selectedCapacity = null;
            });
          },
        ),
      ),
    );
  }

  Widget _buildCapacitySelection() {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: _availableCapacities.map((capacity) {
        final isSelected = _selectedCapacity == capacity;
        return GestureDetector(
          onTap: () {
            setState(() {
              _selectedCapacity = capacity;
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              gradient: isSelected
                  ? LinearGradient(
                      colors: [
                        AppTheme.electricBlue,
                        AppTheme.electricBlue.withOpacity(0.7),
                      ],
                    )
                  : null,
              color: isSelected ? null : Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected 
                    ? AppTheme.electricBlue 
                    : AppTheme.glassBorder,
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.scale,
                  size: 16,
                  color: isSelected ? Colors.white : AppTheme.electricBlue,
                ),
                const SizedBox(width: 8),
                Text(
                  capacity,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildTextField(
    String label, 
    TextEditingController controller, 
    IconData icon,
    String hint,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTheme.bodyLarge.copyWith(color: AppTheme.textGrey),
        ),
        const SizedBox(height: 8),
        GlassCard(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: TextFormField(
            controller: controller,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              border: InputBorder.none,
              icon: Icon(icon, color: AppTheme.primaryBlue),
              hintText: hint,
              hintStyle: GoogleFonts.inter(
                color: AppTheme.textGrey.withOpacity(0.5),
                fontSize: 13,
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Required';
              }
              return null;
            },
          ),
        ),
      ],
    );
  }
}
