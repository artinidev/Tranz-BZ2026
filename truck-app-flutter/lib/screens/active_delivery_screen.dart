import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../theme/app_theme.dart';
import '../services/notification_service.dart';
import 'delivery_invoice_screen.dart';

class ActiveDeliveryScreen extends StatefulWidget {
  final Map<String, dynamic> offer;

  const ActiveDeliveryScreen({super.key, required this.offer});

  @override
  State<ActiveDeliveryScreen> createState() => _ActiveDeliveryScreenState();
}

class _ActiveDeliveryScreenState extends State<ActiveDeliveryScreen>
    with SingleTickerProviderStateMixin {
  Timer? _timer;
  Timer? _locationTimer;
  int _elapsedSeconds = 0;
  bool _isDelivered = false;
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  
  // Map and location
  final MapController _mapController = MapController();
  LatLng? _currentLocation;
  LatLng? _destination;
  double _currentSpeed = 0;
  double _totalDistance = 0;
  List<LatLng> _routePoints = [];
  bool _isLoadingLocation = true;

  // Design tokens
  static const Color _backgroundPrimary = Color(0xFF0C0C0E);
  static const Color _backgroundCard = Color(0xFF1A1A1E);
  static const Color _backgroundCardAlt = Color(0xFF1F1F24);
  static const Color _surfaceBorder = Color(0x0FFFFFFF);
  static const Color _surfaceButton = Color(0xFF1F1F24);
  static const Color _textPrimary = Color(0xFFFFFFFF);
  static const Color _textSecondary = Color(0x99FFFFFF);
  static const Color _textTertiary = Color(0x66FFFFFF);
  static const Color _accentIcon = Color(0xD9FFFFFF);
  static const Color _accentBlue = Color(0xFF0066FF);

  @override
  void initState() {
    super.initState();
    _startTimer();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();
    _pulseAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeOut),
    );
    
    _initializeLocation();
    // Start simulation for smooth movement in demo
    _startSimulation();
  }

  int _currentPathIndex = 0;
  final List<LatLng> _simulatedPath = [
    const LatLng(35.5559, 5.0892), // Batna
    const LatLng(35.65, 5.2),
    const LatLng(35.8, 5.0),
    const LatLng(36.0, 4.8),
    const LatLng(36.2, 4.5),
    const LatLng(36.4, 4.0),
    const LatLng(36.5, 3.5),
    const LatLng(36.7538, 3.0588), // Algiers
  ];

  void _startSimulation() {
    _locationTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (_currentPathIndex < _simulatedPath.length - 1) {
        setState(() {
          _currentPathIndex++;
          _currentLocation = _simulatedPath[_currentPathIndex];
          _currentSpeed = 65.0 + (math.Random().nextDouble() * 15.0);
          _calculateRoute();
        });
        
        // Auto-center map if not manually dragged far away
        try {
          _mapController.move(_currentLocation!, _mapController.camera.zoom);
        } catch (_) {
          // Controller might not be ready yet
        }
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _locationTimer?.cancel();
    _pulseController.dispose();
    super.dispose();
  }

  Future<void> _initializeLocation() async {
    try {
      // Check permissions
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        // Use default location if permission denied
        setState(() {
          _currentLocation = LatLng(35.5559, 5.0892); // Batna, Algeria
          _destination = LatLng(36.7538, 3.0588); // Algiers, Algeria
          _isLoadingLocation = false;
        });
        _calculateRoute();
        return;
      }

      // Get current position
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      setState(() {
        _currentLocation = LatLng(position.latitude, position.longitude);
        // Set destination (example: Algiers)
        _destination = LatLng(36.7538, 3.0588);
        _isLoadingLocation = false;
      });

      // Center map on current location - Handled by onMapReady and Simulation
      _calculateRoute();
    } catch (e) {
      print('Error getting location: $e');
      setState(() {
        _currentLocation = LatLng(35.5559, 5.0892);
        _destination = LatLng(36.7538, 3.0588);
        _isLoadingLocation = false;
      });
      _calculateRoute();
    }
  }

  void _startLocationTracking() {
    // We already have _startSimulation running for demo stability
  }

  void _calculateRoute() {
    if (_currentLocation == null || _destination == null) return;

    // Simple straight line route (in production, use a routing API)
    _routePoints = [_currentLocation!, _destination!];

    // Calculate distance
    final Distance distance = const Distance();
    _totalDistance = distance.as(
      LengthUnit.Kilometer,
      _currentLocation!,
      _destination!,
    );

    setState(() {});
  }

  Future<void> _saveToHistory() async {
    try {
      final historyRef = FirebaseFirestore.instance.collection('shipment_history');
      await historyRef.add({
        ...widget.offer,
        'completedAt': FieldValue.serverTimestamp(),
        'finalStatus': 'Delivered',
        'tripDuration': _elapsedSeconds,
      });
    } catch (e) {
      print("Error saving to history: $e");
    }
  }

  void _handleCompleteDelivery() async {
    // 1. Close bottom sheet
    Navigator.pop(context);

    // 2. Save to history
    await _saveToHistory();

    // 3. Fire notifications for BOTH driver and client
    await DeliveryNotificationService().notifyDeliveryCompleted(widget.offer);

    // 4. Show premium in-app snackbar
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                const Icon(Icons.stars_rounded, color: Colors.white, size: 28),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Congrats!",
                        style: GoogleFonts.inter(
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        "You completed the delivery successfully.",
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          backgroundColor: const Color(0xFF34C759),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          margin: const EdgeInsets.all(20),
          duration: const Duration(seconds: 4),
        ),
      );

      // 5. Navigate to Invoice Screen
      Future.delayed(const Duration(milliseconds: 1500), () {
        if (mounted) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DeliveryInvoiceScreen(deliveryData: widget.offer),
            ),
          );
        }
      });
    }
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _elapsedSeconds++;
      });
    });
  }

  String _formatDuration(int seconds) {
    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;
    final secs = seconds % 60;
    return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundPrimary,
      body: SafeArea(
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
                        color: _surfaceButton,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: _accentIcon,
                        size: 18,
                      ),
                    ),
                  ),
                  Text(
                    "Active Delivery",
                    style: GoogleFonts.inter(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: _textPrimary,
                    ),
                  ),
                  const SizedBox(width: 40),
                ],
              ),
            ),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    const SizedBox(height: 8),

                    // Map Card with Real Google Maps
                    Container(
                      height: 300,
                      decoration: BoxDecoration(
                        color: const Color(0xFF1A1D2E),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: _surfaceBorder, width: 1),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: _isLoadingLocation
                            ? Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    CircularProgressIndicator(
                                      color: AppTheme.primaryBlue,
                                    ),
                                    const SizedBox(height: 16),
                                    Text(
                                      'Loading map...',
                                      style: GoogleFonts.inter(
                                        color: _textSecondary,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : Stack(
                                children: [
                                  // Flutter Map with OpenStreetMap
                                  FlutterMap(
                                    mapController: _mapController,
                                      options: MapOptions(
                                        initialCenter: _currentLocation ?? const LatLng(35.5559, 5.0892),
                                        initialZoom: 11,
                                        minZoom: 5,
                                        maxZoom: 18,
                                        interactionOptions: const InteractionOptions(
                                          flags: InteractiveFlag.all,
                                        ),
                                        onMapReady: () {
                                          if (_currentLocation != null) {
                                            _mapController.move(_currentLocation!, 11);
                                          }
                                        },
                                      ),
                                    children: [
                                      // High Quality Roadmap Tiles (Modern 2025 Style)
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
                                      
                                      // Route polyline
                                      if (_routePoints.isNotEmpty)
                                        PolylineLayer(
                                          polylines: [
                                            Polyline(
                                              points: _routePoints,
                                              color: AppTheme.primaryBlue,
                                              strokeWidth: 4,
                                              borderColor: Colors.white,
                                              borderStrokeWidth: 1,
                                            ),
                                          ],
                                        ),
                                      
                                      // Markers
                                      MarkerLayer(
                                        markers: [
                                          // Current location (truck) marker
                                          if (_currentLocation != null)
                                            Marker(
                                              point: _currentLocation!,
                                              width: 80,
                                              height: 80,
                                              child: AnimatedBuilder(
                                                animation: _pulseAnimation,
                                                builder: (context, child) {
                                                  final value = _pulseAnimation.value;
                                                  return Stack(
                                                    alignment: Alignment.center,
                                                    children: [
                                                      // Outer pulse
                                                      Container(
                                                        width: 40 + (value * 30),
                                                        height: 40 + (value * 30),
                                                        decoration: BoxDecoration(
                                                          color: AppTheme.primaryBlue.withOpacity(0.3 * (1 - value)),
                                                          shape: BoxShape.circle,
                                                        ),
                                                      ),
                                                      // Inner pulse
                                                      Container(
                                                        width: 40 + (value * 15),
                                                        height: 40 + (value * 15),
                                                        decoration: BoxDecoration(
                                                          color: AppTheme.primaryBlue.withOpacity(0.5 * (1 - value)),
                                                          shape: BoxShape.circle,
                                                        ),
                                                      ),
                                                      // Truck icon
                                                      Container(
                                                        width: 40,
                                                        height: 40,
                                                        decoration: BoxDecoration(
                                                          gradient: LinearGradient(
                                                            colors: [
                                                              AppTheme.primaryBlue,
                                                              AppTheme.accentBlue,
                                                            ],
                                                          ),
                                                          shape: BoxShape.circle,
                                                          border: Border.all(color: Colors.white, width: 3),
                                                          boxShadow: [
                                                            BoxShadow(
                                                              color: AppTheme.primaryBlue.withOpacity(0.6),
                                                              blurRadius: 12,
                                                              spreadRadius: 3,
                                                            ),
                                                          ],
                                                        ),
                                                        child: const Icon(
                                                          Icons.local_shipping_rounded,
                                                          color: Colors.white,
                                                          size: 20,
                                                        ),
                                                      ),
                                                    ],
                                                  );
                                                },
                                              ),
                                            ),
                                          
                                          // Destination marker
                                          if (_destination != null)
                                            Marker(
                                              point: _destination!,
                                              width: 40,
                                              height: 40,
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color: Colors.red,
                                                  shape: BoxShape.circle,
                                                  border: Border.all(color: Colors.white, width: 3),
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: Colors.red.withOpacity(0.5),
                                                      blurRadius: 8,
                                                      spreadRadius: 2,
                                                    ),
                                                  ],
                                                ),
                                                child: const Icon(
                                                  Icons.location_on,
                                                  color: Colors.white,
                                                  size: 20,
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  
                                  // Location label overlay
                                  if (_currentLocation != null)
                                    Positioned(
                                      top: 16,
                                      left: 16,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          color: _backgroundCard.withOpacity(0.95),
                                          borderRadius: BorderRadius.circular(8),
                                          border: Border.all(
                                            color: AppTheme.primaryBlue.withOpacity(0.5),
                                            width: 1,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withOpacity(0.3),
                                              blurRadius: 8,
                                            ),
                                          ],
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Container(
                                              width: 8,
                                              height: 8,
                                              decoration: BoxDecoration(
                                                color: Colors.green,
                                                shape: BoxShape.circle,
                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            Text(
                                              "Live Tracking",
                                              style: GoogleFonts.inter(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600,
                                                color: _textPrimary,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  
                                  // Recenter button
                                  Positioned(
                                    bottom: 16,
                                    right: 16,
                                    child: GestureDetector(
                                      onTap: () {
                                        if (_currentLocation != null) {
                                          _mapController.move(_currentLocation!, 12);
                                        }
                                      },
                                      child: Container(
                                        width: 44,
                                        height: 44,
                                        decoration: BoxDecoration(
                                          color: AppTheme.primaryBlue,
                                          shape: BoxShape.circle,
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withOpacity(0.3),
                                              blurRadius: 8,
                                            ),
                                          ],
                                        ),
                                        child: const Icon(
                                          Icons.my_location,
                                          color: Colors.white,
                                          size: 20,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Timer Card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: _backgroundCard,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: _surfaceBorder, width: 1),
                      ),
                      child: Column(
                        children: [
                          Text(
                            _formatDuration(_elapsedSeconds),
                            style: GoogleFonts.inter(
                              fontSize: 64,
                              fontWeight: FontWeight.w700,
                              color: _textPrimary,
                              height: 1,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            "Delivery in progress",
                            style: GoogleFonts.inter(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: _textPrimary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: _accentBlue,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                "En route to destination",
                                style: GoogleFonts.inter(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                  color: _textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Route Info Cards
                    Row(
                      children: [
                        Expanded(
                          child: _buildInfoCard(
                            icon: Icons.my_location_rounded,
                            label: "From",
                            value: "Batna",
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildInfoCard(
                            icon: Icons.location_on_rounded,
                            label: "To",
                            value: "Algiers",
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // Stats Cards
                    Row(
                      children: [
                        Expanded(
                          child: _buildStatCard(
                            value: _totalDistance.toStringAsFixed(0),
                            unit: "km",
                            label: "Distance",
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildStatCard(
                            value: _currentSpeed.toStringAsFixed(0),
                            unit: "km/h",
                            label: "Current Speed",
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // Delivery Checklist
                    _buildChecklistCard(),

                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),

            // Bottom Action Button
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              child: GestureDetector(
                onTap: () {
                  _showDeliveryConfirmation();
                },
                child: Container(
                  width: double.infinity,
                  height: 56,
                  decoration: BoxDecoration(
                    color: _accentBlue,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      "Complete Delivery",
                      style: GoogleFonts.inter(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: _textPrimary,
                      ),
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

  Widget _buildInfoCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _backgroundCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _surfaceBorder, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: _textSecondary, size: 16),
              const SizedBox(width: 6),
              Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: _textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: GoogleFonts.inter(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: _textPrimary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required String value,
    required String unit,
    required String label,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _backgroundCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _surfaceBorder, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                value,
                style: GoogleFonts.inter(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: _textPrimary,
                  height: 1,
                ),
              ),
              const SizedBox(width: 4),
              Padding(
                padding: const EdgeInsets.only(bottom: 2),
                child: Text(
                  unit,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: _textSecondary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: _textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChecklistCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _backgroundCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _surfaceBorder, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Delivery Checklist",
            style: GoogleFonts.inter(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: _textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          _buildChecklistItem("Cargo secured", true),
          const SizedBox(height: 12),
          _buildChecklistItem("Route optimized", true),
          const SizedBox(height: 12),
          _buildChecklistItem("Client notified", true),
        ],
      ),
    );
  }

  Widget _buildChecklistItem(String text, bool isChecked) {
    return Row(
      children: [
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            color: isChecked ? _accentBlue : _backgroundCardAlt,
            shape: BoxShape.circle,
            border: Border.all(
              color: isChecked ? _accentBlue : _surfaceBorder,
              width: 2,
            ),
          ),
          child: isChecked
              ? Icon(
                  Icons.check_rounded,
                  color: _textPrimary,
                  size: 14,
                )
              : null,
        ),
        const SizedBox(width: 12),
        Text(
          text,
          style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.w400,
            color: isChecked ? _textPrimary : _textSecondary,
          ),
        ),
      ],
    );
  }

  void _showDeliveryConfirmation() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: _backgroundCard,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: _surfaceBorder,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              "Complete Delivery?",
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: _textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              "Confirm that the goods have been delivered successfully",
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: _textSecondary,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      height: 48,
                      decoration: BoxDecoration(
                        color: _surfaceButton,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: _surfaceBorder),
                      ),
                      child: Center(
                        child: Text(
                          "Cancel",
                          style: GoogleFonts.inter(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: _textSecondary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: GestureDetector(
                    onTap: _handleCompleteDelivery,
                    child: Container(
                      height: 48,
                      decoration: BoxDecoration(
                        color: _accentBlue,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          "Confirm",
                          style: GoogleFonts.inter(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: _textPrimary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

// Custom painter for map grid background
class _MapGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.05)
      ..strokeWidth = 1;

    // Draw vertical lines
    for (double i = 0; i < size.width; i += 40) {
      canvas.drawLine(
        Offset(i, 0),
        Offset(i, size.height),
        paint,
      );
    }

    // Draw horizontal lines
    for (double i = 0; i < size.height; i += 40) {
      canvas.drawLine(
        Offset(0, i),
        Offset(size.width, i),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Custom painter for route line
class _RouteLinePainter extends CustomPainter {
  final Offset start;
  final Offset end;

  _RouteLinePainter({required this.start, required this.end});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppTheme.primaryBlue
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final startPoint = Offset(size.width * start.dx, size.height * start.dy);
    final endPoint = Offset(size.width * end.dx, size.height * end.dy);

    // Draw dashed line
    _drawDashedLine(canvas, startPoint, endPoint, paint);
  }

  void _drawDashedLine(Canvas canvas, Offset start, Offset end, Paint paint) {
    const dashWidth = 8;
    const dashSpace = 4;
    final distance = (end - start).distance;
    final normalizedDistance = (end - start) / distance;

    double currentDistance = 0;
    while (currentDistance < distance) {
      final dashStart = start + (normalizedDistance * currentDistance);
      final dashEnd = start + (normalizedDistance * (currentDistance + dashWidth));
      canvas.drawLine(dashStart, dashEnd, paint);
      currentDistance += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
