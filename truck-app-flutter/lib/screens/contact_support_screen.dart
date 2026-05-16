import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_background.dart';
import '../widgets/animated_button.dart';

class ContactSupportScreen extends StatelessWidget {
  const ContactSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkBackgroundStart,
      body: EnhancedGradientBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppTheme.spacingL),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Back Button
                AnimatedIconButton(
                  icon: Icons.arrow_back_rounded,
                  onPressed: () => Navigator.pop(context),
                  size: 40,
                ),

                const SizedBox(height: AppTheme.spacingXL),

                Text(
                  "Contact Support\nTeam",
                  style: AppTheme.displayMedium.copyWith(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: AppTheme.spacingM),

                Text(
                  "Please choose from the options below, our support agents will be happy to assist you.",
                  style: AppTheme.bodyLarge.copyWith(
                    color: AppTheme.textMuted,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 48),

                // Support Number Button
                AnimatedGradientButton(
                  text: "Call Support / 07 77 88 99 02",
                  onPressed: () {},
                  width: double.infinity,
                  height: AppTheme.buttonHeightL,
                  icon: Icons.phone_rounded,
                ),

                const SizedBox(height: AppTheme.spacingM),

                // WhatsApp Button
                AnimatedGradientButton(
                  text: "Contact us on WhatsApp",
                  onPressed: () {},
                  width: double.infinity,
                  height: AppTheme.buttonHeightL,
                  icon: Icons.chat_bubble_rounded,
                ),

                const Spacer(),

                // Bottom Logo/Graphic
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(AppTheme.spacingXL),
                    decoration: BoxDecoration(
                      color: AppTheme.surfaceColor,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppTheme.glassBorder),
                      boxShadow: AppTheme.glowShadow(AppTheme.primaryBlue.withOpacity(0.2)),
                    ),
                    child: Icon(
                      Icons.headset_mic_rounded,
                      size: 64,
                      color: AppTheme.primaryBlue.withOpacity(0.8),
                    ),
                  ),
                ),
                const SizedBox(height: AppTheme.spacingL),
                Text(
                  "Please note that we operate from\nSaturday - Thursday\nBetween 9AM - 9PM",
                  textAlign: TextAlign.center,
                  style: AppTheme.bodySmall.copyWith(
                    color: AppTheme.textMuted,
                    height: 1.5,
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
