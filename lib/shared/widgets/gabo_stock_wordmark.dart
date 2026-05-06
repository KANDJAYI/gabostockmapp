import 'package:flutter/material.dart';

/// Marque « Gabo » (noir / onSurface) + « Stock » (orange accent) — aligné web / maquette.
class GaboStockWordmark extends StatelessWidget {
  const GaboStockWordmark({
    super.key,
    required this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
  });

  final TextStyle style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final gaboColor = theme.brightness == Brightness.light
        ? const Color(0xFF1C1B1F)
        : theme.colorScheme.onSurface;

    return Text.rich(
      TextSpan(
        style: style,
        children: [
          TextSpan(text: 'Gabo', style: TextStyle(color: gaboColor)),
          TextSpan(text: 'Stock', style: TextStyle(color: primary)),
        ],
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow ?? TextOverflow.clip,
    );
  }
}
