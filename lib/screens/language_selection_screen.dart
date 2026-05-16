import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_background.dart';
import '../widgets/animated_button.dart';
import 'onboarding_screen.dart';

class LanguageSelectionScreen extends StatefulWidget {
  const LanguageSelectionScreen({super.key});

  @override
  State<LanguageSelectionScreen> createState() => _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen>
    with SingleTickerProviderStateMixin {
  String? _selectedLanguage;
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

  void _onLanguageSelected(String code) {
    setState(() {
      _selectedLanguage = code;
    });
    
    // Navigate after a short delay to show selection effect
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                const OnboardingScreen(),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(
                opacity: animation,
                child: child,
              );
            },
            transitionDuration: AppTheme.animationNormal,
          ),
        );
      }
    });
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
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(),

                // Logo & Title
                SlideTransition(
                  position: _slideAnimation,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(AppTheme.spacingL),
                          decoration: BoxDecoration(
                            gradient: AppTheme.primaryGradient,
                            borderRadius: BorderRadius.circular(AppTheme.radiusXL),
                            boxShadow: AppTheme.glowShadow(AppTheme.primaryBlue),
                          ),
                          child: const Icon(
                            Icons.language_rounded,
                            size: 48,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: AppTheme.spacingXL),
                        Text(
                          "Select Language",
                          style: AppTheme.displayMedium.copyWith(
                            fontSize: 32,
                          ),
                        ),
                        const SizedBox(height: AppTheme.spacingS),
                        Text(
                          "Choose your preferred language",
                          style: AppTheme.bodyLarge,
                        ),
                      ],
                    ),
                  ),
                ),

                const Spacer(),

                // Language Buttons
                SlideTransition(
                  position: _slideAnimation,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Column(
                      children: [
                        _buildLanguageButton("العربية", "arabic"),
                        const SizedBox(height: AppTheme.spacingM),
                        _buildLanguageButton("English", "english"),
                        const SizedBox(height: AppTheme.spacingM),
                        _buildLanguageButton("Français", "french"),
                      ],
                    ),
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

  Widget _buildLanguageButton(String language, String code) {
    final isSelected = _selectedLanguage == code;
    
    return GestureDetector(
      onTap: () => _onLanguageSelected(code),
      child: AnimatedContainer(
        duration: AppTheme.animationFast,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: AppTheme.spacingL),
        decoration: BoxDecoration(
          gradient: isSelected ? AppTheme.primaryGradient : null,
          color: isSelected ? null : AppTheme.surfaceColor,
          borderRadius: BorderRadius.circular(AppTheme.radiusL),
          border: Border.all(
            color: isSelected ? AppTheme.primaryBlue : AppTheme.glassBorder,
            width: isSelected ? 0 : 1,
          ),
          boxShadow: isSelected
              ? AppTheme.glowShadow(AppTheme.primaryBlue)
              : AppTheme.shadowSM,
        ),
        child: Text(
          language,
          style: AppTheme.buttonText.copyWith(
            color: isSelected ? Colors.white : AppTheme.textGrey,
            fontSize: 18,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
