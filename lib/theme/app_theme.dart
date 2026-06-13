import 'package:flutter/cupertino.dart';

/// Tema global estilo iPhone para GameZone Store.
class AppTheme {
  AppTheme._();

  // Colores principales: blancos, negros y azules suaves.
  static const Color primaryBlue = Color(0xFF007AFF);
  static const Color lightBlue = Color(0xFF5AC8FA);
  static const Color darkBlue = Color(0xFF0051A8);
  static const Color background = Color(0xFFF2F2F7);
  static const Color cardBackground = CupertinoColors.white;
  static const Color textPrimary = Color(0xFF1C1C1E);
  static const Color textSecondary = Color(0xFF8E8E93);
  static const Color accentGreen = Color(0xFF34C759);
  static const Color accentRed = Color(0xFFFF3B30);
  static const Color accentOrange = Color(0xFFFF9500);

  /// Tema Cupertino global de la aplicación.
  static CupertinoThemeData get theme {
    return const CupertinoThemeData(
      primaryColor: primaryBlue,
      barBackgroundColor: cardBackground,
      scaffoldBackgroundColor: background,
      brightness: Brightness.light,
      textTheme: CupertinoTextThemeData(
        primaryColor: textPrimary,
        textStyle: TextStyle(
          fontFamily: '.SF Pro Text',
          fontSize: 17,
          color: textPrimary,
          letterSpacing: -0.4,
        ),
        navTitleTextStyle: TextStyle(
          fontFamily: '.SF Pro Display',
          fontSize: 17,
          fontWeight: FontWeight.w600,
          color: textPrimary,
          letterSpacing: -0.4,
        ),
        navLargeTitleTextStyle: TextStyle(
          fontFamily: '.SF Pro Display',
          fontSize: 34,
          fontWeight: FontWeight.bold,
          color: textPrimary,
          letterSpacing: -0.5,
        ),
        tabLabelTextStyle: TextStyle(
          fontFamily: '.SF Pro Text',
          fontSize: 10,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  /// Decoración estándar para tarjetas con bordes redondeados y sombra.
  static BoxDecoration cardDecoration = BoxDecoration(
    color: cardBackground,
    borderRadius: BorderRadius.circular(16),
    boxShadow: [
      BoxShadow(
        color: CupertinoColors.black.withValues(alpha: 0.08),
        blurRadius: 12,
        offset: const Offset(0, 4),
      ),
    ],
  );

  /// Decoración para campos de texto.
  static BoxDecoration inputDecoration = BoxDecoration(
    color: CupertinoColors.white,
    borderRadius: BorderRadius.circular(12),
    border: Border.all(
      color: CupertinoColors.systemGrey4,
      width: 1,
    ),
  );
}
