import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import 'personal_info_screen.dart';
import 'contact_support_screen.dart';
import 'language_selection_screen.dart';
import 'identity_verification_status_screen.dart';
import 'verification_screen.dart';
import 'terms_conditions_screen.dart';
import 'phone_number_settings_screen.dart';
import 'language_settings_screen.dart';
import 'home_screen.dart';
import 'client_home_screen.dart';
import 'main_screen.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';

class SettingsScreen extends StatelessWidget {
  final String mode; // 'client' or 'driver'

  const SettingsScreen({
    super.key,
    this.mode = 'client',
  });

  @override
  Widget build(BuildContext context) {
    final isVerified = context.watch<UserProvider>().isVerified;
    
    return Scaffold(
      backgroundColor: Colors.transparent, // Transparent to show background
      body: Stack(
        children: [
          // Blurred Background Effect - shows the screen behind
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: Container(
                color: Colors.black.withOpacity(0.3), // Tint overlay
              ),
            ),
          ),
          
          SafeArea(
            child: Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                            child: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.3),
                                ),
                              ),
                              child: const Icon(
                                Icons.arrow_back_ios_new_rounded,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Text(
                        "Settings",
                        style: GoogleFonts.inter(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 40),
                    ],
                  ),
                ),

                // Settings Cards
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    children: [
                      _buildFocusCard(
                        context,
                        icon: mode == 'client' 
                            ? Icons.local_shipping_rounded 
                            : Icons.person_outline_rounded,
                        title: mode == 'client' 
                            ? "Switch to Driver Mode" 
                            : "Switch to Client Mode",
                        subtitle: mode == 'client'
                            ? "View offers and earn money"
                            : "Book shipments and track orders",
                        onTap: () {
                          if (mode == 'client') {
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const MainScreen(),
                              ),
                              (route) => false,
                            );
                          } else {
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const ClientHomeScreen(),
                              ),
                              (route) => false,
                            );
                          }
                        },
                      ),
                      _buildFocusCard(
                        context,
                        icon: Icons.person_outline_rounded,
                        title: "Personal Info",
                        subtitle: "Manage your profile",
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const PersonalInfoScreen()),
                        ),
                      ),
                      _buildFocusCard(
                        context,
                        icon: Icons.verified_user_outlined,
                        title: "Identity Verification",
                        subtitle: isVerified ? "Verified" : "Not verified",
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => isVerified 
                                ? const IdentityVerificationStatusScreen()
                                : const VerificationScreen(),
                          ),
                        ),
                      ),
                      _buildFocusCard(
                        context,
                        icon: Icons.translate_rounded,
                        title: "Language",
                        subtitle: "Choose your language",
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => LanguageSettingsScreen()),
                        ),
                      ),
                      _buildFocusCard(
                        context,
                        icon: Icons.phone_android_rounded,
                        title: "Phone Number",
                        subtitle: "Update your number",
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const PhoneNumberSettingsScreen()),
                        ),
                      ),
                      _buildFocusCard(
                        context,
                        icon: Icons.description_outlined,
                        title: "Terms & Conditions",
                        subtitle: "Read our policies",
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const TermsConditionsScreen()),
                        ),
                      ),
                      _buildFocusCard(
                        context,
                        icon: Icons.headset_mic_outlined,
                        title: "Support",
                        subtitle: "Contact our team",
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const ContactSupportScreen()),
                        ),
                      ),
                      _buildFocusCard(
                        context,
                        icon: Icons.logout_rounded,
                        title: "Logout",
                        subtitle: "Sign out of account",
                        isDestructive: true,
                        onTap: () {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(builder: (context) => const LanguageSelectionScreen()),
                            (route) => false,
                          );
                        },
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFocusCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: GestureDetector(
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: isDestructive 
                    ? Colors.white.withOpacity(0.15)
                    : Colors.black.withOpacity(0.4),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.white.withOpacity(0.2),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  // Icon
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: isDestructive
                          ? Colors.red.withOpacity(0.2)
                          : Colors.white.withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      icon,
                      color: isDestructive ? Colors.red : Colors.white,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 16),
                  
                  // Title & Subtitle (Centered)
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          title,
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: Colors.white.withOpacity(0.6),
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // Three-dot menu
                  Icon(
                    Icons.more_horiz_rounded,
                    color: Colors.white.withOpacity(0.6),
                    size: 24,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
