import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_background.dart';
import '../widgets/glass_card.dart';
import 'onboarding_screen.dart';
import 'personal_info_screen.dart';
import 'vehicle_details_screen.dart';
import 'documents_screen.dart';
import 'my_deliveries_screen.dart';
import '../utils/data_manager.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Text(
                    "Profile",
                    style: AppTheme.titleLarge,
                  ),
                  const SizedBox(height: 24),

                  // Profile Card
                  GlassCard(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            Container(
                              width: 100,
                              height: 100,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: LinearGradient(
                                  colors: [
                                    AppTheme.primaryBlue,
                                    AppTheme.neonGreen,
                                  ],
                                ),
                              ),
                              child: const Center(
                                child: Icon(
                                  Icons.person,
                                  size: 50,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: AppTheme.neonGreen,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: const Color(0xFF0A0A15),
                                    width: 3,
                                  ),
                                ),
                                child: const Icon(
                                  Icons.check,
                                  size: 16,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          "Ahmed Benali",
                          style: AppTheme.titleMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Professional Driver",
                          style: AppTheme.bodyLarge.copyWith(color: AppTheme.textGrey),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildStatItem('124', 'Deliveries'),
                            Container(
                              width: 1,
                              height: 40,
                              color: AppTheme.glassBorder,
                            ),
                            _buildStatItem('4.8', 'Rating'),
                            Container(
                              width: 1,
                              height: 40,
                              color: AppTheme.glassBorder,
                            ),
                            _buildStatItem('2.5y', 'Experience'),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Account Section
                  Text(
                    "Account",
                    style: AppTheme.titleMedium.copyWith(fontSize: 18),
                  ),
                  const SizedBox(height: 16),
                  _buildMenuItem(
                    Icons.person_outline,
                    'Personal Information',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const PersonalInfoScreen()),
                      );
                    },
                  ),
                  _buildMenuItem(
                    Icons.local_shipping_outlined,
                    'Vehicle Details',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const VehicleDetailsScreen()),
                      );
                    },
                  ),
                  _buildMenuItem(
                    Icons.history,
                    'My Deliveries',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MyDeliveriesScreen(
                            acceptedOffers: DataManager().acceptedOffers,
                          ),
                        ),
                      );
                    },
                  ),
                  _buildMenuItem(
                    Icons.description_outlined,
                    'Documents',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const DocumentsScreen()),
                      );
                    },
                  ),

                  const SizedBox(height: 24),

                  // Settings Section
                  Text(
                    "Settings",
                    style: AppTheme.titleMedium.copyWith(fontSize: 18),
                  ),
                  const SizedBox(height: 16),
                  _buildMenuItem(
                    Icons.notifications_outlined,
                    'Notifications',
                    () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Notifications settings coming soon!")),
                      );
                    },
                  ),
                  _buildMenuItem(
                    Icons.security_outlined,
                    'Privacy & Security',
                    () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Privacy & Security coming soon!")),
                      );
                    },
                  ),
                  _buildMenuItem(
                    Icons.language_outlined,
                    'Language',
                    () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Language selection coming soon!")),
                      );
                    },
                    trailing: 'English',
                  ),

                  const SizedBox(height: 24),

                  // Support Section
                  Text(
                    "Support",
                    style: AppTheme.titleMedium.copyWith(fontSize: 18),
                  ),
                  const SizedBox(height: 16),
                  _buildMenuItem(
                    Icons.help_outline,
                    'Help Center',
                    () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Help Center coming soon!")),
                      );
                    },
                  ),
                  _buildMenuItem(
                    Icons.info_outline,
                    'About',
                    () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("About page coming soon!")),
                      );
                    },
                  ),
                  _buildMenuItem(
                    Icons.logout,
                    'Logout',
                    () {
                      // Navigate back to onboarding
                      Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
                        MaterialPageRoute(builder: (context) => const OnboardingScreen()),
                        (route) => false,
                      );
                    },
                    isDestructive: true,
                  ),

                  const SizedBox(height: 32),

                  // Version
                  Center(
                    child: Text(
                      'Version 1.0.0',
                      style: AppTheme.bodyLarge.copyWith(
                        color: AppTheme.textGrey,
                        fontSize: 13,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: AppTheme.titleMedium.copyWith(
            color: AppTheme.primaryBlue,
            fontSize: 24,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: AppTheme.bodyLarge.copyWith(
            fontSize: 13,
            color: AppTheme.textGrey,
          ),
        ),
      ],
    );
  }

  Widget _buildMenuItem(
    IconData icon,
    String title,
    VoidCallback onTap, {
    String? trailing,
    bool isDestructive = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassCard(
        padding: EdgeInsets.zero,
        child: ListTile(
          onTap: onTap,
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: (isDestructive ? Colors.red : AppTheme.primaryBlue)
                  .withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: isDestructive ? Colors.red : AppTheme.primaryBlue,
              size: 20,
            ),
          ),
          title: Text(
            title,
            style: AppTheme.bodyLarge.copyWith(
              color: isDestructive ? Colors.red : Colors.white,
            ),
          ),
          trailing: trailing != null
              ? Text(
                  trailing,
                  style: AppTheme.bodyLarge.copyWith(
                    color: AppTheme.textGrey,
                    fontSize: 14,
                  ),
                )
              : const Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: AppTheme.textGrey,
                ),
        ),
      ),
    );
  }
}
