import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../utils/algerian_locations.dart';
import 'client_company_datetime_screen.dart';

class ClientCompanyRouteSelectionScreen extends StatefulWidget {
  final String companyName;
  final Color companyColor;
  final Map<String, int> selectedTrucks;
  final List<Map<String, dynamic>> truckTypes;

  const ClientCompanyRouteSelectionScreen({
    super.key,
    required this.companyName,
    required this.companyColor,
    required this.selectedTrucks,
    required this.truckTypes,
  });

  @override
  State<ClientCompanyRouteSelectionScreen> createState() =>
      _ClientCompanyRouteSelectionScreenState();
}

class _ClientCompanyRouteSelectionScreenState
    extends State<ClientCompanyRouteSelectionScreen> {
  final TextEditingController _pickupController = TextEditingController();
  final TextEditingController _deliveryController = TextEditingController();
  final MapController _mapController = MapController();

  LatLng? _pickupLocation;
  LatLng? _deliveryLocation;
  bool _showPickupSuggestions = false;
  bool _showDeliverySuggestions = false;
  List<Map<String, dynamic>> _pickupSuggestions = [];
  List<Map<String, dynamic>> _deliverySuggestions = [];

  bool _sameRouteForAll = true;

  @override
  void dispose() {
    _pickupController.dispose();
    _deliveryController.dispose();
    super.dispose();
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
      final searchQuery = query.toLowerCase();
      return cityName.contains(searchQuery);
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
      backgroundColor: const Color(0xFF0C0C0E),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: const Color(0xFF1A1A1E),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Set Route",
                          style: GoogleFonts.inter(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          "Pickup & delivery locations",
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            color: Colors.white.withOpacity(0.6),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Map
            Container(
              height: 200,
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.white.withOpacity(0.1),
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: FlutterMap(
                  mapController: _mapController,
                  options: const MapOptions(
                    initialCenter: LatLng(36.7538, 3.0588),
                    initialZoom: 6.0,
                  ),
                  children: [
                    TileLayer(
                      urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'com.example.truck_app',
                    ),
                    MarkerLayer(
                      markers: [
                        if (_pickupLocation != null)
                          Marker(
                            point: _pickupLocation!,
                            width: 40,
                            height: 40,
                            child: Container(
                              decoration: BoxDecoration(
                                color: widget.companyColor,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.home_rounded,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),
                          ),
                        if (_deliveryLocation != null)
                          Marker(
                            point: _deliveryLocation!,
                            width: 40,
                            height: 40,
                            child: Container(
                              decoration: BoxDecoration(
                                color: widget.companyColor,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.location_on_rounded,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Same Route Toggle
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: GestureDetector(
                onTap: () {
                  setState(() => _sameRouteForAll = !_sameRouteForAll);
                },
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A1E),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        _sameRouteForAll
                            ? Icons.check_box_rounded
                            : Icons.check_box_outline_blank_rounded,
                        color: widget.companyColor,
                        size: 24,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          "Same route for all trucks",
                          style: GoogleFonts.inter(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Location Inputs
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    _buildLocationInput(
                      controller: _pickupController,
                      hint: "Pickup location",
                      icon: Icons.my_location_rounded,
                      showSuggestions: _showPickupSuggestions,
                      suggestions: _pickupSuggestions,
                      onChanged: (value) => _searchCities(value, true),
                      onSuggestionTap: (city) => _selectCity(city, true),
                    ),
                    const SizedBox(height: 16),
                    _buildLocationInput(
                      controller: _deliveryController,
                      hint: "Delivery location",
                      icon: Icons.location_on_rounded,
                      showSuggestions: _showDeliverySuggestions,
                      suggestions: _deliverySuggestions,
                      onChanged: (value) => _searchCities(value, false),
                      onSuggestionTap: (city) => _selectCity(city, false),
                    ),
                  ],
                ),
              ),
            ),

            // Continue Button
            if (_pickupLocation != null && _deliveryLocation != null)
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A1E),
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(24)),
                ),
                child: SafeArea(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ClientCompanyDateTimeScreen(
                            companyName: widget.companyName,
                            companyColor: widget.companyColor,
                            selectedTrucks: widget.selectedTrucks,
                            truckTypes: widget.truckTypes,
                            pickupLocation: _pickupController.text,
                            deliveryLocation: _deliveryController.text,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      height: 56,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            widget.companyColor,
                            widget.companyColor.withOpacity(0.8),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: widget.companyColor.withOpacity(0.3),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Continue",
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Icon(
                            Icons.arrow_forward_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
          ],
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
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: const Color(0xFF1A1A1E),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(icon, color: widget.companyColor, size: 24),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: controller,
                  onChanged: onChanged,
                  style: GoogleFonts.inter(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: hint,
                    hintStyle: GoogleFonts.inter(
                      color: Colors.white.withOpacity(0.5),
                    ),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),
              if (controller.text.isNotEmpty)
                GestureDetector(
                  onTap: () => controller.clear(),
                  child: Icon(
                    Icons.close_rounded,
                    color: Colors.white.withOpacity(0.5),
                    size: 20,
                  ),
                ),
            ],
          ),
        ),
        if (showSuggestions && suggestions.isNotEmpty)
          Container(
            margin: const EdgeInsets.only(top: 8),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1E),
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: suggestions.length > 5 ? 5 : suggestions.length,
              itemBuilder: (context, index) {
                final city = suggestions[index];
                return ListTile(
                  dense: true,
                  leading: Icon(
                    Icons.location_city_rounded,
                    color: widget.companyColor,
                    size: 20,
                  ),
                  title: Text(
                    city['name'],
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  subtitle: Text(
                    city['wilaya'],
                    style: GoogleFonts.inter(
                      color: Colors.white.withOpacity(0.6),
                    ),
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
