import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../utils/feedback_helper.dart';
import 'verification_step2_vehicle.dart';

class VerificationStep1ScanBack extends StatefulWidget {
  final XFile? frontImage;
  
  const VerificationStep1ScanBack({super.key, this.frontImage});

  @override
  State<VerificationStep1ScanBack> createState() => _VerificationStep1ScanBackState();
}

class _VerificationStep1ScanBackState extends State<VerificationStep1ScanBack> {
  final ImagePicker _picker = ImagePicker();
  XFile? _capturedImage;
  bool _isProcessing = false;
  bool _isUploading = false;
  double _uploadProgress = 0.0;

  Future<void> _captureImage() async {
    try {
      // Haptic feedback
      await FeedbackHelper.lightImpact();
      
      setState(() => _isProcessing = true);
      
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
        maxWidth: 1024,
        preferredCameraDevice: CameraDevice.rear,
      );

      if (image != null) {
        setState(() {
          _capturedImage = image;
          _isProcessing = false;
          _isUploading = true;
          _uploadProgress = 0.0;
        });
        
        // Simulate upload with progress
        for (int i = 0; i <= 100; i += 10) {
          await Future.delayed(const Duration(milliseconds: 150));
          if (mounted) {
            setState(() => _uploadProgress = i / 100);
          }
        }
        
        setState(() => _isUploading = false);
        
        // Success feedback
        await FeedbackHelper.success();
        
        // Show success message
        if (mounted) {
          await _showSuccessMessage();
        }
        
        // Navigate to vehicle step or return result
        await Future.delayed(const Duration(milliseconds: 1500));
        
        if (mounted) {
           // If we are in a flow that expects a return value (Hub mode), pop with result
          if (Navigator.canPop(context)) {
             Navigator.pop(context, _capturedImage);
          } else {
            Navigator.pushReplacement(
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
          }
        }
      } else {
        setState(() => _isProcessing = false);
      }
    } catch (e) {
      setState(() {
        _isProcessing = false;
        _isUploading = false;
      });
      await FeedbackHelper.error();
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to capture image: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _showSuccessMessage() async {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle_rounded, color: Colors.white),
            const SizedBox(width: 12),
            Text(
              'Successfully uploaded and scanned!',
              style: GoogleFonts.inter(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF34C759),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Fullscreen camera preview simulation with dark overlay
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black,
                  const Color(0xFF0C0C0E),
                  Colors.black,
                ],
              ),
            ),
          ),

          // 50% black overlay
          Container(
            width: double.infinity,
            height: double.infinity,
            color: Colors.black.withOpacity(0.5),
          ),

          // Document scanning frame (centered rectangle)
          Center(
            child: Container(
              width: screenWidth * 0.85,
              height: screenWidth * 0.55, // ID card aspect ratio
              decoration: BoxDecoration(
                border: Border.all(
                  color: _capturedImage != null 
                      ? const Color(0xFF34C759) 
                      : AppTheme.primaryBlue,
                  width: 3,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: (_capturedImage != null 
                        ? const Color(0xFF34C759) 
                        : AppTheme.primaryBlue).withOpacity(0.5),
                    blurRadius: 30,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(13),
                child: Stack(
                  children: [
                    // Show captured image if available
                    if (_capturedImage != null)
                      Image.file(
                        File(_capturedImage!.path),
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                      ),
                    
                    // Corner brackets
                    ...List.generate(4, (index) {
                      final color = _capturedImage != null 
                          ? const Color(0xFF34C759) 
                          : AppTheme.primaryBlue;
                      return Positioned(
                        top: index < 2 ? 0 : null,
                        bottom: index >= 2 ? 0 : null,
                        left: index % 2 == 0 ? 0 : null,
                        right: index % 2 == 1 ? 0 : null,
                        child: Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            border: Border(
                              top: index < 2
                                  ? BorderSide(color: color, width: 5)
                                  : BorderSide.none,
                              bottom: index >= 2
                                  ? BorderSide(color: color, width: 5)
                                  : BorderSide.none,
                              left: index % 2 == 0
                                  ? BorderSide(color: color, width: 5)
                                  : BorderSide.none,
                              right: index % 2 == 1
                                  ? BorderSide(color: color, width: 5)
                                  : BorderSide.none,
                            ),
                          ),
                        ),
                      );
                    }),
                    
                    // Success checkmark
                    if (_capturedImage != null && !_isUploading)
                      Center(
                        child: Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: const Color(0xFF34C759),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF34C759).withOpacity(0.6),
                                blurRadius: 30,
                                spreadRadius: 10,
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.check_rounded,
                            color: Colors.white,
                            size: 50,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),

          // Top UI
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Close button
                  IconButton(
                    onPressed: () async {
                      await FeedbackHelper.lightImpact();
                      Navigator.pop(context);
                    },
                    icon: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.5),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.close, color: Colors.white, size: 24),
                    ),
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Title
                  Text(
                    _isUploading 
                        ? "Uploading & Scanning..." 
                        : _capturedImage != null 
                            ? "Document Captured!" 
                            : "Scan Back Side",
                    style: GoogleFonts.inter(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      shadows: [
                        Shadow(
                          color: Colors.black.withOpacity(0.8),
                          blurRadius: 20,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Hints below the frame
          Positioned(
            top: screenHeight * 0.5 + (screenWidth * 0.55) / 2 + 30,
            left: 0,
            right: 0,
            child: Column(
              children: [
                if (_capturedImage == null && !_isProcessing)
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 40),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppTheme.primaryBlue.withOpacity(0.3),
                      ),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.lightbulb_outline_rounded,
                              color: AppTheme.primaryBlue,
                              size: 20,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                "Position the back of your ID card",
                                style: GoogleFonts.inter(
                                  fontSize: 14,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "• Ensure good lighting\n• Keep the card flat\n• Avoid glare and shadows",
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: Colors.white.withOpacity(0.7),
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),

          // Upload progress indicator
          if (_isUploading)
            Positioned(
              top: screenHeight * 0.5 + (screenWidth * 0.55) / 2 + 30,
              left: 40,
              right: 40,
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppTheme.primaryBlue.withOpacity(0.5),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryBlue),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Uploading and scanning document...",
                                style: GoogleFonts.inter(
                                  fontSize: 14,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 8),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(4),
                                child: LinearProgressIndicator(
                                  value: _uploadProgress,
                                  backgroundColor: Colors.white.withOpacity(0.1),
                                  valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primaryBlue),
                                  minHeight: 6,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      "${(_uploadProgress * 100).toInt()}%",
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: Colors.white.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              ),
            ),

          // Bottom capture button
          if (!_isProcessing && !_isUploading && _capturedImage == null)
            Positioned(
              bottom: 60,
              left: 0,
              right: 0,
              child: Column(
                children: [
                  GestureDetector(
                    onTap: _captureImage,
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white,
                          width: 4,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.primaryBlue.withOpacity(0.5),
                            blurRadius: 20,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Container(
                          width: 64,
                          height: 64,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.camera_alt_rounded,
                            color: Colors.black,
                            size: 32,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "Tap to capture",
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      shadows: [
                        Shadow(
                          color: Colors.black.withOpacity(0.8),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          
          // Loading indicator
          if (_isProcessing)
            Container(
              color: Colors.black.withOpacity(0.7),
              child: const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryBlue),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
