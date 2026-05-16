import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../theme/app_theme.dart';
import 'client_order_overview_screen.dart';

class ClientOrderSettingsScreen extends StatefulWidget {
  final String pickupLocation;
  final String deliveryLocation;
  final String truckType;
  final String capacity;
  final String? service;

  const ClientOrderSettingsScreen({
    super.key,
    required this.pickupLocation,
    required this.deliveryLocation,
    required this.truckType,
    required this.capacity,
    this.service,
  });

  @override
  State<ClientOrderSettingsScreen> createState() => _ClientOrderSettingsScreenState();
}

class _ClientOrderSettingsScreenState extends State<ClientOrderSettingsScreen> {
  final TextEditingController _cargoDescriptionController = TextEditingController();
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  String _invoiceOption = 'yes';

  // Design tokens
  static const Color _backgroundPrimary = Color(0xFF0C0C0E);
  static const Color _backgroundCard = Color(0xFF1A1A1E);
  static const Color _surfaceBorder = Color(0x0FFFFFFF);
  static const Color _surfaceButton = Color(0xFF1F1F24);
  static const Color _textPrimary = Color(0xFFFFFFFF);
  static const Color _textSecondary = Color(0x99FFFFFF);
  static const Color _textTertiary = Color(0x66FFFFFF);
  static const Color _accentIcon = Color(0xD9FFFFFF);
  static const Color _accentBlue = Color(0xFF0066FF);
  static const Color _accentGreen = Color(0xFF34C759);
  static const Color _accentRed = Color(0xFFFF3B30);

  @override
  void dispose() {
    _cargoDescriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundPrimary,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: _surfaceButton,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: _accentIcon,
                        size: 18,
                      ),
                    ),
                  ),
                  Text(
                    "Order Details",
                    style: GoogleFonts.inter(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: _textPrimary,
                    ),
                  ),
                  const SizedBox(width: 40),
                ],
              ),
            ),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),

                    // Cargo Description Card
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: _backgroundCard,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: _surfaceBorder, width: 1),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Cargo Description",
                                style: GoogleFonts.inter(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: _textPrimary,
                                ),
                              ),
                              Icon(
                                Icons.more_horiz_rounded,
                                color: _textTertiary,
                                size: 20,
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Describe your cargo details",
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: _textSecondary,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Container(
                            decoration: BoxDecoration(
                              color: _surfaceButton,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: _surfaceBorder, width: 1),
                            ),
                            child: TextField(
                              controller: _cargoDescriptionController,
                              maxLines: 4,
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                                color: _textPrimary,
                              ),
                              decoration: InputDecoration(
                                hintText: "e.g., 20 boxes of electronics, fragile...",
                                hintStyle: GoogleFonts.inter(
                                  fontSize: 13,
                                  color: _textTertiary,
                                ),
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.all(14),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Invoice Card
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: _backgroundCard,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: _surfaceBorder, width: 1),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Invoice Availability",
                                style: GoogleFonts.inter(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: _textPrimary,
                                ),
                              ),
                              Icon(
                                Icons.more_horiz_rounded,
                                color: _textTertiary,
                                size: 20,
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Do you have the required invoice?",
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: _textSecondary,
                            ),
                          ),
                          const SizedBox(height: 16),
                          _buildInvoiceOption(
                            "Yes, I have it",
                            "yes",
                            Icons.check_circle_rounded,
                            _accentGreen,
                          ),
                          const SizedBox(height: 10),
                          _buildInvoiceOption(
                            "No, I don't have it",
                            "no",
                            Icons.cancel_rounded,
                            _accentRed,
                          ),
                          const SizedBox(height: 10),
                          _buildInvoiceOption(
                            "Not needed",
                            "not_needed",
                            Icons.info_rounded,
                            _textSecondary,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Schedule Card
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: _backgroundCard,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: _surfaceBorder, width: 1),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Schedule Pickup",
                                style: GoogleFonts.inter(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: _textPrimary,
                                ),
                              ),
                              Icon(
                                Icons.more_horiz_rounded,
                                color: _textTertiary,
                                size: 20,
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          // Date Picker
                          GestureDetector(
                            onTap: () => _selectDate(context),
                            child: Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: _surfaceButton,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: _surfaceBorder, width: 1),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.calendar_today_rounded,
                                    color: _accentBlue,
                                    size: 18,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      _selectedDate != null
                                          ? DateFormat('EEEE, MMMM d, yyyy').format(_selectedDate!)
                                          : "Select Date",
                                      style: GoogleFonts.inter(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w400,
                                        color: _selectedDate != null ? _textPrimary : _textTertiary,
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    color: _textTertiary,
                                    size: 14,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          // Time Picker
                          GestureDetector(
                            onTap: () => _selectTime(context),
                            child: Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: _surfaceButton,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: _surfaceBorder, width: 1),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.access_time_rounded,
                                    color: _accentBlue,
                                    size: 18,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      _selectedTime != null
                                          ? _selectedTime!.format(context)
                                          : "Select Time",
                                      style: GoogleFonts.inter(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w400,
                                        color: _selectedTime != null ? _textPrimary : _textTertiary,
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    color: _textTertiary,
                                    size: 14,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),

            // Bottom Action Button
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              child: GestureDetector(
                onTap: _canSubmit() ? _submitOrder : null,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: double.infinity,
                  height: 56,
                  decoration: BoxDecoration(
                    color: _canSubmit() ? _accentBlue : _surfaceButton,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      "Review Order",
                      style: GoogleFonts.inter(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: _canSubmit() ? _textPrimary : _textTertiary,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInvoiceOption(String text, String value, IconData icon, Color color) {
    final isSelected = _invoiceOption == value;

    return GestureDetector(
      onTap: () => setState(() => _invoiceOption = value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.15) : _surfaceButton,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? color : _surfaceBorder,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: isSelected ? color : Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? color : _surfaceBorder,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Icon(
                      Icons.check_rounded,
                      color: _textPrimary,
                      size: 14,
                    )
                  : null,
            ),
            const SizedBox(width: 12),
            Icon(
              icon,
              color: isSelected ? color : _textSecondary,
              size: 18,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                text,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: isSelected ? _textPrimary : _textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: ColorScheme.dark(
              primary: _accentBlue,
              onPrimary: _textPrimary,
              surface: _backgroundCard,
              onSurface: _textPrimary,
            ),
            dialogBackgroundColor: _backgroundCard,
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: ColorScheme.dark(
              primary: _accentBlue,
              onPrimary: _textPrimary,
              surface: _backgroundCard,
              onSurface: _textPrimary,
            ),
            dialogBackgroundColor: _backgroundCard,
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  bool _canSubmit() {
    return _cargoDescriptionController.text.isNotEmpty &&
           _selectedDate != null &&
           _selectedTime != null;
  }

  void _submitOrder() {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            ClientOrderOverviewScreen(
          pickupLocation: widget.pickupLocation,
          deliveryLocation: widget.deliveryLocation,
          truckType: widget.truckType,
          capacity: widget.capacity,
          service: widget.service,
          cargoDescription: _cargoDescriptionController.text,
          invoiceStatus: _invoiceOption,
          scheduledDate: _selectedDate!,
          scheduledTime: _selectedTime!,
        ),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: AppTheme.animationNormal,
      ),
    );
  }
}
