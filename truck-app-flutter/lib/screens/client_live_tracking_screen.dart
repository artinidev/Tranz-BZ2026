import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';
import 'loading_goods_screen.dart';
import 'in_app_call_screen.dart';
import '../services/database_service.dart';

class ClientLiveTrackingScreen extends StatefulWidget {
  final String offerId;
  final String driverId;
  final Map<String, dynamic>? driverData;

  const ClientLiveTrackingScreen({
    super.key,
    required this.offerId,
    required this.driverId,
    this.driverData,
  });

  @override
  State<ClientLiveTrackingScreen> createState() => _ClientLiveTrackingScreenState();
}

class _ClientLiveTrackingScreenState extends State<ClientLiveTrackingScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  final MapController _mapController = MapController();

  // Design tokens
  static const Color _backgroundPrimary = Color(0xFF0C0C0E);
  static const Color _backgroundCard = Color(0xFF1A1A1E);
  static const Color _surfaceBorder = Color(0x0FFFFFFF);
  static const Color _surfaceButton = Color(0xFF1F1F24);
  static const Color _textPrimary = Color(0xFFFFFFFF);
  static const Color _textSecondary = Color(0x99FFFFFF);
  static const Color _accentBlue = Color(0xFF0066FF);
  static const Color _accentGreen = Color(0xFF34C759);

  Map<String, dynamic> _driverInfo = {
    'name': 'Ahmed Benali',
    'rating': 4.8,
    'phone': '+213 555 123 456',
    'vehicle': 'Renault Master',
    'plate': '12345 116 16',
    'eta': '15 min',
    'distance': '2.5 km',
  };
  Map<String, dynamic>? _offerData;
  final DatabaseService _dbService = DatabaseService();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    if (widget.driverData != null) {
      _driverInfo = widget.driverData!;
    }
    
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();
    _pulseAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeOut),
    );

    _loadOfferDetails();
  }

  Future<void> _loadOfferDetails() async {
    try {
      final data = await _dbService.getOffer(widget.offerId);
      if (mounted) {
        setState(() {
          _offerData = data;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
           SnackBar(content: Text('Error loading track: $e')),
        );
      }
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    final String url = 'tel:${phoneNumber.replaceAll(RegExp(r'\s+'), '')}';
    try {
      // ignore: deprecated_member_use
      if (await canLaunch(url)) {
        // ignore: deprecated_member_use
        await launch(url);
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Could not launch phone dialer')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  void _showCallOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: _backgroundCard,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          border: Border(top: BorderSide(color: _surfaceBorder)),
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
              "Contact Driver",
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: _textPrimary,
              ),
            ),
            const SizedBox(height: 24),
            
            // Phone Call
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
                _makePhoneCall(_driverInfo['phone'] ?? '');
              },
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _surfaceButton,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: _surfaceBorder),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: _accentGreen.withOpacity(0.15),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.phone, color: _accentGreen, size: 20),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Phone Call",
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: _textPrimary,
                          ),
                        ),
                        Text(
                          "Standard mobile network call",
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            color: _textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 12),
            
            // In-App Call
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => InAppCallScreen(
                      driverName: _driverInfo['name'] ?? 'Driver',
                    ),
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _surfaceButton,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: _surfaceBorder),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: _accentBlue.withOpacity(0.15),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.call, color: _accentBlue, size: 20),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "In-App Call",
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: _textPrimary,
                          ),
                        ),
                        Text(
                          "Free internet call",
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            color: _textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  void _navigateToLoading() {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            LoadingGoodsScreen(
          offer: {
            'id': widget.offerId,
            'driverId': widget.driverId,
            ..._driverInfo,
          },
        ),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: AppTheme.animationNormal,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundPrimary,
      body: Stack(
        children: [
          // Interactive Map with Premium Visuals
          _isLoading 
            ? const Center(child: CircularProgressIndicator(color: _accentBlue))
            : FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: LatLng(
                (_offerData!['from']['lat'] as num).toDouble(),
                (_offerData!['from']['lng'] as num).toDouble(),
              ),
              initialZoom: 13.5,
              minZoom: 5,
              maxZoom: 18,
              interactionOptions: const InteractionOptions(
                flags: InteractiveFlag.all,
              ),
            ),
            children: [
              // High Quality Roadmap Tiles (Modern Neutral Style)
              TileLayer(
                urlTemplate: 'https://mt1.google.com/vt/lyrs=m&x={x}&y={y}&z={z}',
                userAgentPackageName: 'com.example.truck_app',
                // Optional: Apply a subtle "2025" tint to the map
                tileBuilder: (context, widget, tile) {
                  return ColorFiltered(
                    colorFilter: ColorFilter.matrix([
                      0.9, 0, 0, 0, 5,   // R - slightly warmer
                      0, 0.9, 0, 0, 10,  // G - slightly greener
                      0, 0, 1.1, 0, 20,  // B - boost blues for modern look
                      0, 0, 0, 1, 0,     // A
                    ]),
                    child: widget,
                  );
                },
              ),
              
              if (!_isLoading && _offerData != null) ...[
                // Animated Route Polyline
                PolylineLayer(
                  polylines: [
                    // Outer Glow
                    Polyline(
                      points: [
                         LatLng(
                          (_offerData!['from']['lat'] as num).toDouble(),
                          (_offerData!['from']['lng'] as num).toDouble(),
                        ),
                        LatLng(
                          (_offerData!['to']['lat'] as num).toDouble(),
                          (_offerData!['to']['lng'] as num).toDouble(),
                        ),
                      ],
                      strokeWidth: 8.0,
                      color: _accentBlue.withOpacity(0.3),
                    ),
                    // Main Line
                    Polyline(
                      points: [
                        LatLng(
                          (_offerData!['from']['lat'] as num).toDouble(),
                          (_offerData!['from']['lng'] as num).toDouble(),
                        ),
                        LatLng(
                          (_offerData!['to']['lat'] as num).toDouble(),
                          (_offerData!['to']['lng'] as num).toDouble(),
                        ),
                      ],
                      strokeWidth: 4.0,
                      color: _accentBlue,
                      gradientColors: [
                        _accentBlue,
                        const Color(0xFF6366F1), // Indigo shift for 2025 look
                      ],
                    ),
                  ],
                ),
                
                MarkerLayer(
                  markers: [
                    // Destination Marker (Sleek Pin)
                    Marker(
                      point: LatLng(
                          (_offerData!['to']['lat'] as num).toDouble(),
                          (_offerData!['to']['lng'] as num).toDouble(),
                        ),
                      width: 50,
                      height: 50,
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Container(
                              width: 32,
                              height: 32,
                              decoration: const BoxDecoration(
                                color: Colors.redAccent,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.location_on_rounded,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    // Driver Marker (Pulsing Truck) - Using 'from' location as current driver loc for now
                    Marker(
                      point: LatLng(
                          (_offerData!['from']['lat'] as num).toDouble(),
                          (_offerData!['from']['lng'] as num).toDouble(),
                        ),
                      width: 100,
                      height: 100,
                      child: AnimatedBuilder(
                        animation: _pulseAnimation,
                        builder: (context, child) {
                          final value = _pulseAnimation.value;
                          return Stack(
                            alignment: Alignment.center,
                            children: [
                              // 2025 Pulse Ring
                              Container(
                                width: 35 + (value * 50),
                                height: 35 + (value * 50),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: _accentBlue.withOpacity(0.5 * (1 - value)),
                                    width: 2,
                                  ),
                                ),
                              ),
                              // Solid core with shadow
                              Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: _accentBlue,
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.white, width: 3),
                                  boxShadow: [
                                    BoxShadow(
                                      color: _accentBlue.withOpacity(0.4),
                                      blurRadius: 15,
                                      spreadRadius: 5,
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.local_shipping_rounded,
                                  color: Colors.white,
                                  size: 22,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),

          // Top Gradient Overlay
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 160,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.8),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // Header with Back Button and Title
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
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
                          border: Border.all(color: _surfaceBorder),
                        ),
                        child: Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                    Text(
                      "Live Tracking",
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 40),
                  ],
                ),
              ),
            ),
          ),

          // ETA Card (Floating)
          Positioned(
            top: 120,
            left: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: _backgroundCard.withOpacity(0.9),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: _surfaceBorder),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: _accentBlue.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.access_time_filled_rounded,
                      color: _accentBlue,
                      size: 16,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Arriving in",
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          fontWeight: FontWeight.w400,
                          color: _textSecondary,
                        ),
                      ),
                      Text(
                        _driverInfo['eta'] ?? '15 min',
                        style: GoogleFonts.inter(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: _textPrimary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Bottom Sheet - Driver Details
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: _backgroundCard,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                border: Border(top: BorderSide(color: _surfaceBorder)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.4),
                    blurRadius: 20,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: SafeArea(
                top: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Handle
                    Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: _surfaceBorder,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Driver Info
                    Row(
                      children: [
                        // Avatar
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: _surfaceButton,
                            shape: BoxShape.circle,
                            border: Border.all(color: _surfaceBorder),
                          ),
                          child: const Icon(Icons.person, color: _textSecondary),
                        ),
                        const SizedBox(width: 16),
                        
                        // Name & Rating
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _driverInfo['name'] ?? 'Driver',
                                style: GoogleFonts.inter(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: _textPrimary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.star_rounded,
                                    color: Color(0xFFFFB800),
                                    size: 16,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    "${_driverInfo['rating'] ?? 5.0}",
                                    style: GoogleFonts.inter(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: _textPrimary,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Container(
                                    width: 4,
                                    height: 4,
                                    decoration: BoxDecoration(
                                      color: _textSecondary,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    _driverInfo['vehicle'] ?? 'Truck',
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

                        // Call Button
                        GestureDetector(
                          onTap: _showCallOptions,
                          child: Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: _accentGreen.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.phone_rounded,
                              color: _accentGreen,
                              size: 24,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Action Button
                    GestureDetector(
                      onTap: _navigateToLoading,
                      child: Container(
                        width: double.infinity,
                        height: 56,
                        decoration: BoxDecoration(
                          color: _accentBlue,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: Text(
                            "Proceed to Loading",
                            style: GoogleFonts.inter(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: _textPrimary,
                            ),
                          ),
                        ),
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
}
