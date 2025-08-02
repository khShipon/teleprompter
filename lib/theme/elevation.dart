import 'package:flutter/material.dart';

class AppElevation {
  // Standard Material Design elevation levels
  static const double none = 0.0;
  static const double level1 = 1.0;
  static const double level2 = 2.0;
  static const double level3 = 3.0;
  static const double level4 = 4.0;
  static const double level5 = 6.0;
  static const double level6 = 8.0;
  static const double level7 = 12.0;
  static const double level8 = 16.0;
  static const double level9 = 24.0;
  
  // Common elevation values for app components
  static const double card = level1;
  static const double button = level2;
  static const double fab = level6;
  static const double appBar = level4;
  static const double drawer = level8;
  static const double modal = level9;
  static const double dialog = level9;
  static const double bottomSheet = level8;
  static const double snackbar = level6;
  
  // Shadow configurations
  static List<BoxShadow> getShadow(double elevation) {
    switch (elevation) {
      case level1:
        return [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            offset: const Offset(0, 1),
            blurRadius: 3,
            spreadRadius: 1,
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.14),
            offset: const Offset(0, 1),
            blurRadius: 1,
            spreadRadius: 0,
          ),
        ];
      case level2:
        return [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            offset: const Offset(0, 1),
            blurRadius: 5,
            spreadRadius: 0,
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.14),
            offset: const Offset(0, 2),
            blurRadius: 2,
            spreadRadius: 0,
          ),
        ];
      case level3:
        return [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            offset: const Offset(0, 1),
            blurRadius: 8,
            spreadRadius: 0,
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.14),
            offset: const Offset(0, 3),
            blurRadius: 4,
            spreadRadius: 0,
          ),
        ];
      case level4:
        return [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            offset: const Offset(0, 2),
            blurRadius: 4,
            spreadRadius: -1,
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.14),
            offset: const Offset(0, 4),
            blurRadius: 5,
            spreadRadius: 0,
          ),
        ];
      case level5:
      case level6:
        return [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            offset: const Offset(0, 3),
            blurRadius: 5,
            spreadRadius: -1,
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.14),
            offset: const Offset(0, 6),
            blurRadius: 10,
            spreadRadius: 0,
          ),
        ];
      case level7:
      case level8:
        return [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            offset: const Offset(0, 5),
            blurRadius: 5,
            spreadRadius: -3,
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.14),
            offset: const Offset(0, 8),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ];
      case level9:
        return [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            offset: const Offset(0, 8),
            blurRadius: 10,
            spreadRadius: -5,
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.14),
            offset: const Offset(0, 16),
            blurRadius: 24,
            spreadRadius: 2,
          ),
        ];
      default:
        return [];
    }
  }
  
  // Convenience methods for common components
  static List<BoxShadow> get cardShadow => getShadow(card);
  static List<BoxShadow> get buttonShadow => getShadow(button);
  static List<BoxShadow> get fabShadow => getShadow(fab);
  static List<BoxShadow> get appBarShadow => getShadow(appBar);
  static List<BoxShadow> get drawerShadow => getShadow(drawer);
  static List<BoxShadow> get modalShadow => getShadow(modal);
  static List<BoxShadow> get dialogShadow => getShadow(dialog);
  static List<BoxShadow> get bottomSheetShadow => getShadow(bottomSheet);
  static List<BoxShadow> get snackbarShadow => getShadow(snackbar);
}
