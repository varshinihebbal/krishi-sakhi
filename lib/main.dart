import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

// Screens
import 'screens/alerts_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/farm_log_screen.dart';
import 'screens/landing_screen.dart';
import 'screens/login_screen.dart';
import 'screens/voice_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/settings_screen.dart';

// Models & Widgets
import 'models/farmer.dart';
import 'widgets/advisory_card.dart';
import 'widgets/feature_card.dart';
import 'widgets/weather_widget.dart';

// Localization
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

// ...existing code...
void main() {
  runApp(const KrishiSakhiApp());
}

class KrishiSakhiApp extends StatefulWidget {
  const KrishiSakhiApp({super.key});

  @override
  State<KrishiSakhiApp> createState() => _KrishiSakhiAppState();
}

class _KrishiSakhiAppState extends State<KrishiSakhiApp> {
  Locale _locale = const Locale('en');

  void setLocale(Locale locale) {
    setState(() {
      _locale = locale;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Krishi Sakhi',
      debugShowCheckedModeBanner: false,
      locale: _locale,
      supportedLocales: const [
        Locale('en'),
        Locale('ml'),
      ],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: LandingScreen(setLocale: setLocale),
      routes: {
        '/login': (_) => const LoginScreen(),
        '/dashboard': (_) => const DashboardScreen(),
        '/profile': (_) => const ProfileScreen(),
        '/alerts': (_) => const AlertsScreen(),
        '/farm-log': (_) => const FarmLogScreen(),
        '/voice': (_) => const VoiceScreen(),
        '/settings': (_) => SettingsScreen(setLocale: setLocale),
      },
    );
  }
}
