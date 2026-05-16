import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../theme/app_theme.dart';
import 'client_searching_drivers_screen.dart';
import '../services/auth_service.dart';
import '../services/database_service.dart';

class ClientOrderOverviewScreen extends StatefulWidget {
  final String pickupLocation;
  final String deliveryLocation;
  final String truckType;
  final String capacity;
  final String? service;
  final String cargoDescription;
  final String invoiceStatus;
  final DateTime scheduledDate;
  final TimeOfDay scheduledTime;

  const ClientOrderOverviewScreen({
    super.key,
    required this.pickupLocation,
    required this.deliveryLocation,
    required this.truckType,
    required this.capacity,
    this.service,
    required this.cargoDescription,
    required this.invoiceStatus,
    required this.scheduledDate,
    required this.scheduledTime,
  });

  @override
  State<ClientOrderOverviewScreen> createState() =>
      _ClientOrderOverviewScreenState();
}

class _ClientOrderOverviewScreenState extends State<ClientOrderOverviewScreen> {
  final AuthService _authService = AuthService();
  final DatabaseService _dbService = DatabaseService();
  bool _isLoading = false;

  // Design tokens
  static const Color _backgroundPrimary = Color(0xFF0C0C0E);
  static const Color _backgroundCard = Color(0xFF1A1A1E);
  static const Color _surfaceBorder = Color(0x0FFFFFFF);
  static const Color _surfaceButton = Color(0xFF1F1F24);
  static const Color _textPrimary = Color(0xFFFFFFFF);
  static const Color _textSecondary = Color(0x99FFFFFF);
  static const Color _textTertiary = Color(0x66FFFFFF);
  static const Color _accentIcon = Color(0xD9FFFFFF);
  static const Color _accentBlue = Color(0xFF0066FF);

  Future<void> _submitOrder() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final currentUserId = _authService.currentUser?.uid ?? 'mock_user_123';

      // Combine date and time
      final scheduledDateTime = DateTime(
        widget.scheduledDate.year,
        widget.scheduledDate.month,
        widget.scheduledDate.day,
        widget.scheduledTime.hour,
        widget.scheduledTime.minute,
      );

      // Create offer in Firestore
      final offerId = await _dbService.createOffer({
        'clientId': currentUserId,
        'pickupLocation': widget.pickupLocation,
        'dropoffLocation': widget.deliveryLocation,
        'truckType': widget.truckType,
        'price': 0.0,
        'pickupCoordinates': {},
        'dropoffCoordinates': {},
        'description': widget.cargoDescription,
        'scheduledTime': scheduledDateTime,
      });

      if (mounted) {
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                ClientSearchingDriversScreen(
              cargoTitle: widget.cargoDescription.split('\n').first,
              pickupLocation: widget.pickupLocation,
              deliveryLocation: widget.deliveryLocation,
              truckType: widget.truckType,
              capacity: widget.capacity,
              offerId: offerId,
            ),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(opacity: animation, child: child);
            },
            transitionDuration: AppTheme.animationNormal,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error submitting order: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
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
                    "Review Order",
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

                    // Route Card
                    Container(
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
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Route",
                                style: GoogleFonts.inter(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: _textPrimary,
                                ),
                              ),
                              Icon(
                                Icons.more_horiz_rounded,
                                color: _textTertiary,
                                size: 20,
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          _buildLocationRow(
                            icon: Icons.my_location_rounded,
                            label: "Pickup",
                            location: widget.pickupLocation,
                            isFirst: true,
                          ),
                          const SizedBox(height: 12),
                          _buildLocationRow(
                            icon: Icons.location_on_rounded,
                            label: "Delivery",
                            location: widget.deliveryLocation,
                            isLast: true,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Schedule Card
                    Container(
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
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Schedule",
                                style: GoogleFonts.inter(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: _textPrimary,
                                ),
                              ),
                              Icon(
                                Icons.more_horiz_rounded,
                                color: _textTertiary,
                                size: 20,
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: _accentBlue.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Icon(
                                  Icons.calendar_today_rounded,
                                  color: _accentBlue,
                                  size: 18,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      DateFormat('EEEE, MMMM d').format(widget.scheduledDate),
                                      style: GoogleFonts.inter(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        color: _textPrimary,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      widget.scheduledTime.format(context),
                                      style: GoogleFonts.inter(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w400,
                                        color: _textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Vehicle Details Card
                    Container(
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
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Vehicle Details",
                                style: GoogleFonts.inter(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: _textPrimary,
                                ),
                              ),
                              Icon(
                                Icons.more_horiz_rounded,
                                color: _textTertiary,
                                size: 20,
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: _buildVehicleInfo(
                                  icon: Icons.local_shipping_rounded,
                                  label: "Truck Type",
                                  value: widget.truckType,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _buildVehicleInfo(
                                  icon: Icons.scale_rounded,
                                  label: "Capacity",
                                  value: widget.capacity,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Cargo Details Card
                    Container(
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
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Cargo Details",
                                style: GoogleFonts.inter(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: _textPrimary,
                                ),
                              ),
                              Icon(
                                Icons.more_horiz_rounded,
                                color: _textTertiary,
                                size: 20,
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            widget.cargoDescription,
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: _textSecondary,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),

            // Bottom Action Button
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              child: AnimatedScale(
                scale: _isLoading ? 0.95 : 1.0,
                duration: const Duration(milliseconds: 150),
                child: GestureDetector(
                  onTap: _isLoading ? null : _submitOrder,
                  child: Container(
                    width: double.infinity,
                    height: 56,
                    decoration: BoxDecoration(
                      color: _accentBlue,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: _isLoading
                          ? const SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                                valueColor: AlwaysStoppedAnimation<Color>(_textPrimary),
                              ),
                            )
                          : Text(
                              "Confirm Order",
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
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLocationRow({
    required IconData icon,
    required String label,
    required String location,
    bool isFirst = false,
    bool isLast = false,
  }) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: _accentBlue.withOpacity(0.15),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            color: _accentBlue,
            size: 18,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: _textSecondary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                location,
                style: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: _textPrimary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildVehicleInfo({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _surfaceButton,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _surfaceBorder, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: _textSecondary, size: 16),
          const SizedBox(height: 8),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w400,
              color: _textSecondary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: _textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
