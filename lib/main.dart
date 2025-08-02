import 'package:flutter/material.dart';
import 'core/theme.dart';
import 'screens/main_navigation.dart';

void main() {
  runApp(const PrompterPalApp());
}

class PrompterPalApp extends StatelessWidget {
  const PrompterPalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const MainNavigation(),
      debugShowCheckedModeBanner: false,
    );
  }
}
