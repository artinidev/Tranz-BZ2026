import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_background.dart';

class TermsConditionsScreen extends StatelessWidget {
  const TermsConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A15),
      body: EnhancedGradientBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.arrow_back, color: Colors.white, size: 18),
                        const SizedBox(width: 8),
                        Text(
                          "Back",
                          style: AppTheme.bodyLarge.copyWith(fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 32),

                Text(
                  "Terms and\nconditions",
                  style: AppTheme.titleLarge.copyWith(
                    fontSize: 32,
                    height: 1.2,
                  ),
                ),

                const SizedBox(height: 24),

                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildSection("1. Introduction", 
                          "Welcome to Trans BZ. By using our app, you agree to these terms and conditions. Please read them carefully."),
                        
                        _buildSection("2. User Accounts", 
                          "You are responsible for maintaining the confidentiality of your account and password. You agree to accept responsibility for all activities that occur under your account."),
                        
                        _buildSection("3. Services", 
                          "Trans BZ provides a platform connecting truck drivers with cargo owners. We are not a transportation carrier and do not own the vehicles."),
                        
                        _buildSection("4. User Conduct", 
                          "You agree not to use the service for any unlawful purpose or in any way that interrupts, damages, or impairs the service."),
                        
                        _buildSection("5. Payments", 
                          "Payments are processed securely through our platform. Drivers receive payment upon successful delivery confirmation."),
                        
                        _buildSection("6. Liability", 
                          "Trans BZ is not liable for any indirect, incidental, special, consequential or punitive damages."),
                        
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSection(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTheme.titleMedium.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: AppTheme.bodyLarge.copyWith(
              color: AppTheme.textGrey,
              fontSize: 14,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
