import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_background.dart';
import '../widgets/animated_button.dart';
import '../utils/algerian_locations.dart';
import 'client_truck_selection_screen.dart';

class ClientReservationScreen extends StatefulWidget {
  final String? reservationType;
  
  const ClientReservationScreen({super.key, this.reservationType});

  @override
  State<ClientReservationScreen> createState() => _ClientReservationScreenState();
}

class _ClientReservationScreenState extends State<ClientReservationScreen> {
  final TextEditingController _pickupController = TextEditingController();
  final TextEditingController _deliveryController = TextEditingController();
  final MapController _mapController = MapController();
  
  LatLng _currentLocation = const LatLng(36.7538, 3.0588); // Algiers center
  LatLng? _pickupLocation;
  LatLng? _deliveryLocation;
  
  bool _isLoadingLocation = false;
  bool _showPickupSuggestions = false;
  bool _showDeliverySuggestions = false;
  
  List<Map<String, dynamic>> _pickupSuggestions = [];
  List<Map<String, dynamic>> _deliverySuggestions = [];

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  @override
  void dispose() {
    _pickupController.dispose();
    _deliveryController.dispose();
    super.dispose();
  }

  Future<void> _getCurrentLocation() async {
    setState(() => _isLoadingLocation = true);
    
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.whileInUse || 
          permission == LocationPermission.always) {
        Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high,
        );
        
        setState(() {
          _currentLocation = LatLng(position.latitude, position.longitude);
          _mapController.move(_currentLocation, 13.0);
        });
      }
    } catch (e) {
      print('Error getting location: $e');
    } finally {
      setState(() => _isLoadingLocation = false);
    }
  }

  void _searchCities(String query, bool isPickup) {
    if (query.isEmpty) {
      setState(() {
        if (isPickup) {
          _showPickupSuggestions = false;
          _pickupSuggestions = [];
        } else {
          _showDeliverySuggestions = false;
          _deliverySuggestions = [];
        }
      });
      return;
    }

    final suggestions = AlgerianLocations.locations.where((city) {
      final cityName = city['name'].toString().toLowerCase();
      final cityNameAr = city['name_ar'].toString();
      final wilaya = city['wilaya'].toString().toLowerCase();
      final searchQuery = query.toLowerCase();
      return cityName.contains(searchQuery) || 
             cityNameAr.contains(query) ||
             wilaya.contains(searchQuery);
    }).toList();

    setState(() {
      if (isPickup) {
        _pickupSuggestions = suggestions;
        _showPickupSuggestions = suggestions.isNotEmpty;
      } else {
        _deliverySuggestions = suggestions;
        _showDeliverySuggestions = suggestions.isNotEmpty;
      }
    });
  }

  void _selectCity(Map<String, dynamic> city, bool isPickup) {
    final location = LatLng(city['lat'], city['lng']);
    
    setState(() {
      if (isPickup) {
        _pickupController.text = city['name'];
        _pickupLocation = location;
        _showPickupSuggestions = false;
      } else {
        _deliveryController.text = city['name'];
        _deliveryLocation = location;
        _showDeliverySuggestions = false;
      }
    });

    if (_pickupLocation != null && _deliveryLocation != null) {
      _mapController.move(
        LatLng(
          (_pickupLocation!.latitude + _deliveryLocation!.latitude) / 2,
          (_pickupLocation!.longitude + _deliveryLocation!.longitude) / 2,
        ),
        7.0,
      );
    } else {
      _mapController.move(location, 10.0);
    }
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
                  children: [
                    AnimatedIconButton(
                      icon: Icons.arrow_back_rounded,
                      onPressed: () => Navigator.pop(context),
                      size: 40,
                    ),
                    const SizedBox(width: AppTheme.spacingM),
                    Text(
                      "Select Route",
                      style: AppTheme.titleLarge.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),

              // Map Area
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: AppTheme.spacingL),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppTheme.radiusXL),
                    border: Border.all(color: AppTheme.glassBorder),
                    boxShadow: AppTheme.shadowLG,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AppTheme.radiusXL),
                    child: Stack(
                      children: [
                        FlutterMap(
                          mapController: _mapController,
                          options: MapOptions(
                            initialCenter: _currentLocation,
                            initialZoom: 6.0,
                            minZoom: 5.0,
                            maxZoom: 18.0,
                          ),
                          children: [
                            TileLayer(
                              urlTemplate: 'https://{s}.basemaps.cartocdn.com/light_all/{z}/{x}/{y}.png',
                              subdomains: const ['a', 'b', 'c'],
                              userAgentPackageName: 'com.example.truck_app',
                            ),
                            MarkerLayer(
                              markers: [
                                if (_pickupLocation != null)
                                  Marker(
                                    point: _pickupLocation!,
                                    width: 50,
                                    height: 50,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        gradient: AppTheme.primaryGradient,
                                        shape: BoxShape.circle,
                                        boxShadow: AppTheme.glowShadow(AppTheme.primaryBlue),
                                      ),
                                      child: const Icon(
                                        Icons.home_rounded,
                                        color: Colors.white,
                                        size: 24,
                                      ),
                                    ),
                                  ),
                                if (_deliveryLocation != null)
                                  Marker(
                                    point: _deliveryLocation!,
                                    width: 50,
                                    height: 50,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        gradient: AppTheme.primaryGradient,
                                        shape: BoxShape.circle,
                                        boxShadow: AppTheme.glowShadow(AppTheme.primaryBlue),
                                      ),
                                      child: const Icon(
                                        Icons.location_on_rounded,
                                        color: Colors.white,
                                        size: 24,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),

                        if (_isLoadingLocation)
                          Container(
                            color: Colors.black.withOpacity(0.3),
                            child: const Center(
                              child: CircularProgressIndicator(
                                color: AppTheme.primaryBlue,
                              ),
                            ),
                          ),

                        Positioned(
                          right: 16,
                          bottom: 16,
                          child: FloatingActionButton(
                            mini: true,
                            backgroundColor: AppTheme.surfaceColor,
                            onPressed: _getCurrentLocation,
                            child: const Icon(
                              Icons.my_location,
                              color: AppTheme.primaryBlue,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: AppTheme.spacingL),

              // Destination Input Section
              Container(
                padding: const EdgeInsets.all(AppTheme.spacingXL),
                decoration: BoxDecoration(
                  color: AppTheme.surfaceColor,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(AppTheme.radiusXL)),
                  boxShadow: AppTheme.shadowLG,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Where are you going?",
                      style: AppTheme.titleMedium.copyWith(
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: AppTheme.spacingL),

                    // Pickup Location
                    _buildLocationInput(
                      controller: _pickupController,
                      hint: "Pickup location",
                      icon: Icons.my_location_rounded,
                      showSuggestions: _showPickupSuggestions,
                      suggestions: _pickupSuggestions,
                      onChanged: (value) => _searchCities(value, true),
                      onSuggestionTap: (city) => _selectCity(city, true),
                    ),

                    const SizedBox(height: AppTheme.spacingM),

                    // Delivery Location
                    _buildLocationInput(
                      controller: _deliveryController,
                      hint: "Delivery location",
                      icon: Icons.location_on_rounded,
                      showSuggestions: _showDeliverySuggestions,
                      suggestions: _deliverySuggestions,
                      onChanged: (value) => _searchCities(value, false),
                      onSuggestionTap: (city) => _selectCity(city, false),
                    ),

                    const SizedBox(height: AppTheme.spacingXL),

                    // Action Buttons
                    Row(
                      children: [
                        Expanded(
                          child: AnimatedGradientButton(
                            text: "Save Trip",
                            onPressed: () {},
                            height: AppTheme.buttonHeightL,
                          ),
                        ),
                        const SizedBox(width: AppTheme.spacingM),
                        Expanded(
                          child: AnimatedGradientButton(
                            text: "Continue",
                            onPressed: _pickupLocation != null && _deliveryLocation != null
                                ? () {
                                    Navigator.push(
                                      context,
                                      PageRouteBuilder(
                                        pageBuilder: (context, animation, secondaryAnimation) =>
                                            ClientTruckSelectionScreen(
                                          pickupLocation: _pickupController.text,
                                          deliveryLocation: _deliveryController.text,
                                        ),
                                        transitionsBuilder: (context, animation, secondaryAnimation, child) {
                                          return FadeTransition(opacity: animation, child: child);
                                        },
                                        transitionDuration: AppTheme.animationNormal,
                                      ),
                                    );
                                  }
                                : () {}, // Disabled state handled by opacity usually, or add logic to button
                            height: AppTheme.buttonHeightL,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLocationInput({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    required bool showSuggestions,
    required List<Map<String, dynamic>> suggestions,
    required Function(String) onChanged,
    required Function(Map<String, dynamic>) onSuggestionTap,
  }) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingL, vertical: AppTheme.spacingM),
          decoration: BoxDecoration(
            color: AppTheme.darkBackgroundStart,
            borderRadius: BorderRadius.circular(AppTheme.radiusL),
            border: Border.all(color: AppTheme.glassBorder),
          ),
          child: Row(
            children: [
              Icon(icon, color: AppTheme.primaryBlue, size: 24),
              const SizedBox(width: AppTheme.spacingM),
              Expanded(
                child: TextField(
                  controller: controller,
                  onChanged: onChanged,
                  style: AppTheme.bodyLarge,
                  decoration: InputDecoration(
                    hintText: hint,
                    hintStyle: AppTheme.bodyLarge.copyWith(color: AppTheme.textMuted),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),
              if (controller.text.isNotEmpty)
                GestureDetector(
                  onTap: () => controller.clear(),
                  child: Icon(Icons.close_rounded, color: AppTheme.textGrey, size: 20),
                ),
            ],
          ),
        ),

        if (showSuggestions && suggestions.isNotEmpty)
          Container(
            margin: const EdgeInsets.only(top: 8),
            decoration: BoxDecoration(
              color: AppTheme.surfaceColor,
              borderRadius: BorderRadius.circular(AppTheme.radiusL),
              border: Border.all(color: AppTheme.glassBorder),
              boxShadow: AppTheme.shadowMD,
            ),
            child: ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: suggestions.length > 5 ? 5 : suggestions.length,
              itemBuilder: (context, index) {
                final city = suggestions[index];
                return ListTile(
                  dense: true,
                  leading: const Icon(Icons.location_city_rounded, color: AppTheme.primaryBlue, size: 20),
                  title: Text(
                    city['name'],
                    style: AppTheme.bodyMedium.copyWith(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    '${city['wilaya']} • ${city['name_ar']}',
                    style: AppTheme.bodySmall.copyWith(color: AppTheme.textMuted),
                  ),
                  onTap: () => onSuggestionTap(city),
                );
              },
            ),
          ),
      ],
    );
  }
}
