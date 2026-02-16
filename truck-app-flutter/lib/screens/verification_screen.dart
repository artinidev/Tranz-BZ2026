import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_background.dart';
import '../widgets/glass_card.dart';
import '../widgets/neon_button.dart';
import 'home_screen.dart';

class VerificationScreen extends StatelessWidget {
  const VerificationScreen({super.key});

  void _showVerificationDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: GlassCard(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.verified_user,
                size: 64,
                color: AppTheme.primaryBlue,
              ),
              const SizedBox(height: 24),
              Text(
                "Account Verified",
                style: AppTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                "Your documents have been submitted and verified successfully.",
                style: AppTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: NeonButton(
                  text: "Go to Dashboard",
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => const MainScreen()),
                      (route) => false,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Identity Verification",
                  style: AppTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  "We need to verify your identity before you start.",
                  style: AppTheme.bodyLarge,
                ),
                const SizedBox(height: 32),

                // ID Upload Card
                GlassCard(
                  child: Column(
                    children: [
                      const Icon(Icons.credit_card, size: 48, color: Colors.white),
                      const SizedBox(height: 16),
                      Text(
                        "Upload ID Card",
                        style: AppTheme.titleMedium.copyWith(fontSize: 18),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Front and Back",
                        style: AppTheme.bodyLarge,
                      ),
                      const SizedBox(height: 16),
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppTheme.primaryBlue,
                          side: const BorderSide(color: AppTheme.primaryBlue),
                        ),
                        child: const Text("Upload"),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Selfie Upload Card
                GlassCard(
                  child: Column(
                    children: [
                      const Icon(Icons.camera_front, size: 48, color: Colors.white),
                      const SizedBox(height: 16),
                      Text(
                        "Take a Selfie",
                        style: AppTheme.titleMedium.copyWith(fontSize: 18),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Make sure your face is clearly visible",
                        style: AppTheme.bodyLarge,
                      ),
                      const SizedBox(height: 16),
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppTheme.primaryBlue,
                          side: const BorderSide(color: AppTheme.primaryBlue),
                        ),
                        child: const Text("Open Camera"),
                      ),
                    ],
                  ),
                ),

                const Spacer(),

                SizedBox(
                  width: double.infinity,
                  child: NeonButton(
                    text: "Submit Documents",
                    onPressed: () => _showVerificationDialog(context),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
