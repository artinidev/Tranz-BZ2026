import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_background.dart';
import '../widgets/animated_button.dart';
import 'verification_step1_identity.dart';

class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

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
                    onPressed: () => Navigator.pop(context),
                    size: 40,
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
                          "Driver Verification",
                          style: AppTheme.displayMedium.copyWith(
                            fontSize: 32,
                          ),
                        ),
                        const SizedBox(height: AppTheme.spacingS),
                        Text(
                          "Complete these steps to start driving",
                          style: AppTheme.bodyLarge,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: AppTheme.spacingXXL),

                // Steps Timeline
                Expanded(
                  child: SlideTransition(
                    position: _slideAnimation,
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: Column(
                        children: [
                          _buildStepCard(
                            number: "1",
                            title: "Identity Verification",
                            subtitle: "Verify your identity with ID card and selfie",
                            icon: Icons.person_outline_rounded,
                            isActive: true,
                          ),
                          _buildConnector(isActive: false),
                          _buildStepCard(
                            number: "2",
                            title: "Vehicle Details",
                            subtitle: "Add your truck information and photos",
                            icon: Icons.local_shipping_outlined,
                            isActive: false,
                          ),
                          _buildConnector(isActive: false),
                          _buildStepCard(
                            number: "3",
                            title: "Documents",
                            subtitle: "Upload license and insurance papers",
                            icon: Icons.description_outlined,
                            isActive: false,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Start Button
                SlideTransition(
                  position: _slideAnimation,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: AnimatedGradientButton(
                      text: "Start Verification",
                      onPressed: () {
                        Navigator.push(
                          context,
                          PageRouteBuilder(
                            pageBuilder: (context, animation, secondaryAnimation) =>
                                const VerificationStep1Identity(),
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

  Widget _buildStepCard({
    required String number,
    required String title,
    required String subtitle,
    required IconData icon,
    required bool isActive,
  }) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacingL),
      decoration: BoxDecoration(
        color: isActive ? AppTheme.surfaceColor : Colors.transparent,
        borderRadius: BorderRadius.circular(AppTheme.radiusL),
        border: Border.all(
          color: isActive ? AppTheme.primaryBlue : AppTheme.glassBorder,
          width: isActive ? 1.5 : 1,
        ),
        boxShadow: isActive ? AppTheme.shadowMD : null,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppTheme.spacingM),
            decoration: BoxDecoration(
              gradient: isActive ? AppTheme.primaryGradient : null,
              color: isActive ? null : AppTheme.surfaceColor,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: isActive ? Colors.white : AppTheme.textGrey,
              size: 24,
            ),
          ),
          const SizedBox(width: AppTheme.spacingL),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTheme.titleMedium.copyWith(
                    color: isActive ? AppTheme.textWhite : AppTheme.textGrey,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: AppTheme.bodySmall.copyWith(
                    color: AppTheme.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConnector({required bool isActive}) {
    return Container(
      width: 2,
      height: 24,
      margin: const EdgeInsets.only(left: 32), // Align with icon center
      color: isActive ? AppTheme.primaryBlue : AppTheme.glassBorder,
    );
  }
}
