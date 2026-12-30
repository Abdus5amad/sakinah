import 'package:flutter/material.dart';

/// Official Sakinah brand emblem (high-resolution PNG calligraphy logo).
class SakinaLogoMark extends StatelessWidget {
  final double size;
  final Color? primaryColor;
  final Color? accentColor;
  final BorderRadius? borderRadius;

  const SakinaLogoMark({
    super.key,
    this.size = 72,
    this.primaryColor,
    this.accentColor,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final radius = borderRadius ?? BorderRadius.circular(size * 0.22);
    return ClipRRect(
      borderRadius: radius,
      child: Image.asset(
        'assets/images/sakinah_logo.png',
        width: size,
        height: size,
        fit: BoxFit.cover,
        filterQuality: FilterQuality.high,
      ),
    );
  }
}
