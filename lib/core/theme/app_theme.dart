import 'package:flutter/material.dart';

class AppColors {
  static const Color primaryTeal = Color(0xFF0891B2);
  static const Color softTintLight = Color(0xFFE6F6FA);
  static const Color darkNavy = Color(0xFF0F2530);
  static const Color errorRed = Color(0xFFE5484D);
  static const Color snackActionAmber = Color(0xFFF6AD55);
}

@immutable
class NoticeThemeColors extends ThemeExtension<NoticeThemeColors> {
  const NoticeThemeColors({
    required this.cardBg,
    required this.border,
    required this.softTint,
    required this.readIconBg,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.shimmerBase,
    required this.shimmerHighlight,
    required this.errorSoftBg,
    required this.errorIcon,
  });

  final Color cardBg;
  final Color border;
  final Color softTint;
  final Color readIconBg;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color shimmerBase;
  final Color shimmerHighlight;
  final Color errorSoftBg;
  final Color errorIcon;

  static const light = NoticeThemeColors(
    cardBg: Colors.white,
    border: Color(0xFFE4EAEE),
    softTint: AppColors.softTintLight,
    readIconBg: Color(0xFFF3F6F8),
    textPrimary: AppColors.darkNavy,
    textSecondary: Color(0xFF5C707A),
    textMuted: Color(0xFF8C9DA6),
    shimmerBase: Color(0xFFE6EDF2),
    shimmerHighlight: Color(0xFFF6F9FB),
    errorSoftBg: Color(0x1FE5484D),
    errorIcon: Color(0xFF64748B),
  );

  static const dark = NoticeThemeColors(
    cardBg: AppColors.darkNavy,
    border: Color(0xFF1D3A47),
    softTint: Color(0x330891B2),
    readIconBg: Color(0xFF16303D),
    textPrimary: Colors.white,
    textSecondary: Color(0xFF9CB4BF),
    textMuted: Color(0xFF6B8591),
    shimmerBase: Color(0xFF18303D),
    shimmerHighlight: Color(0xFF244556),
    errorSoftBg: Color(0x33E5484D),
    errorIcon: AppColors.errorRed,
  );

  @override
  NoticeThemeColors copyWith({
    Color? cardBg,
    Color? border,
    Color? softTint,
    Color? readIconBg,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? shimmerBase,
    Color? shimmerHighlight,
    Color? errorSoftBg,
    Color? errorIcon,
  }) {
    return NoticeThemeColors(
      cardBg: cardBg ?? this.cardBg,
      border: border ?? this.border,
      softTint: softTint ?? this.softTint,
      readIconBg: readIconBg ?? this.readIconBg,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      shimmerBase: shimmerBase ?? this.shimmerBase,
      shimmerHighlight: shimmerHighlight ?? this.shimmerHighlight,
      errorSoftBg: errorSoftBg ?? this.errorSoftBg,
      errorIcon: errorIcon ?? this.errorIcon,
    );
  }

  @override
  NoticeThemeColors lerp(ThemeExtension<NoticeThemeColors>? other, double t) {
    if (other is! NoticeThemeColors) return this;
    return NoticeThemeColors(
      cardBg: Color.lerp(cardBg, other.cardBg, t)!,
      border: Color.lerp(border, other.border, t)!,
      softTint: Color.lerp(softTint, other.softTint, t)!,
      readIconBg: Color.lerp(readIconBg, other.readIconBg, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      shimmerBase: Color.lerp(shimmerBase, other.shimmerBase, t)!,
      shimmerHighlight: Color.lerp(
        shimmerHighlight,
        other.shimmerHighlight,
        t,
      )!,
      errorSoftBg: Color.lerp(errorSoftBg, other.errorSoftBg, t)!,
      errorIcon: Color.lerp(errorIcon, other.errorIcon, t)!,
    );
  }
}

extension NoticeThemeX on BuildContext {
  NoticeThemeColors get noticeColors =>
      Theme.of(this).extension<NoticeThemeColors>()!;
}

class AppTheme {
  static ThemeData get lightTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.primaryTeal,
      primary: AppColors.primaryTeal,
      error: AppColors.errorRed,
      brightness: Brightness.light,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: const Color(0xFFF8FAFC),
      extensions: const [NoticeThemeColors.light],
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFFF8FAFC),
        foregroundColor: AppColors.darkNavy,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.darkNavy,
        contentTextStyle: const TextStyle(color: Colors.white),
        actionTextColor: AppColors.snackActionAmber,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  static ThemeData get darkTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.primaryTeal,
      primary: AppColors.primaryTeal,
      error: AppColors.errorRed,
      brightness: Brightness.dark,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: const Color(0xFF0B1922),
      extensions: const [NoticeThemeColors.dark],
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF0B1922),
        foregroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: const Color(0xFF1A313E),
        contentTextStyle: const TextStyle(color: Colors.white),
        actionTextColor: AppColors.snackActionAmber,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
