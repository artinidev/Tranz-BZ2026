import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_background.dart';
import '../widgets/glass_card.dart';
import '../widgets/neon_button.dart';
import 'verification_screen.dart';

class UserSelectionScreen extends StatefulWidget {
  const UserSelectionScreen({super.key});

  @override
  State<UserSelectionScreen> createState() => _UserSelectionScreenState();
}

class _UserSelectionScreenState extends State<UserSelectionScreen> {
  String? _selectedType;

  void _onTypeSelected(String type) {
    setState(() {
      _selectedType = type;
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
                Text(
                  "Choose your profile",
                  style: AppTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  "Select how you want to use Trans BZ",
                  style: AppTheme.bodyLarge,
                ),
                const SizedBox(height: 32),

                // Truck Owner Card
                _buildSelectionCard(
                  title: "I have a truck",
                  subtitle: "You will fulfill the shipping requests",
                  icon: Icons.local_shipping,
                  value: "truck",
                  color: AppTheme.primaryBlue,
                ),

                const SizedBox(height: 16),

                // Shipment Owner Card
                _buildSelectionCard(
                  title: "I have a shipment",
                  subtitle: "Make the requests on the platform",
                  icon: Icons.inventory_2,
                  value: "shipment",
                  color: Colors.grey[800]!,
                ),

                const SizedBox(height: 16),

                // Enterprise Card
                _buildSelectionCard(
                  title: "Enterprise",
                  subtitle: "Manage fleet and large shipments",
                  icon: Icons.business,
                  value: "enterprise",
                  color: Colors.blueAccent,
                ),

                const Spacer(),

                SizedBox(
                  width: double.infinity,
                  child: NeonButton(
                    text: "Continue",
                    onPressed: () {
                      if (_selectedType != null) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const VerificationScreen(),
                          ),
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSelectionCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required String value,
    required Color color,
  }) {
    final isSelected = _selectedType == value;

    return GestureDetector(
      onTap: () => _onTypeSelected(value),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primaryBlue.withOpacity(0.2) : Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppTheme.primaryBlue : AppTheme.glassBorder,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: Colors.white, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTheme.titleMedium.copyWith(fontSize: 18),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: AppTheme.bodyLarge.copyWith(fontSize: 12),
                  ),
                ],
              ),
            ),
            if (isSelected)
              const Icon(Icons.check_circle, color: AppTheme.primaryBlue),
          ],
        ),
      ),
    );
  }
}
