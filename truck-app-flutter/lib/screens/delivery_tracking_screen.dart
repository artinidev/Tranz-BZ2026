import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_background.dart';
import '../widgets/glass_card.dart';

class DeliveryTrackingScreen extends StatefulWidget {
  final Map<String, dynamic> offer;
  
  const DeliveryTrackingScreen({super.key, required this.offer});

  @override
  State<DeliveryTrackingScreen> createState() => _DeliveryTrackingScreenState();
}

class _DeliveryTrackingScreenState extends State<DeliveryTrackingScreen> {
  final MapController _mapController = MapController();
  
  // Mock coordinates for demo (Algiers -> Oran approx)
  final LatLng _pickup = const LatLng(36.7525, 3.0420); // Algiers
  final LatLng _dropoff = const LatLng(35.6911, -0.6417); // Oran
  final LatLng _currentTruck = const LatLng(36.2, 1.5); // Somewhere in between

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: EnhancedGradientBackground(
        child: SafeArea(
          child: Stack(
            children: [
              // Premium Interactive Map
              FlutterMap(
                mapController: _mapController,
                options: MapOptions(
                  initialCenter: _currentTruck,
                  initialZoom: 8.5,
                  interactionOptions: const InteractionOptions(
                    flags: InteractiveFlag.all,
                  ),
                ),
                children: [
                   // High Quality Roadmap Tiles
                  TileLayer(
                    urlTemplate: 'https://mt1.google.com/vt/lyrs=m&x={x}&y={y}&z={z}',
                    userAgentPackageName: 'com.example.truck_app',
                    tileBuilder: (context, widget, tile) {
                      return ColorFiltered(
                        colorFilter: ColorFilter.matrix([
                          0.9, 0, 0, 0, 5,
                          0, 0.9, 0, 0, 10,
                          0, 0, 1.1, 0, 20,
                          0, 0, 0, 1, 0,
                        ]),
                        child: widget,
                      );
                    },
                  ),
                  
                  // Route with Glow
                  PolylineLayer(
                    polylines: [
                      Polyline(
                        points: [_pickup, _currentTruck, _dropoff],
                        color: AppTheme.primaryBlue.withOpacity(0.3),
                        strokeWidth: 8.0,
                      ),
                      Polyline(
                        points: [_pickup, _currentTruck, _dropoff],
                        color: AppTheme.primaryBlue,
                        strokeWidth: 4.0,
                        gradientColors: [
                          AppTheme.primaryBlue,
                          const Color(0xFF6366F1),
                        ],
                      ),
                    ],
                  ),
                  
                  MarkerLayer(
                    markers: [
                      // Pickup
                      Marker(
                        point: _pickup,
                        width: 24,
                        height: 24,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(color: AppTheme.primaryBlue, width: 4),
                          ),
                        ),
                      ),
                      // Dropoff
                      Marker(
                        point: _dropoff,
                        width: 40,
                        height: 40,
                        child: const Icon(
                          Icons.location_on_rounded, 
                          color: Colors.redAccent, 
                          size: 40,
                        ),
                      ),
                      // Truck
                      Marker(
                        point: _currentTruck,
                        width: 60,
                        height: 60,
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryBlue,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 3),
                            boxShadow: [
                              BoxShadow(
                                color: AppTheme.primaryBlue.withOpacity(0.4),
                                blurRadius: 15,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                          child: const Icon(Icons.local_shipping_rounded, color: Colors.white, size: 28),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              // Top Bar
              Positioned(
                top: 20,
                left: 20,
                right: 20,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppTheme.glassBorder),
                        ),
                        child: const Icon(Icons.arrow_back, color: Colors.white),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppTheme.glassBorder),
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
                            "Live Tracking",
                            style: AppTheme.buttonText.copyWith(fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Bottom Info Card
              Positioned(
                bottom: 20,
                left: 20,
                right: 20,
                child: GlassCard(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Remaining Distance",
                                style: AppTheme.bodyLarge.copyWith(fontSize: 12),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "124 km",
                                style: AppTheme.titleMedium,
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                "Est. Arrival",
                                style: AppTheme.bodyLarge.copyWith(fontSize: 12),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "2h 15m",
                                style: AppTheme.titleMedium.copyWith(color: AppTheme.primaryBlue),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      LinearProgressIndicator(
                        value: 0.6,
                        backgroundColor: Colors.white10,
                        valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primaryBlue),
                        borderRadius: BorderRadius.circular(4),
                      ),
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
}
