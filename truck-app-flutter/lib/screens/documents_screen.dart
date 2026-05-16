import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_background.dart';
import '../widgets/glass_card.dart';

class DocumentsScreen extends StatelessWidget {
  const DocumentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: EnhancedGradientBackground(
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppTheme.glassBorder),
                        ),
                        child: const Icon(Icons.arrow_back, color: Colors.white),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      "My Documents",
                      style: AppTheme.titleMedium,
                    ),
                  ],
                ),
              ),

              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    _buildDocumentCard(
                      "Driver's License",
                      "Expires: 12/2025",
                      "Verified",
                      Icons.badge,
                      AppTheme.primaryBlue,
                    ),
                    const SizedBox(height: 16),
                    _buildDocumentCard(
                      "Vehicle Insurance",
                      "Expires: 05/2024",
                      "Expiring Soon",
                      Icons.security,
                      Colors.orange,
                    ),
                    const SizedBox(height: 16),
                    _buildDocumentCard(
                      "Vehicle Registration",
                      "Expires: 08/2024",
                      "Verified",
                      Icons.description,
                      AppTheme.primaryBlue,
                    ),
                    const SizedBox(height: 16),
                    _buildDocumentCard(
                      "Technical Inspection",
                      "Not Uploaded",
                      "Pending",
                      Icons.build,
                      Colors.redAccent,
                    ),
                  ],
                ),
              ),

              // Upload New Button
              Padding(
                padding: const EdgeInsets.all(20),
                child: GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Document upload coming soon!")),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppTheme.primaryBlue, style: BorderStyle.solid, width: 2),
                      borderRadius: BorderRadius.circular(16),
                      color: AppTheme.primaryBlue.withOpacity(0.1),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.upload_file, color: AppTheme.primaryBlue),
                        const SizedBox(width: 8),
                        Text(
                          "Upload New Document",
                          style: AppTheme.buttonText.copyWith(color: AppTheme.primaryBlue),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDocumentCard(String title, String subtitle, String status, IconData icon, Color statusColor) {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.primaryBlue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppTheme.primaryBlue, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTheme.buttonText,
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: AppTheme.bodyLarge.copyWith(fontSize: 13, color: AppTheme.textGrey),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: statusColor),
            ),
            child: Text(
              status,
              style: AppTheme.bodyLarge.copyWith(
                fontSize: 12,
                color: statusColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
