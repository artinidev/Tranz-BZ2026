import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_background.dart';
import '../widgets/animated_button.dart';
import '../widgets/location_access_dialog.dart';
import '../widgets/glass_card.dart';
import 'user_selection_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  String _selectedLanguage = 'English';
  final TextEditingController _phoneController = TextEditingController();

  void _showLocationDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const LocationAccessDialog(),
    ).then((_) {
      // Navigate to User Selection after dialog is closed (simulating permission grant)
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const UserSelectionScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: EnhancedGradientBackground(
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                // Back Button
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
                
                const SizedBox(height: 20),
                
                Text(
                  "Sign up process",
                  style: AppTheme.titleLarge,
                ),
                
                const SizedBox(height: 40),

                // Language Selection
                GlassCard(
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _selectedLanguage,
                      dropdownColor: AppTheme.darkBackgroundEnd,
                      isExpanded: true,
                      icon: const Icon(Icons.keyboard_arrow_down, color: AppTheme.primaryBlue),
                      style: AppTheme.bodyLarge.copyWith(color: Colors.white),
                      items: ['English', 'French', 'Arabic'].map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      onChanged: (newValue) {
                        setState(() {
                          _selectedLanguage = newValue!;
                        });
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Phone Number Input
                GlassCard(
                  child: TextField(
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: "Phone number",
                      hintStyle: TextStyle(color: AppTheme.textGrey),
                      border: InputBorder.none,
                      prefixIcon: const Icon(Icons.phone, color: AppTheme.primaryBlue),
                    ),
                  ),
                ),

                      const Spacer(),

                      // Continue Button
                      SizedBox(
                        width: double.infinity,
                        child: AnimatedGradientButton(
                          text: "Continue",
                          onPressed: _showLocationDialog,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
