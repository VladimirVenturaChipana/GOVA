import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryColor = .fromRGBO(38, 109, 211, 1);
  static const Color foregroundColorButtons = Colors.white;

  static const Color highStock = .fromRGBO(38, 109, 211, 1);
  static const Color highStockBackground = Color.fromRGBO(226, 240, 255, 1);
  static const Color mediumStock = .fromRGBO(211, 120, 1, 1);
  static const Color mediumStockBackground = .fromRGBO(255, 239, 218, 1);
  static const Color lowStock = .fromRGBO(255, 42, 30, 1);
  static const Color lowStockBackground = .fromRGBO(255, 220, 220, 1);

  static ThemeData get lightTheme {
    return ThemeData(
      // AppBar
      appBarTheme: const AppBarTheme(
        backgroundColor: .fromRGBO(38, 109, 211, 1),
        elevation: 2.0,
        scrolledUnderElevation: 5.0,
        shadowColor: Colors.black,
        iconTheme: IconThemeData(),
      ),

      iconTheme: IconThemeData(
        color: const .fromARGB(255, 255, 255, 255),
        size: 24,
      ),

      bottomSheetTheme: BottomSheetThemeData(
        showDragHandle: true,
        modalBackgroundColor: Colors.white,
      ),

      // SearchBar
      searchBarTheme: const SearchBarThemeData(
        elevation: WidgetStatePropertyAll(0.2),
        constraints: .expand(height: 48),
        padding: WidgetStatePropertyAll(.symmetric(horizontal: 16)),
      ),

      expansionTileTheme: const ExpansionTileThemeData(
        shape: Border(
          top: BorderSide(color: primaryColor, width: 2),
          bottom: .none,
        ),
      ),

      splashColor: const .fromRGBO(38, 109, 211, 0.15),
      highlightColor: const .fromRGBO(38, 109, 211, 0.15),

      // Buttons
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
        ),
      ),

      filledButtonTheme: FilledButtonThemeData(
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
      ),

      snackBarTheme: SnackBarThemeData(behavior: SnackBarBehavior.floating),

      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(),
        contentPadding: .symmetric(horizontal: 16, vertical: 8),
        isDense: true,
      ),

      progressIndicatorTheme: ProgressIndicatorThemeData(
        circularTrackColor: .fromARGB(62, 38, 110, 211),
        strokeWidth: 2.5
      ),

      colorScheme: ColorScheme.light(
        // Primary
        primary: const .fromRGBO(38, 109, 211, 1),
        onPrimary: const .fromARGB(255, 255, 255, 255),
        primaryContainer: const .fromRGBO(38, 109, 211, 1),
        onPrimaryContainer: const .fromARGB(255, 255, 255, 255),
        // Secondary
        secondaryContainer: const .fromARGB(62, 38, 110, 211),
        onSecondaryContainer: const .fromARGB(255, 20, 64, 129),
        // Tertiary
        // Error
        error: .fromARGB(255, 255, 62, 48),
        // Surface
        surface: const .fromARGB(255, 248, 248, 248),
        onSurface: const .fromARGB(255, 45, 45, 45),
        onSurfaceVariant: const .fromARGB(255, 105, 105, 105),
        // Roles surface container
        surfaceContainerLowest: .fromARGB(255, 250, 250, 250),
        surfaceContainerLow: .fromARGB(255, 245, 245, 245),
        surfaceContainer: .fromARGB(255, 240, 240, 240),
        surfaceContainerHigh: .fromARGB(255, 235, 235, 235),
        surfaceContainerHighest: .fromARGB(255, 230, 230, 230),
        // Roles inverse surface
        inverseSurface: const .fromARGB(255, 20, 64, 129),
        onInverseSurface: const .fromARGB(255, 255, 255, 255),
        inversePrimary: const .fromARGB(255, 167, 230, 255),
        // Outline
        outline: const .fromARGB(255, 105, 105, 105),
        outlineVariant: const .fromARGB(255, 205, 205, 205),
      ),

      // TextTheme
      textTheme: const TextTheme(
        // Display
        displayLarge: TextStyle(color: .fromARGB(255, 255, 255, 255)),
        // Headline
        headlineMedium: TextStyle(color: .fromARGB(255, 255, 255, 255)),
        headlineSmall: TextStyle(color: .fromARGB(255, 255, 255, 255)),
        // Title
        titleLarge: TextStyle(color: .fromARGB(255, 255, 255, 255)),
        titleMedium: TextStyle(),
        // Body
        // Label
      ),
    );
  }
}
