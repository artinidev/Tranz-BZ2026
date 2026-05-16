import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double? borderRadius;
  final Color? color;
  final Border? border;

  const GlassCard({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius,
    this.color,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? const EdgeInsets.all(AppTheme.spacingL),
      decoration: BoxDecoration(
        color: color ?? AppTheme.surfaceColor.withOpacity(0.8),
        borderRadius: BorderRadius.circular(borderRadius ?? AppTheme.radiusL),
        border: border ?? Border.all(color: AppTheme.glassBorder),
        boxShadow: AppTheme.shadowSM,
      ),
      child: child,
    );
  }
}
