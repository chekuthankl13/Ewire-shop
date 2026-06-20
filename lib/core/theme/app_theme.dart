import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static ThemeData get light {
    const colorScheme = ColorScheme.light(
      primary: Color.fromARGB(255, 225, 86, 86),
      onPrimary: Colors.white,
      secondary: Color(0xFF5856D6),
      surface: Color(0xFFF2F2F7),
      onSurface: Color(0xFF1C1C1E),
      outline: Color(0xFFD1D1D6),
      error: Color(0xFFFF3B30),
      surfaceContainerHighest: Colors.white,
    );

    return _buildTheme(colorScheme, Brightness.light);
  }

  static ThemeData get dark {
    const colorScheme = ColorScheme.dark(
      primary: Color.fromARGB(255, 248, 54, 125),
      onPrimary: Colors.white,
      secondary: Color(0xFF5E5CE6),
      surface: Color(0xFF000000),
      onSurface: Color(0xFFFFFFFF),
      outline: Color(0xFF38383A),
      error: Color(0xFFFF453A),
      surfaceContainerHighest: Color(0xFF1C1C1E),
    );

    return _buildTheme(colorScheme, Brightness.dark);
  }

  static ThemeData _buildTheme(ColorScheme colorScheme, Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : const Color(0xFF1C1C1E);
    final subTextColor = isDark
        ? const Color(0xFF8E8E93)
        : const Color(0xFF3C3C43);
    final cardColor = isDark ? const Color(0xFF1C1C1E) : Colors.white;
    final scaffoldColor = colorScheme.surface;
    final groupedBg = isDark ? const Color(0xFF2C2C2E) : Colors.white;
    final barColor = isDark
        ? const Color(0xFF1C1C1E).withValues(alpha: 0.94)
        : Colors.white.withValues(alpha: 0.94);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldColor,
      textTheme:
          GoogleFonts.interTextTheme(
            ThemeData(brightness: brightness).textTheme,
          ).copyWith(
            headlineLarge: GoogleFonts.inter(
              fontWeight: FontWeight.w700,
              fontSize: 34,
              color: textColor,
              letterSpacing: 0.37,
            ),
            headlineMedium: GoogleFonts.inter(
              fontWeight: FontWeight.w700,
              fontSize: 22,
              color: textColor,
              letterSpacing: 0.35,
            ),
            headlineSmall: GoogleFonts.inter(
              fontWeight: FontWeight.w600,
              fontSize: 20,
              color: textColor,
              letterSpacing: 0.38,
            ),
            titleLarge: GoogleFonts.inter(
              fontWeight: FontWeight.w600,
              fontSize: 17,
              color: textColor,
              letterSpacing: -0.41,
            ),
            titleMedium: GoogleFonts.inter(
              fontWeight: FontWeight.w600,
              fontSize: 15,
              color: textColor,
            ),
            bodyLarge: GoogleFonts.inter(
              fontSize: 17,
              color: subTextColor,
              letterSpacing: -0.41,
            ),
            bodyMedium: GoogleFonts.inter(
              fontSize: 15,
              color: subTextColor,
              letterSpacing: -0.24,
            ),
            bodySmall: GoogleFonts.inter(
              fontSize: 13,
              color: isDark ? const Color(0xFF8E8E93) : const Color(0xFF8E8E93),
              letterSpacing: -0.08,
            ),
            labelLarge: GoogleFonts.inter(
              fontWeight: FontWeight.w600,
              fontSize: 17,
              letterSpacing: -0.41,
            ),
            labelMedium: GoogleFonts.inter(
              fontWeight: FontWeight.w500,
              fontSize: 13,
            ),
          ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark ? const Color(0xFF1C1C1E) : const Color(0xFFE5E5EA),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        hintStyle: GoogleFonts.inter(
          color: const Color(0xFF8E8E93),
          fontSize: 17,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 10,
        ),
        prefixIconColor: const Color(0xFF8E8E93),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(50),
          backgroundColor: colorScheme.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
          textStyle: GoogleFonts.inter(
            fontWeight: FontWeight.w600,
            fontSize: 17,
            letterSpacing: -0.41,
          ),
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: EdgeInsets.zero,
      ),
      appBarTheme: AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        backgroundColor: barColor,
        surfaceTintColor: Colors.transparent,
        foregroundColor: textColor,
        systemOverlayStyle: isDark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
        titleTextStyle: GoogleFonts.inter(
          fontWeight: FontWeight.w600,
          fontSize: 17,
          color: textColor,
          letterSpacing: -0.41,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: barColor,
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: const Color(0xFF8E8E93),
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        selectedLabelStyle: GoogleFonts.inter(
          fontSize: 10,
          fontWeight: FontWeight.w500,
        ),
        unselectedLabelStyle: GoogleFonts.inter(
          fontSize: 10,
          fontWeight: FontWeight.w500,
        ),
      ),
      dividerTheme: DividerThemeData(
        color: colorScheme.outline.withValues(alpha: 0.5),
        thickness: 0.5,
        space: 0.5,
      ),
      iconTheme: IconThemeData(color: colorScheme.onSurface),
      listTileTheme: ListTileThemeData(
        tileColor: groupedBg,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}
