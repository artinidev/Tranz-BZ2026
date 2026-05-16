import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/notification_service.dart';
import 'active_delivery_screen.dart';

class LoadingGoodsScreen extends StatefulWidget {
  final Map<String, dynamic> offer;

  const LoadingGoodsScreen({super.key, required this.offer});

  @override
  State<LoadingGoodsScreen> createState() => _LoadingGoodsScreenState();
}

class _LoadingGoodsScreenState extends State<LoadingGoodsScreen> {
  bool _cargoConfirmed = false;
  bool _driverIdConfirmed = false;
  bool _isLoading = false;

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
                  // Back button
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
                  
                  // Title
                  Text(
                    "Loading Goods",
                    style: GoogleFonts.inter(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: _textPrimary,
                    ),
                  ),
                  
                  // Placeholder for symmetry
                  const SizedBox(width: 40),
                ],
              ),
            ),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),

                    // Cargo Confirmation Card
                    _buildConfirmationCard(
                      title: "Cargo Loaded",
                      subtitle: "Confirm cargo is loaded",
                      isConfirmed: _cargoConfirmed,
                      onToggle: () {
                        setState(() {
                          _cargoConfirmed = !_cargoConfirmed;
                        });
                      },
                    ),

                    const SizedBox(height: 12),

                    // Driver ID Confirmation Card
                    _buildConfirmationCard(
                      title: "Driver ID Copy",
                      subtitle: "Have copy of driver ID",
                      isConfirmed: _driverIdConfirmed,
                      onToggle: () {
                        setState(() {
                          _driverIdConfirmed = !_driverIdConfirmed;
                        });
                      },
                    ),

                    const SizedBox(height: 12),

                    // Large Status Card
                    _buildStatusCard(),

                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),

            // Bottom Action Buttons
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              child: Row(
                children: [
                  // Cancel Button
                  Expanded(
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        height: 56,
                        decoration: BoxDecoration(
                          color: _surfaceButton,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: _surfaceBorder,
                            width: 1,
                          ),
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
                  
                  // Continue Button
                  Expanded(
                    flex: 2,
                    child: AnimatedScale(
                      scale: (_cargoConfirmed && _driverIdConfirmed && !_isLoading) ? 1.0 : 0.95,
                      duration: const Duration(milliseconds: 150),
                      child: GestureDetector(
                        onTap: (_cargoConfirmed && _driverIdConfirmed && !_isLoading)
                            ? () async {
                                setState(() {
                                  _isLoading = true;
                                });

                                // ── Notify both driver and client: trip started ──
                                await DeliveryNotificationService()
                                    .notifyTripStarted(widget.offer);

                                // Short delay for UX feedback
                                await Future.delayed(const Duration(milliseconds: 800));

                                if (mounted) {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => ActiveDeliveryScreen(
                                        offer: widget.offer,
                                      ),
                                    ),
                                  );
                                }
                              }
                            : null,
                        child: Container(
                          height: 56,
                          decoration: BoxDecoration(
                            color: (_cargoConfirmed && _driverIdConfirmed)
                                ? const Color(0xFF0066FF)
                                : _surfaceButton,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: (_cargoConfirmed && _driverIdConfirmed)
                                  ? const Color(0xFF0066FF)
                                  : _surfaceBorder,
                              width: 1,
                            ),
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
                                    "Continue",
                                    style: GoogleFonts.inter(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                      color: (_cargoConfirmed && _driverIdConfirmed)
                                          ? _textPrimary
                                          : _textTertiary,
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
          ],
        ),
      ),
    );
  }

  Widget _buildConfirmationCard({
    required String title,
    required String subtitle,
    required bool isConfirmed,
    required VoidCallback onToggle,
  }) {
    return GestureDetector(
      onTap: onToggle,
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: _backgroundCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _surfaceBorder,
            width: 1,
          ),
        ),
        child: Row(
          children: [
            // Checkbox
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: isConfirmed ? _textPrimary : _backgroundCardAlt,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isConfirmed ? _textPrimary : _surfaceBorder,
                  width: 2,
                ),
              ),
              child: isConfirmed
                  ? Icon(
                      Icons.check_rounded,
                      color: _backgroundPrimary,
                      size: 28,
                    )
                  : null,
            ),
            
            const SizedBox(width: 16),
            
            // Text
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: _textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: _textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            
            // More icon
            Icon(
              Icons.more_horiz_rounded,
              color: _textTertiary,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusCard() {
    final int confirmedCount = (_cargoConfirmed ? 1 : 0) + (_driverIdConfirmed ? 1 : 0);
    
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: _backgroundCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: _surfaceBorder,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Large number
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                "$confirmedCount",
                style: GoogleFonts.inter(
                  fontSize: 64,
                  fontWeight: FontWeight.w700,
                  color: _textPrimary,
                  height: 1,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 8, left: 4),
                child: Text(
                  "/2",
                  style: GoogleFonts.inter(
                    fontSize: 28,
                    fontWeight: FontWeight.w400,
                    color: _textSecondary,
                  ),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 12),
          
          // Description
          Text(
            "Confirmations completed",
            style: GoogleFonts.inter(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: _textPrimary,
            ),
          ),
          
          const SizedBox(height: 4),
          
          Text(
            "Complete all to continue",
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: _textSecondary,
            ),
          ),
          
          // More icon in corner
          Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: const EdgeInsets.only(top: 0),
              child: Icon(
                Icons.more_horiz_rounded,
                color: _textTertiary,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
