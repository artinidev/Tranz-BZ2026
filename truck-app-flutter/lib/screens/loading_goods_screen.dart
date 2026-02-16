import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_background.dart';
import '../widgets/neon_button.dart';
import 'active_delivery_screen.dart';

class LoadingGoodsScreen extends StatefulWidget {
  final Map<String, String> offer;

  const LoadingGoodsScreen({super.key, required this.offer});

  @override
  State<LoadingGoodsScreen> createState() => _LoadingGoodsScreenState();
}

class _LoadingGoodsScreenState extends State<LoadingGoodsScreen> {
  bool _showConfirmation = false;

  @override
  void initState() {
    super.initState();
    // Auto-show confirmation after 2 seconds
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _showConfirmation = true;
        });
      }
    });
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
                // Header
                Text(
                  "Loading Goods",
                  style: AppTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  "Load your goods and take picture for\nconfirmation & validation",
                  style: AppTheme.bodyLarge.copyWith(color: AppTheme.textGrey),
                ),

                const Spacer(),

                // Confirmation Dialog
                if (_showConfirmation)
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryBlue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: AppTheme.primaryBlue),
                    ),
                    child: Column(
                      children: [
                        Text(
                          "Do you confirm the cargo ?",
                          style: AppTheme.titleMedium.copyWith(fontSize: 18),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          "Please Make sure to confirm that the cargo it matches the order details",
                          style: AppTheme.bodyLarge.copyWith(fontSize: 14),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 24),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () => Navigator.pop(context),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.white,
                                  side: const BorderSide(color: AppTheme.textGrey),
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                                child: Text(
                                  "No",
                                  style: AppTheme.buttonText,
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => ActiveDeliveryScreen(offer: widget.offer),
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: AppTheme.primaryBlue,
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                                child: Text(
                                  "Yes",
                                  style: AppTheme.buttonText.copyWith(color: AppTheme.primaryBlue),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                const SizedBox(height: 32),

                // Instructions
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppTheme.glassBorder),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Please note:",
                        style: AppTheme.bodyLarge.copyWith(
                          color: AppTheme.primaryBlue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildBulletPoint("Confirming the cargo, you are confirming that:"),
                      _buildBulletPoint("The cargo matches the order details."),
                      _buildBulletPoint("There are no visible damages or issues."),
                      _buildBulletPoint("You have taken photos or scans of any future dispute or claim."),
                    ],
                  ),
                ),

                const Spacer(),

                // Cancel Button
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.textGrey,
                      side: const BorderSide(color: AppTheme.textGrey),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Text(
                      "Cancel",
                      style: AppTheme.buttonText.copyWith(color: AppTheme.textGrey),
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

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "• ",
            style: AppTheme.bodyLarge.copyWith(color: AppTheme.textGrey),
          ),
          Expanded(
            child: Text(
              text,
              style: AppTheme.bodyLarge.copyWith(fontSize: 14, color: AppTheme.textGrey),
            ),
          ),
        ],
      ),
    );
  }
}
