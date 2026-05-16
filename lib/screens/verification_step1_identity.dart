import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_background.dart';
import '../widgets/animated_button.dart';
import '../utils/feedback_helper.dart';
import 'verification_step1_scan_front.dart';
import 'verification_step1_scan_back.dart';
import 'verification_step2_vehicle.dart';

class VerificationStep1Identity extends StatefulWidget {
  const VerificationStep1Identity({super.key});

  @override
  State<VerificationStep1Identity> createState() => _VerificationStep1IdentityState();
}

class _VerificationStep1IdentityState extends State<VerificationStep1Identity> {
  XFile? _frontImage;
  XFile? _backImage;
  bool _isScanningFront = false;
  bool _isScanningBack = false;

  Future<void> _scanFront() async {
    await FeedbackHelper.lightImpact();
    final result = await Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const VerificationStep1ScanFront(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: AppTheme.animationNormal,
      ),
    );

    if (result != null && result is XFile) {
      setState(() {
        _isScanningFront = true;
      });

      // Simulate scanning/processing delay
      await Future.delayed(const Duration(seconds: 3));

      if (mounted) {
        setState(() {
          _frontImage = result;
          _isScanningFront = false;
        });
      }
    }
  }

  Future<void> _scanBack() async {
    await FeedbackHelper.lightImpact();
    
    final result = await Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            VerificationStep1ScanBack(frontImage: _frontImage),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: AppTheme.animationNormal,
      ),
    );

    if (result != null && result is XFile) {
      setState(() {
        _isScanningBack = true;
      });

      // Simulate scanning/processing delay
      await Future.delayed(const Duration(seconds: 3));

      if (mounted) {
        setState(() {
          _backImage = result;
          _isScanningBack = false;
        });
      }
    }
  }

  void _continue() {
    if (_frontImage != null && _backImage != null) {
      FeedbackHelper.success();
      Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              const VerificationStep2Vehicle(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
          transitionDuration: AppTheme.animationNormal,
        ),
      );
    } else {
      FeedbackHelper.error();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Please scan both sides of your ID",
            style: GoogleFonts.inter(color: Colors.white),
          ),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: EnhancedGradientBackground(
        showParticles: true,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                // Header with Close Button
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close, color: Colors.white),
                    ),
                  ],
                ),
                
                const Spacer(),

                // Main Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1C1C1E).withOpacity(0.9),
                    borderRadius: BorderRadius.circular(32),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.1),
                      width: 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.5),
                        blurRadius: 40,
                        offset: const Offset(0, 20),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Progress Bar
                      Container(
                        width: 120,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.grey[800],
                          borderRadius: BorderRadius.circular(2),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              flex: _frontImage != null && _backImage != null ? 2 : (_frontImage != null || _backImage != null ? 1 : 0),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: const Color(0xFF34C759),
                                  borderRadius: BorderRadius.circular(2),
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(0xFF34C759).withOpacity(0.5),
                                      blurRadius: 8,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Expanded(
                              flex: _frontImage != null && _backImage != null ? 0 : (_frontImage != null || _backImage != null ? 1 : 2),
                              child: const SizedBox(),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "Scanning document",
                        style: GoogleFonts.inter(
                          color: Colors.grey[400],
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      
                      const SizedBox(height: 32),
                      
                      // Top Animation (Always visible as per previous request)
                      const ScanningAnimation(height: 180, width: 180),
                      
                      const SizedBox(height: 32),
                      
                      Text(
                        "Identity Verification",
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Please scan both sides of your ID",
                        style: GoogleFonts.inter(
                          color: Colors.grey[500],
                          fontSize: 14,
                        ),
                      ),
                      
                      const SizedBox(height: 32),
                      
                      // List Items
                      if (_isScanningFront)
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 16.0),
                          child: ScanningAnimation(height: 100, width: 140),
                        )
                      else
                        _buildScanItem(
                          title: "Front Photo",
                          subtitle: "Identity Card Front",
                          icon: Icons.credit_card_rounded,
                          isScanned: _frontImage != null,
                          onTap: _scanFront,
                        ),
                      
                      const SizedBox(height: 16),
                      
                      if (_isScanningBack)
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 16.0),
                          child: ScanningAnimation(height: 100, width: 140),
                        )
                      else
                        _buildScanItem(
                          title: "Back Photo",
                          subtitle: "Identity Card Back",
                          icon: Icons.credit_card_outlined,
                          isScanned: _backImage != null,
                          onTap: _scanBack,
                        ),
                      
                      const SizedBox(height: 32),
                      
                      // Bottom Buttons
                      Row(
                        children: [
                          Expanded(
                            child: TextButton.icon(
                              onPressed: () => Navigator.pop(context),
                              icon: const Icon(Icons.arrow_back, size: 18),
                              label: const Text("Back"),
                              style: TextButton.styleFrom(
                                foregroundColor: Colors.grey[400],
                                padding: const EdgeInsets.symmetric(vertical: 16),
                              ),
                            ),
                          ),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: _continue,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: (_frontImage != null && _backImage != null)
                                    ? AppTheme.primaryBlue
                                    : Colors.grey[800],
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: 0,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Continue",
                                    style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  const Icon(Icons.arrow_forward, size: 18),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildScanItem({
    required String title,
    required String subtitle,
    required IconData icon,
    required bool isScanned,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.3),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isScanned 
                ? const Color(0xFF34C759).withOpacity(0.3) 
                : Colors.white.withOpacity(0.05),
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: isScanned 
                    ? const Color(0xFF34C759).withOpacity(0.2) 
                    : const Color(0xFF2C2C2E),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: isScanned ? const Color(0xFF34C759) : const Color(0xFF34C759),
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(
                      color: Colors.grey[500],
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            if (isScanned)
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.refresh_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              )
            else
              const Icon(
                Icons.chevron_right_rounded,
                color: Colors.grey,
                size: 24,
              ),
          ],
        ),
      ),
    );
  }
}

class ScanningAnimation extends StatefulWidget {
  final double height;
  final double width;

  const ScanningAnimation({
    super.key,
    this.height = 180,
    this.width = 180,
  });

  @override
  State<ScanningAnimation> createState() => _ScanningAnimationState();
}

class _ScanningAnimationState extends State<ScanningAnimation> with SingleTickerProviderStateMixin {
  late AnimationController _scanController;

  @override
  void initState() {
    super.initState();
    _scanController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    
    _scanController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _scanController.reverse();
      } else if (status == AnimationStatus.dismissed) {
        _scanController.forward();
      }
    });
    
    _scanController.forward();
  }

  @override
  void dispose() {
    _scanController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Document illustration
          Container(
            width: widget.width,
            height: widget.height * 0.7,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 20,
                  spreadRadius: 2,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Simple text lines
                  Container(
                    height: 6,
                    width: widget.width * 0.6,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    height: 6,
                    width: widget.width * 0.4,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    height: 6,
                    width: widget.width * 0.7,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    height: 6,
                    width: widget.width * 0.5,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Animated horizontal scanning line
          AnimatedBuilder(
            animation: _scanController,
            builder: (context, child) {
              return Positioned(
                top: (widget.height - (widget.height * 0.7)) / 2 + (_scanController.value * (widget.height * 0.7)),
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    height: 40,
                    width: widget.width,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          AppTheme.primaryBlue.withOpacity(0.0),
                          AppTheme.primaryBlue.withOpacity(0.6),
                          AppTheme.primaryBlue.withOpacity(0.8),
                          AppTheme.primaryBlue.withOpacity(0.6),
                          AppTheme.primaryBlue.withOpacity(0.0),
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.primaryBlue.withOpacity(0.5),
                          blurRadius: 20,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
