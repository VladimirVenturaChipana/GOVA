import 'package:flutter/material.dart';
import 'package:gova/theme/app_theme.dart';

class StockIndicador extends StatelessWidget {
  final int stock;
  const StockIndicador({super.key, required this.stock});

  @override
  Widget build(BuildContext context) {
    Color colorPrimario;

    if (stock > 30) {
      colorPrimario = AppTheme.highStock;
    } else if (stock > 10) {
      colorPrimario = const Color(0xFFEB8500);
    } else {
      colorPrimario = AppTheme.lowStock;
    }

    return Text(
      "$stock",
      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
        color: colorPrimario,
        fontWeight: .w600,
      ),
    );
  }
}
