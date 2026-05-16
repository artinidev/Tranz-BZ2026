import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_background.dart';
import '../widgets/animated_button.dart';
import 'notifications_screen.dart';
import 'settings_screen.dart';

class PaymentsScreen extends StatefulWidget {
  final bool isVerified;

  const PaymentsScreen({
    super.key,
    this.isVerified = false,
  });

  @override
  State<PaymentsScreen> createState() => _PaymentsScreenState();
}

class _PaymentsScreenState extends State<PaymentsScreen> {
  final TextEditingController _searchController = TextEditingController();
  
  // Sample invoice data
  final List<Map<String, dynamic>> _invoices = [
    {
      'id': '#041',
      'name': 'Hamid Mahran',
      'destination': 'Alger- Annaba',
      'amount': 13500.00,
      'date': DateTime(2024, 11, 20),
      'phoneNumber': '+213996483023',
      'code': '#2345643',
    },
    {
      'id': '#023',
      'name': 'Hamid Mahran',
      'destination': 'Alger- Annaba',
      'amount': 13500.00,
      'date': DateTime(2024, 11, 18),
      'phoneNumber': '+213996483023',
      'code': '#2345643',
    },
    {
      'id': '#021',
      'name': 'Hamid Mahran',
      'destination': 'Alger- Annaba',
      'amount': 13500.00,
      'date': DateTime(2024, 11, 15),
      'phoneNumber': '+213996483023',
      'code': '#2345643',
    },
    {
      'id': '#178',
      'name': 'Hamid Mahran',
      'destination': 'Alger- Annaba',
      'amount': 13500.00,
      'date': DateTime(2024, 11, 10),
      'phoneNumber': '+213996483023',
      'code': '#2345643',
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkBackgroundStart,
      body: EnhancedGradientBackground(
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(AppTheme.spacingL),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "My Invoices",
                          style: AppTheme.displayMedium.copyWith(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Your history of rides",
                          style: AppTheme.bodyMedium.copyWith(
                            color: AppTheme.textMuted,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        AnimatedIconButton(
                          icon: Icons.notifications_outlined,
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const NotificationsScreen(),
                              ),
                            );
                          },
                        ),
                        const SizedBox(width: AppTheme.spacingM),
                        AnimatedIconButton(
                          icon: Icons.settings_outlined,
                          onPressed: () {
                            Navigator.push(
                              context,
                              PageRouteBuilder(
                                opaque: false,
                                pageBuilder: (context, animation, secondaryAnimation) =>
                                    SettingsScreen(isVerified: widget.isVerified),
                                transitionsBuilder: (context, animation, secondaryAnimation, child) {
                                  return FadeTransition(
                                    opacity: animation,
                                    child: child,
                                  );
                                },
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Search Bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingL),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceColor,
                    borderRadius: BorderRadius.circular(AppTheme.radiusL),
                    border: Border.all(
                      color: AppTheme.glassBorder,
                    ),
                  ),
                  child: TextField(
                    controller: _searchController,
                    style: AppTheme.bodyLarge.copyWith(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: "Search by number",
                      hintStyle: AppTheme.bodyLarge.copyWith(
                        color: AppTheme.textMuted,
                      ),
                      prefixIcon: const Icon(
                        Icons.search_rounded,
                        color: AppTheme.textMuted,
                      ),
                      suffixIcon: IconButton(
                        icon: const Icon(
                          Icons.tune_rounded,
                          color: AppTheme.primaryBlue,
                        ),
                        onPressed: () => _showFilterModal(context),
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 16,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: AppTheme.spacingXL),

              // Invoice List
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingL),
                  itemCount: _invoices.length,
                  itemBuilder: (context, index) {
                    return _buildInvoiceCard(_invoices[index], context);
                  },
                ),
              ),

              // Bottom Navigation Spacer
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingL),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Expanded(
              child: Container(
                height: 56,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppTheme.radiusXL),
                  boxShadow: AppTheme.glowShadow(Colors.white),
                ),
                child: Center(
                  child: Text(
                    "Cash",
                    style: AppTheme.bodyLarge.copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppTheme.spacingM),
            Expanded(
              child: Container(
                height: 56,
                decoration: BoxDecoration(
                  color: AppTheme.surfaceColor,
                  borderRadius: BorderRadius.circular(AppTheme.radiusXL),
                  border: Border.all(
                    color: AppTheme.glassBorder,
                  ),
                ),
                child: Center(
                  child: Text(
                    "History",
                    style: AppTheme.bodyLarge.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppTheme.spacingM),
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                gradient: AppTheme.primaryGradient,
                shape: BoxShape.circle,
                boxShadow: AppTheme.glowShadow(AppTheme.primaryBlue),
              ),
              child: const Icon(
                Icons.add_rounded,
                color: Colors.white,
                size: 28,
              ),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _buildInvoiceCard(Map<String, dynamic> invoice, BuildContext context) {
    return GestureDetector(
      onTap: () => _showInvoiceDetail(context, invoice),
      child: Container(
        margin: const EdgeInsets.only(bottom: AppTheme.spacingM),
        padding: const EdgeInsets.all(AppTheme.spacingL),
        decoration: BoxDecoration(
          color: AppTheme.surfaceColor,
          borderRadius: BorderRadius.circular(AppTheme.radiusL),
          border: Border.all(color: AppTheme.glassBorder),
          boxShadow: AppTheme.shadowSM,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Invoice ${invoice['id']}",
                  style: AppTheme.titleMedium.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: AppTheme.textMuted,
                  size: 16,
                ),
              ],
            ),
            const SizedBox(height: AppTheme.spacingM),
            Row(
              children: [
                Text(
                  "Name",
                  style: AppTheme.bodyMedium.copyWith(
                    color: AppTheme.textMuted,
                  ),
                ),
                const Spacer(),
                Text(
                  invoice['name'],
                  style: AppTheme.bodyMedium.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  Icons.location_on_rounded,
                  color: AppTheme.textMuted,
                  size: 16,
                ),
                const SizedBox(width: 4),
                Text(
                  "Destination",
                  style: AppTheme.bodyMedium.copyWith(
                    color: AppTheme.textMuted,
                  ),
                ),
                const Spacer(),
                Text(
                  invoice['destination'],
                  style: AppTheme.bodyMedium.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showFilterModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: BoxDecoration(
          color: AppTheme.darkBackgroundStart,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(AppTheme.radiusXL)),
          border: Border(top: BorderSide(color: AppTheme.glassBorder)),
        ),
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(AppTheme.spacingL),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Filter",
                    style: AppTheme.titleLarge.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingL),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Filter by
                    Text(
                      "Sort by",
                      style: AppTheme.titleMedium.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AppTheme.spacingM),
                    Row(
                      children: [
                        _buildFilterChip("Day"),
                        const SizedBox(width: AppTheme.spacingM),
                        _buildFilterChip("Month"),
                        const SizedBox(width: AppTheme.spacingM),
                        _buildFilterChip("Year"),
                      ],
                    ),

                    const SizedBox(height: AppTheme.spacingXL),

                    // Sort by
                    Text(
                      "Order by",
                      style: AppTheme.titleMedium.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AppTheme.spacingM),
                    _buildSortOption("Date"),
                    _buildSortOption("Alphabet"),
                    _buildSortOption("Amount"),

                    const SizedBox(height: AppTheme.spacingXL),

                    // Export Formats
                    Text(
                      "Export Formats",
                      style: AppTheme.titleMedium.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AppTheme.spacingM),
                    _buildExportOption("PDF", true),

                    const SizedBox(height: AppTheme.spacingXL),

                    // Info text
                    Text(
                      "Refine your search to find exactly what you need.",
                      style: AppTheme.bodySmall.copyWith(
                        color: AppTheme.textMuted,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: AppTheme.spacingXL),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          gradient: AppTheme.primaryGradient,
          borderRadius: BorderRadius.circular(AppTheme.radiusM),
          boxShadow: AppTheme.glowShadow(AppTheme.primaryBlue),
        ),
        child: Center(
          child: Text(
            label,
            style: AppTheme.bodyMedium.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSortOption(String label) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(AppTheme.spacingM),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(AppTheme.radiusM),
        border: Border.all(
          color: AppTheme.glassBorder,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white,
                width: 2,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            label,
            style: AppTheme.bodyMedium.copyWith(
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExportOption(String label, bool selected) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacingM),
      decoration: BoxDecoration(
        color: selected ? AppTheme.primaryBlue.withOpacity(0.2) : AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(AppTheme.radiusM),
        border: Border.all(
          color: selected ? AppTheme.primaryBlue : AppTheme.glassBorder,
        ),
      ),
      child: Row(
        children: [
          Icon(
            selected ? Icons.check_box_rounded : Icons.check_box_outline_blank_rounded,
            color: selected ? AppTheme.primaryBlue : Colors.white,
          ),
          const SizedBox(width: 12),
          Text(
            label,
            style: AppTheme.bodyMedium.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  void _showInvoiceDetail(BuildContext context, Map<String, dynamic> invoice) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.85,
        decoration: BoxDecoration(
          color: AppTheme.darkBackgroundStart,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(AppTheme.radiusXL)),
          border: Border(top: BorderSide(color: AppTheme.glassBorder)),
        ),
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(AppTheme.spacingL),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "trans.bz",
                    style: AppTheme.titleMedium.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => _showShareModal(context),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.share_outlined,
                          color: AppTheme.primaryBlue,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          "Share",
                          style: AppTheme.bodyMedium.copyWith(
                            color: AppTheme.primaryBlue,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Invoice Details Card
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingL),
                child: Container(
                  padding: const EdgeInsets.all(AppTheme.spacingL),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(AppTheme.radiusL),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Details",
                        style: AppTheme.titleLarge.copyWith(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: AppTheme.spacingXL),
                      _buildDetailRow("Name", invoice['name']),
                      _buildDetailRow("Destination", invoice['destination']),
                      const SizedBox(height: AppTheme.spacingM),
                      _buildDetailRow("Your payment\n(Discount)", "APP tax\n1000 dzd"),
                      const SizedBox(height: AppTheme.spacingM),
                      _buildDetailRow("Phone number", invoice['phoneNumber']),
                      _buildDetailRow("Code", invoice['code']),
                      _buildDetailRow("Date", DateFormat('dd/MM/yyyy').format(invoice['date'])),
                      const SizedBox(height: AppTheme.spacingL),
                      const Divider(color: Colors.black12),
                      const SizedBox(height: AppTheme.spacingM),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "TOTAL",
                            style: AppTheme.titleMedium.copyWith(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "${invoice['amount'].toStringAsFixed(0)} DZD",
                            style: AppTheme.titleLarge.copyWith(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Download Button
            Padding(
              padding: const EdgeInsets.all(AppTheme.spacingL),
              child: AnimatedGradientButton(
                text: "Download PDF",
                onPressed: () {},
                width: double.infinity,
                height: AppTheme.buttonHeightL,
                icon: Icons.file_download_outlined,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTheme.bodyMedium.copyWith(
              color: Colors.black54,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              value,
              style: AppTheme.bodyMedium.copyWith(
                color: Colors.black87,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }

  void _showShareModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: AppTheme.darkBackgroundStart,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(AppTheme.radiusXL)),
          border: Border(top: BorderSide(color: AppTheme.glassBorder)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: AppTheme.spacingL),
            const Icon(
              Icons.share_outlined,
              color: Colors.white,
              size: 32,
            ),
            const SizedBox(height: AppTheme.spacingM),
            Text(
              "Share",
              style: AppTheme.titleLarge.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppTheme.spacingL),
            // Add share options here
            const SizedBox(height: AppTheme.spacingXL),
          ],
        ),
      ),
    );
  }
}
