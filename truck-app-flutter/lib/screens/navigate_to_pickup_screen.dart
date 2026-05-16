import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';
import '../services/notification_service.dart';
import 'loading_goods_screen.dart';

class NavigateToPickupScreen extends StatefulWidget {
  final Map<String, dynamic> offer;

  const NavigateToPickupScreen({super.key, required this.offer});

  @override
  State<NavigateToPickupScreen> createState() => _NavigateToPickupScreenState();
}

class _NavigateToPickupScreenState extends State<NavigateToPickupScreen> {
  // ─── Design tokens ───────────────────────────────────────────────────────────
  static const Color _bg         = Color(0xFF0C0C0E);
  static const Color _card       = Color(0xFF1A1A1E);
  static const Color _border     = Color(0x0FFFFFFF);
  static const Color _btnSurface = Color(0xFF1F1F24);
  static const Color _white      = Color(0xFFFFFFFF);
  static const Color _white60    = Color(0x99FFFFFF);
  static const Color _blue       = Color(0xFF0066FF);
  static const Color _green      = Color(0xFF34C759);

  // ─── Mock coordinates ────────────────────────────────────────────────────────
  // Driver location (current)
  final LatLng _driverLocation  = const LatLng(35.5553, 6.1740); // Batna centre
  // Client / pickup location
  final LatLng _clientLocation  = const LatLng(35.5800, 6.2100); // ~5 km away

  late final MapController _mapController;

  @override
  void initState() {
    super.initState();
    _mapController = MapController();
  }

  // ─── Call client ─────────────────────────────────────────────────────────────
  Future<void> _callClient() async {
    final phone = widget.offer['clientPhone'] as String? ?? '+213555000111';
    final uri = Uri(scheme: 'tel', path: phone);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Could not launch $phone'),
            backgroundColor: _blue,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final clientName  = widget.offer['company']    as String? ?? 'Ahmed Benali';
    final fromCity    = widget.offer['from']        as String? ?? 'Batna';

    return Scaffold(
      backgroundColor: _bg,
      body: Column(
        children: [
          // ── MAP (takes top half of screen) ──────────────────────────────────
          _buildMap(),

          // ── Scrollable info below the map ───────────────────────────────────
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Column(
                children: [
                  // ETA row
                  _buildEtaRow(),
                  const SizedBox(height: 12),

                  // Distance & Speed stats
                  Row(
                    children: [
                      Expanded(child: _buildStatCard(value: '8.5', unit: 'km',   label: 'Distance',  icon: Icons.straighten_rounded)),
                      const SizedBox(width: 12),
                      Expanded(child: _buildStatCard(value: '12',  unit: 'min',  label: 'ETA',       icon: Icons.timer_rounded)),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Pickup location
                  _buildLocationCard(fromCity),
                  const SizedBox(height: 12),

                  // Client card with call button
                  _buildClientCard(clientName),
                  const SizedBox(height: 12),

                  // Call client CTA
                  _buildCallButton(clientName),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),

          // ── Bottom action ────────────────────────────────────────────────────
          _buildArrivedButton(),
        ],
      ),
    );
  }

  // ─── MAP widget ──────────────────────────────────────────────────────────────
  Widget _buildMap() {
    final bounds = LatLngBounds(_driverLocation, _clientLocation);
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.42,
      child: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCameraFit: CameraFit.bounds(
                bounds: bounds,
                padding: const EdgeInsets.all(60),
              ),
            ),
            children: [
              // Base tile layer (OpenStreetMap — no API key needed)
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.truck_app',
              ),

              // Route polyline
              PolylineLayer(
                polylines: [
                  Polyline(
                    points: [_driverLocation, _clientLocation],
                    strokeWidth: 4,
                    color: _blue,
                  ),
                ],
              ),

              // Markers
              MarkerLayer(
                markers: [
                  // Driver marker
                  Marker(
                    point: _driverLocation,
                    width: 48,
                    height: 48,
                    child: _mapMarker(Icons.local_shipping_rounded, _blue, 'You'),
                  ),
                  // Client marker
                  Marker(
                    point: _clientLocation,
                    width: 48,
                    height: 48,
                    child: _mapMarker(Icons.location_on_rounded, _green, 'Client'),
                  ),
                ],
              ),
            ],
          ),

          // Top bar overlay (back + title)
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: _bg.withOpacity(0.85),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.arrow_back_ios_new_rounded, color: _white, size: 18),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: _bg.withOpacity(0.85),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Navigate to Pickup',
                      style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: _white),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Zoom controls
          Positioned(
            right: 12,
            bottom: 12,
            child: Column(
              children: [
                _mapButton(Icons.add, () => _mapController.move(_mapController.camera.center, _mapController.camera.zoom + 1)),
                const SizedBox(height: 8),
                _mapButton(Icons.remove, () => _mapController.move(_mapController.camera.center, _mapController.camera.zoom - 1)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _mapMarker(IconData icon, Color color, String label) {
    return Column(
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            boxShadow: [BoxShadow(color: color.withOpacity(0.4), blurRadius: 8, offset: const Offset(0, 2))],
          ),
          child: Icon(icon, color: _white, size: 18),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
          decoration: BoxDecoration(color: _bg.withOpacity(0.8), borderRadius: BorderRadius.circular(4)),
          child: Text(label, style: GoogleFonts.inter(fontSize: 9, fontWeight: FontWeight.w600, color: _white)),
        ),
      ],
    );
  }

  Widget _mapButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(color: _bg.withOpacity(0.85), borderRadius: BorderRadius.circular(8)),
        child: Icon(icon, color: _white, size: 18),
      ),
    );
  }

  // ─── ETA row ────────────────────────────────────────────────────────────────
  Widget _buildEtaRow() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: _blue.withOpacity(0.12),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _blue.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: _blue.withOpacity(0.2), shape: BoxShape.circle),
            child: const Icon(Icons.navigation_rounded, color: _blue, size: 20),
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Estimated Arrival', style: GoogleFonts.inter(fontSize: 12, color: _white60)),
              const SizedBox(height: 2),
              Text('12 min · 8.5 km away', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700, color: _white)),
            ],
          ),
          const Spacer(),
          Text('Live', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: _green)),
          const SizedBox(width: 4),
          Container(width: 7, height: 7, decoration: const BoxDecoration(color: _green, shape: BoxShape.circle)),
        ],
      ),
    );
  }

  // ─── Stat card ──────────────────────────────────────────────────────────────
  Widget _buildStatCard({required String value, required String unit, required String label, required IconData icon}) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: _card, borderRadius: BorderRadius.circular(16), border: Border.all(color: _border)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: _white60, size: 16),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(value, style: GoogleFonts.inter(fontSize: 28, fontWeight: FontWeight.w700, color: _white, height: 1)),
              const SizedBox(width: 4),
              Padding(
                padding: const EdgeInsets.only(bottom: 3),
                child: Text(unit, style: GoogleFonts.inter(fontSize: 13, color: _white60)),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(label, style: GoogleFonts.inter(fontSize: 12, color: _white60)),
        ],
      ),
    );
  }

  // ─── Pickup location ────────────────────────────────────────────────────────
  Widget _buildLocationCard(String city) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: _card, borderRadius: BorderRadius.circular(16), border: Border.all(color: _border)),
      child: Row(
        children: [
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(color: _blue.withOpacity(0.15), borderRadius: BorderRadius.circular(10)),
            child: const Icon(Icons.location_on_rounded, color: _blue, size: 20),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Pickup Location', style: GoogleFonts.inter(fontSize: 12, color: _white60)),
              const SizedBox(height: 3),
              Text(city, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: _white)),
            ],
          ),
        ],
      ),
    );
  }

  // ─── Client card ────────────────────────────────────────────────────────────
  Widget _buildClientCard(String name) {
    final initials = name.isNotEmpty ? name[0].toUpperCase() : 'A';
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: _card, borderRadius: BorderRadius.circular(16), border: Border.all(color: _border)),
      child: Row(
        children: [
          Container(
            width: 48, height: 48,
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [AppTheme.primaryBlue, AppTheme.accentBlue]),
              shape: BoxShape.circle,
            ),
            child: Center(child: Text(initials, style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700, color: _white))),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Client', style: GoogleFonts.inter(fontSize: 12, color: _white60)),
                const SizedBox(height: 3),
                Text(name, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: _white)),
              ],
            ),
          ),
          // Quick call icon
          GestureDetector(
            onTap: _callClient,
            child: Container(
              width: 42, height: 42,
              decoration: BoxDecoration(color: _green.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
              child: const Icon(Icons.phone_rounded, color: _green, size: 20),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Call button ────────────────────────────────────────────────────────────
  Widget _buildCallButton(String name) {
    return GestureDetector(
      onTap: _callClient,
      child: Container(
        width: double.infinity,
        height: 52,
        decoration: BoxDecoration(
          color: _green.withOpacity(0.12),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _green.withOpacity(0.4)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.phone_rounded, color: _green, size: 20),
            const SizedBox(width: 10),
            Text(
              'Call $name',
              style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: _green),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Arrived CTA ────────────────────────────────────────────────────────────
  Widget _buildArrivedButton() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
      child: GestureDetector(
        onTap: () async {
          // ── Notify both driver and client ──
          await DeliveryNotificationService().notifyArrivedAtPickup(widget.offer);

          if (!mounted) return;
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => LoadingGoodsScreen(offer: widget.offer)),
          );
        },
        child: Container(
          width: double.infinity,
          height: 56,
          decoration: BoxDecoration(
            color: _blue,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [BoxShadow(color: _blue.withOpacity(0.35), blurRadius: 16, offset: const Offset(0, 6))],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle_rounded, color: _white, size: 22),
              const SizedBox(width: 10),
              Text('Arrived at Pickup', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700, color: _white)),
            ],
          ),
        ),
      ),
    );
  }
}
