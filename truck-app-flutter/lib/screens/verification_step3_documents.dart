import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_background.dart';
import '../widgets/animated_button.dart';
import '../utils/feedback_helper.dart';
import 'verification_step4_selfie.dart';

class VerificationStep3Documents extends StatefulWidget {
  const VerificationStep3Documents({super.key});

  @override
  State<VerificationStep3Documents> createState() => _VerificationStep3DocumentsState();
}

class _VerificationStep3DocumentsState extends State<VerificationStep3Documents>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  
  PlatformFile? _selectedFile;
  bool _isUploading = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.2, 0.8, curve: Curves.easeOutCubic),
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _pickFile() async {
    try {
      await FeedbackHelper.lightImpact();
      
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
        allowMultiple: false,
      );

      if (result != null && result.files.isNotEmpty) {
        final file = result.files.first;
        
        // Check file size (max 5MB)
        if (file.size > 5 * 1024 * 1024) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('File size must be less than 5MB'),
                backgroundColor: Colors.red,
              ),
            );
          }
          await FeedbackHelper.error();
          return;
        }

        setState(() {
          _selectedFile = file;
          _isUploading = true;
        });

        // Simulate upload
        await Future.delayed(const Duration(seconds: 2));
        
        setState(() => _isUploading = false);
        await FeedbackHelper.success();
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  const Icon(Icons.check_circle, color: Colors.white),
                  const SizedBox(width: 12),
                  Text('${file.name} uploaded successfully'),
                ],
              ),
              backgroundColor: const Color(0xFF34C759),
            ),
          );
        }
      }
    } catch (e) {
      setState(() => _isUploading = false);
      await FeedbackHelper.error();
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to pick file: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkBackgroundStart,
      body: EnhancedGradientBackground(
        showParticles: true,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppTheme.spacingXL),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Back Button
                Align(
                  alignment: Alignment.centerLeft,
                  child: AnimatedIconButton(
                    icon: Icons.arrow_back_rounded,
                    onPressed: () async {
                      await FeedbackHelper.lightImpact();
                      Navigator.pop(context);
                    },
                    size: 40,
                  ),
                ),

                const SizedBox(height: AppTheme.spacingXL),

                // Progress Indicator
                SlideTransition(
                  position: _slideAnimation,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 4,
                            decoration: BoxDecoration(
                              color: AppTheme.primaryBlue,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                        const SizedBox(width: AppTheme.spacingS),
                        Expanded(
                          child: Container(
                            height: 4,
                            decoration: BoxDecoration(
                              color: AppTheme.primaryBlue,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                        const SizedBox(width: AppTheme.spacingS),
                        Expanded(
                          child: Container(
                            height: 4,
                            decoration: BoxDecoration(
                              gradient: AppTheme.primaryGradient,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: AppTheme.spacingXL),

                // Title
                SlideTransition(
                  position: _slideAnimation,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Documents",
                          style: AppTheme.displayMedium.copyWith(
                            fontSize: 28,
                          ),
                        ),
                        const SizedBox(height: AppTheme.spacingS),
                        Text(
                          "Upload your commercial register",
                          style: AppTheme.bodyLarge.copyWith(
                            color: AppTheme.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: AppTheme.spacingXXL),

                // Upload Box
                Expanded(
                  child: SlideTransition(
                    position: _slideAnimation,
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Upload Document",
                            style: AppTheme.bodyMedium.copyWith(
                              color: AppTheme.textGrey,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: AppTheme.spacingM),
                          Container(
                            height: 200,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: AppTheme.surfaceColor,
                              borderRadius: BorderRadius.circular(AppTheme.radiusXL),
                              border: Border.all(
                                color: _selectedFile != null 
                                    ? const Color(0xFF34C759) 
                                    : AppTheme.primaryBlue.withOpacity(0.3),
                                width: _selectedFile != null ? 2 : 1,
                              ),
                              boxShadow: AppTheme.shadowMD,
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: _isUploading ? null : _pickFile,
                                borderRadius: BorderRadius.circular(AppTheme.radiusXL),
                                child: _isUploading
                                    ? const Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          CircularProgressIndicator(
                                            valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryBlue),
                                          ),
                                          SizedBox(height: AppTheme.spacingL),
                                          Text(
                                            "Uploading...",
                                            style: TextStyle(color: Colors.white),
                                          ),
                                        ],
                                      )
                                    : _selectedFile != null
                                        ? Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Container(
                                                padding: const EdgeInsets.all(AppTheme.spacingL),
                                                decoration: BoxDecoration(
                                                  color: const Color(0xFF34C759).withOpacity(0.1),
                                                  shape: BoxShape.circle,
                                                ),
                                                child: const Icon(
                                                  Icons.check_circle_rounded,
                                                  size: 40,
                                                  color: Color(0xFF34C759),
                                                ),
                                              ),
                                              const SizedBox(height: AppTheme.spacingL),
                                              Text(
                                                _selectedFile!.name,
                                                style: AppTheme.titleMedium,
                                                textAlign: TextAlign.center,
                                              ),
                                              const SizedBox(height: AppTheme.spacingXS),
                                              Text(
                                                "${(_selectedFile!.size / 1024).toStringAsFixed(1)} KB",
                                                style: AppTheme.bodySmall.copyWith(
                                                  color: AppTheme.textMuted,
                                                ),
                                              ),
                                              const SizedBox(height: AppTheme.spacingM),
                                              TextButton(
                                                onPressed: _pickFile,
                                                child: const Text("Change File"),
                                              ),
                                            ],
                                          )
                                        : Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Container(
                                                padding: const EdgeInsets.all(AppTheme.spacingL),
                                                decoration: BoxDecoration(
                                                  color: AppTheme.primaryBlue.withOpacity(0.1),
                                                  shape: BoxShape.circle,
                                                ),
                                                child: const Icon(
                                                  Icons.cloud_upload_rounded,
                                                  size: 40,
                                                  color: AppTheme.primaryBlue,
                                                ),
                                              ),
                                              const SizedBox(height: AppTheme.spacingL),
                                              Text(
                                                "Tap to upload",
                                                style: AppTheme.titleMedium,
                                              ),
                                              const SizedBox(height: AppTheme.spacingXS),
                                              Text(
                                                "PDF, JPG or PNG (Max 5MB)",
                                                style: AppTheme.bodySmall.copyWith(
                                                  color: AppTheme.textMuted,
                                                ),
                                              ),
                                            ],
                                          ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Continue Button
                SlideTransition(
                  position: _slideAnimation,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: AnimatedGradientButton(
                      text: "Continue",
                      onPressed: () async {
                        await FeedbackHelper.mediumImpact();
                        Navigator.push(
                          context,
                          PageRouteBuilder(
                            pageBuilder: (context, animation, secondaryAnimation) =>
                                const VerificationStep4Selfie(),
                            transitionsBuilder:
                                (context, animation, secondaryAnimation, child) {
                              return FadeTransition(
                                opacity: animation,
                                child: child,
                              );
                            },
                            transitionDuration: AppTheme.animationNormal,
                          ),
                        );
                      },
                      width: double.infinity,
                      height: AppTheme.buttonHeightL,
                      icon: Icons.arrow_forward_rounded,
                    ),
                  ),
                ),

                const SizedBox(height: AppTheme.spacingL),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
