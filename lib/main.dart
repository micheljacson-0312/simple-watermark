import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/watermark_provider.dart';
import 'providers/theme_provider.dart';
import 'providers/selected_photos_provider.dart';
import 'providers/watermark_settings_provider.dart';
import 'screens/home_screen.dart';
import 'screens/watermark_settings_screen.dart';
import 'screens/preview_screen.dart';
import 'screens/result_screen.dart';
import 'screens/premium_screen.dart';
import 'utils/styles.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => WatermarkProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => SelectedPhotosProvider()),
        ChangeNotifierProvider(create: (_) => WatermarkSettingsProvider()),
      ],
      child: const SimpleWatermarkApp(),
    ),
  );
}

class SimpleWatermarkApp extends StatelessWidget {
  const SimpleWatermarkApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return MaterialApp(
      title: 'Simple Watermark',
      debugShowCheckedModeBanner: false,
      theme: AppStyles.lightTheme,
      darkTheme: AppStyles.darkTheme,
      themeMode: themeProvider.themeMode,
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/settings': (context) => const WatermarkSettingsScreen(),
        '/preview': (context) => const PreviewScreen(),
        '/result': (context) => const ResultScreen(),
        '/premium': (context) => const PremiumScreen(),
      },
    );
  }
}
