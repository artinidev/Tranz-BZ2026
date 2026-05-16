import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class PriceAdjustmentWidget extends StatefulWidget {
  final double proposedPrice;
  final Function(double) onPriceChanged;
  final Color accentColor;
  final String title;

  const PriceAdjustmentWidget({
    super.key,
    required this.proposedPrice,
    required this.onPriceChanged,
    this.accentColor = const Color(0xFF0066FF),
    this.title = "Adjust Price",
  });

  @override
  State<PriceAdjustmentWidget> createState() => _PriceAdjustmentWidgetState();
}

class _PriceAdjustmentWidgetState extends State<PriceAdjustmentWidget> {
  late double _currentPrice;
  late TextEditingController _priceController;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _currentPrice = widget.proposedPrice;
    _priceController = TextEditingController(
      text: _currentPrice.toStringAsFixed(0),
    );
  }

  @override
  void dispose() {
    _priceController.dispose();
    super.dispose();
  }

  void _incrementPrice() {
    setState(() {
      _currentPrice += 100;
      _priceController.text = _currentPrice.toStringAsFixed(0);
      widget.onPriceChanged(_currentPrice);
    });
  }

  void _decrementPrice() {
    setState(() {
      if (_currentPrice >= 100) {
        _currentPrice -= 100;
        _priceController.text = _currentPrice.toStringAsFixed(0);
        widget.onPriceChanged(_currentPrice);
      }
    });
  }

  void _onManualPriceChange(String value) {
    final newPrice = double.tryParse(value);
    if (newPrice != null && newPrice >= 0) {
      setState(() {
        _currentPrice = newPrice;
        widget.onPriceChanged(_currentPrice);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1E),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: widget.accentColor.withOpacity(0.3),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: Colors.white.withOpacity(0.7),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Proposed: ${widget.proposedPrice.toStringAsFixed(0)} DA",
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: Colors.white.withOpacity(0.5),
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: widget.accentColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  "Negotiable",
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: widget.accentColor,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Price Adjustment Controls
          Row(
            children: [
              // Decrement Button
              GestureDetector(
                onTap: _decrementPrice,
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFF25252A),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.1),
                    ),
                  ),
                  child: Icon(
                    Icons.remove_rounded,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              ),

              const SizedBox(width: 16),

              // Price Display/Input
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _isEditing = true;
                    });
                  },
                  child: Container(
                    height: 56,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          widget.accentColor.withOpacity(0.2),
                          widget.accentColor.withOpacity(0.1),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: widget.accentColor.withOpacity(0.3),
                        width: 1.5,
                      ),
                    ),
                    child: _isEditing
                        ? TextField(
                            controller: _priceController,
                            autofocus: true,
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            style: GoogleFonts.inter(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.center,
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: "Enter price",
                              hintStyle: GoogleFonts.inter(
                                color: Colors.white.withOpacity(0.3),
                              ),
                              suffix: Text(
                                "DA",
                                style: GoogleFonts.inter(
                                  fontSize: 16,
                                  color: Colors.white.withOpacity(0.5),
                                ),
                              ),
                            ),
                            onChanged: _onManualPriceChange,
                            onSubmitted: (value) {
                              setState(() {
                                _isEditing = false;
                              });
                            },
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Text(
                                _currentPrice.toStringAsFixed(0),
                                style: GoogleFonts.inter(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                "DA",
                                style: GoogleFonts.inter(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white.withOpacity(0.6),
                                ),
                              ),
                            ],
                          ),
                  ),
                ),
              ),

              const SizedBox(width: 16),

              // Increment Button
              GestureDetector(
                onTap: _incrementPrice,
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: widget.accentColor,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: widget.accentColor.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.add_rounded,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Helper Text
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.info_outline_rounded,
                size: 14,
                color: Colors.white.withOpacity(0.4),
              ),
              const SizedBox(width: 6),
              Text(
                "Tap price to edit manually or use +/- buttons (100 DA steps)",
                style: GoogleFonts.inter(
                  fontSize: 11,
                  color: Colors.white.withOpacity(0.4),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
