import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import 'client_live_tracking_screen.dart';

class ClientSearchingDriversScreen extends StatefulWidget {
  final String cargoTitle;
  final String pickupLocation;
  final String deliveryLocation;
  final String truckType;
  final String capacity;
  final String offerId;

  const ClientSearchingDriversScreen({
    super.key,
    required this.cargoTitle,
    required this.pickupLocation,
    required this.deliveryLocation,
    required this.truckType,
    required this.capacity,
    required this.offerId,
  });

  @override
  State<ClientSearchingDriversScreen> createState() => _ClientSearchingDriversScreenState();
}

class _ClientSearchingDriversScreenState extends State<ClientSearchingDriversScreen>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  final MapController _mapController = MapController();
  
  // Simulation state
  int _viewingCount = 0;
  final List<Map<String, dynamic>> _foundDrivers = [];
  final List<LatLng> _driverLocations = []; // For map markers
  Timer? _simulationTimer;
  
  // Design tokens
  static const Color _backgroundCard = Color(0xFF1A1A1E);
  static const Color _surfaceBorder = Color(0x0FFFFFFF);
  static const Color _textPrimary = Color(0xFFFFFFFF);
  static const Color _textSecondary = Color(0x99FFFFFF);
  static const Color _accentBlue = Color(0xFF0066FF);
  static const Color _accentGreen = Color(0xFF34C759);

  // Center location (Algiers)
  final LatLng _center = const LatLng(36.7538, 3.0588);

  @override
  void initState() {
    super.initState();
    
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat();
    
    _pulseAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeOut),
    );

    _startSimulation();
  }

  void _startSimulation() {
    // Phase 1: Drivers viewing (simulated by markers appearing)
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _viewingCount = 3;
          // Add random driver locations around center
          _driverLocations.add(LatLng(_center.latitude + 0.005, _center.longitude + 0.005));
          _driverLocations.add(LatLng(_center.latitude - 0.004, _center.longitude + 0.002));
          _driverLocations.add(LatLng(_center.latitude + 0.002, _center.longitude - 0.006));
        });
      }
    });
    
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        setState(() {
          _viewingCount = 5;
          _driverLocations.add(LatLng(_center.latitude - 0.003, _center.longitude - 0.004));
          _driverLocations.add(LatLng(_center.latitude + 0.006, _center.longitude - 0.002));
        });
      }
    });

    // Phase 2: First Driver Found (Offer)
    Future.delayed(const Duration(seconds: 6), () {
      if (mounted) {
        setState(() {
          _foundDrivers.add({
            'id': 'd1',
            'name': 'Ahmed Benali',
            'rating': 4.8,
            'vehicle': 'Renault Master',
            'price': '1500 DA',
            'time': '15 min',
            'image': null,
          });
        });
      }
    });

    // Phase 3: Second Driver Found (Best Price)
    Future.delayed(const Duration(seconds: 9), () {
      if (mounted) {
        setState(() {
          _foundDrivers.add({
            'id': 'd2',
            'name': 'Karim Saidi',
            'rating': 4.9,
            'vehicle': 'Peugeot Boxer',
            'price': '1400 DA',
            'time': '12 min',
            'isBestPrice': true,
            'image': null,
          });
        });
      }
    });
  }

  void _acceptDriver(Map<String, dynamic> driver) {
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            ClientLiveTrackingScreen(
          offerId: widget.offerId,
          driverId: driver['id'],
          driverData: driver,
        ),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: AppTheme.animationNormal,
      ),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _simulationTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Shift map center North to push the user location (radar) down visually
    final mapCenter = LatLng(_center.latitude + 0.008, _center.longitude);

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Real Map Background
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: mapCenter, // Adjusted center
              initialZoom: 14.0,
            ),
            children: [
              // Premium Interactive Map Layer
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
              // Radar Animation Overlay on Map
              MarkerLayer(
                markers: [
                  // Center Radar (User Location)
                  Marker(
                    point: _center,
                    width: 400,
                    height: 400,
                    child: AnimatedBuilder(
                      animation: _pulseAnimation,
                      builder: (context, child) {
                        return CustomPaint(
                          painter: _MapRadarPainter(
                            progress: _pulseAnimation.value,
                            color: _accentBlue,
                          ),
                        );
                      },
                    ),
                  ),
                  // User Location Dot
                  Marker(
                    point: _center,
                    width: 20,
                    height: 20,
                    child: Container(
                      decoration: BoxDecoration(
                        color: _accentBlue,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                        boxShadow: [
                          BoxShadow(
                            color: _accentBlue.withOpacity(0.5),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Nearby Drivers
                  ..._driverLocations.map((loc) => Marker(
                    point: loc,
                    width: 40,
                    height: 40,
                    child: _buildMapDriverMarker(),
                  )),
                ],
              ),
            ],
          ),

          // Top Gradient Overlay
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 200,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.9),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // Header & Order Brief
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Column(
                children: [
                  // Header
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: const Color(0xFF1F1F24),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: _surfaceBorder),
                            ),
                            child: Icon(
                              Icons.arrow_back_ios_new_rounded,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: _accentBlue.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: _accentBlue.withOpacity(0.5)),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.visibility, color: _accentBlue, size: 14),
                              const SizedBox(width: 8),
                              Text(
                                "$_viewingCount drivers viewing",
                                style: GoogleFonts.inter(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: _accentBlue,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 40),
                      ],
                    ),
                  ),

                  // Order Brief (Moved to Top)
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: _backgroundCard.withOpacity(0.95),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: _surfaceBorder),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "ORDER BRIEF",
                          style: GoogleFonts.inter(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: _textSecondary,
                            letterSpacing: 1.0,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Icon(Icons.my_location_rounded, color: _accentBlue, size: 16),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                widget.pickupLocation,
                                style: GoogleFonts.inter(
                                  fontSize: 13,
                                  color: _textPrimary,
                                  fontWeight: FontWeight.w500,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(Icons.location_on_rounded, color: _accentBlue, size: 16),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                widget.deliveryLocation,
                                style: GoogleFonts.inter(
                                  fontSize: 13,
                                  color: _textPrimary,
                                  fontWeight: FontWeight.w500,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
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

          // Bottom Content (Offers)
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.5,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (_foundDrivers.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
                        decoration: BoxDecoration(
                          color: _backgroundCard,
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                          border: Border(top: BorderSide(color: _surfaceBorder)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "Offers Received (${_foundDrivers.length})",
                              style: GoogleFonts.inter(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: _textPrimary,
                              ),
                            ),
                            const SizedBox(height: 16),
                            ..._foundDrivers.map((driver) => _buildDriverCard(driver)),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMapDriverMarker() {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 500),
      curve: Curves.elasticOut,
      builder: (context, value, child) {
        return Transform.scale(
          scale: value,
          child: Container(
            decoration: BoxDecoration(
              color: _backgroundCard,
              shape: BoxShape.circle,
              border: Border.all(color: _accentBlue, width: 2),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(Icons.person, color: Colors.white, size: 24),
          ),
        );
      },
    );
  }

  Widget _buildDriverCard(Map<String, dynamic> driver) {
    final isBestPrice = driver['isBestPrice'] == true;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 12), // Reduced margin
      padding: const EdgeInsets.all(12), // Reduced padding
      decoration: BoxDecoration(
        color: const Color(0xFF25252A),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isBestPrice ? _accentGreen : _surfaceBorder,
          width: isBestPrice ? 1.5 : 1,
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 44, // Smaller avatar
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFF35353C),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.person, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          driver['name'],
                          style: GoogleFonts.inter(
                            fontSize: 15, // Smaller font
                            fontWeight: FontWeight.w600,
                            color: _textPrimary,
                          ),
                        ),
                        if (isBestPrice) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: _accentGreen.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              "BEST",
                              style: GoogleFonts.inter(
                                fontSize: 9,
                                fontWeight: FontWeight.w700,
                                color: _accentGreen,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "${driver['rating']} ★ • ${driver['vehicle']}",
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: _textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    driver['price'],
                    style: GoogleFonts.inter(
                      fontSize: 16, // Smaller font
                      fontWeight: FontWeight.w700,
                      color: _textPrimary,
                    ),
                  ),
                  Text(
                    driver['time'],
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: _textSecondary,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12), // Reduced spacing
          GestureDetector(
            onTap: () => _acceptDriver(driver),
            child: Container(
              width: double.infinity,
              height: 40, // Reduced height
              decoration: BoxDecoration(
                color: _accentBlue,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(
                  "Accept Offer",
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Custom Painter for Radar on Map
class _MapRadarPainter extends CustomPainter {
  final double progress;
  final Color color;

  _MapRadarPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final maxRadius = size.width / 2;

    // Draw pulsing waves
    for (int i = 0; i < 3; i++) {
      final waveProgress = (progress + (i * 0.33)) % 1.0;
      final waveRadius = maxRadius * waveProgress;
      final opacity = (1 - waveProgress) * 0.3;
      
      final wavePaint = Paint()
        ..color = color.withOpacity(opacity)
        ..style = PaintingStyle.fill; // Fill for map radar effect
      
      canvas.drawCircle(center, waveRadius, wavePaint);
      
      final strokePaint = Paint()
        ..color = color.withOpacity(opacity)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1;
        
      canvas.drawCircle(center, waveRadius, strokePaint);
    }
  }

  @override
  bool shouldRepaint(_MapRadarPainter oldDelegate) => true;
}
