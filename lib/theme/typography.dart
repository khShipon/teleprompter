import 'package:flutter/material.dart';
import 'colors.dart';

class AppTypography {
  // Font families
  static const String primaryFont = 'Roboto';
  static const String secondaryFont = 'OpenSans';
  static const String prompterFont = 'MonoSpace'; // For teleprompter text
  
  // Base text styles
  static const TextStyle _baseStyle = TextStyle(
    fontFamily: primaryFont,
    color: AppColors.textPrimary,
  );
  
  // Heading styles
  static final TextStyle h1 = _baseStyle.copyWith(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    letterSpacing: -0.5,
  );
  
  static final TextStyle h2 = _baseStyle.copyWith(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    letterSpacing: -0.5,
  );
  
  static final TextStyle h3 = _baseStyle.copyWith(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.25,
  );
  
  static final TextStyle h4 = _baseStyle.copyWith(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.25,
  );
  
  static final TextStyle h5 = _baseStyle.copyWith(
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );
  
  static final TextStyle h6 = _baseStyle.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );
  
  // Body text styles
  static final TextStyle bodyLarge = _baseStyle.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    letterSpacing: 0.5,
  );
  
  static final TextStyle bodyMedium = _baseStyle.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    letterSpacing: 0.25,
  );
  
  static final TextStyle bodySmall = _baseStyle.copyWith(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    letterSpacing: 0.4,
  );
  
  // Button styles
  static final TextStyle buttonLarge = _baseStyle.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    letterSpacing: 1.25,
  );
  
  static final TextStyle buttonMedium = _baseStyle.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    letterSpacing: 1.25,
  );
  
  static final TextStyle buttonSmall = _baseStyle.copyWith(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    letterSpacing: 1.5,
  );
  
  // Teleprompter specific styles
  static final TextStyle prompterText = TextStyle(
    fontFamily: prompterFont,
    fontSize: 24,
    fontWeight: FontWeight.normal,
    color: AppColors.prompterText,
    height: 1.6, // Line height for better readability
    letterSpacing: 0.5,
  );
  
  static final TextStyle prompterTextLarge = TextStyle(
    fontFamily: prompterFont,
    fontSize: 32,
    fontWeight: FontWeight.normal,
    color: AppColors.prompterText,
    height: 1.6,
    letterSpacing: 0.5,
  );
  
  static final TextStyle prompterTextSmall = TextStyle(
    fontFamily: prompterFont,
    fontSize: 18,
    fontWeight: FontWeight.normal,
    color: AppColors.prompterText,
    height: 1.6,
    letterSpacing: 0.5,
  );
  
  // Caption and overline styles
  static final TextStyle caption = _baseStyle.copyWith(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    letterSpacing: 0.4,
    color: AppColors.textSecondary,
  );
  
  static final TextStyle overline = _baseStyle.copyWith(
    fontSize: 10,
    fontWeight: FontWeight.w600,
    letterSpacing: 1.5,
    color: AppColors.textSecondary,
  );
}
