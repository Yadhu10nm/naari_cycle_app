import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'localization/app_localizations.dart';
import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/main_screen.dart';
import 'screens/learn_screen.dart';
import 'screens/privacy_trust_screen.dart';
import 'services/storage_service.dart';
import 'utils/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageService.init();
  runApp(const NaariCycleApp());
}

class NaariCycleApp extends StatefulWidget {
  const NaariCycleApp({super.key});

  static NaariCycleAppState of(BuildContext context) =>
      context.findAncestorStateOfType<NaariCycleAppState>()!;

  @override
  State<NaariCycleApp> createState() => NaariCycleAppState();
}

class NaariCycleAppState extends State<NaariCycleApp> {
  Locale _locale = Locale(StorageService.getLanguageCode());

  void setLocale(Locale value) {
    setState(() {
      _locale = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Naari Cycle',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      locale: _locale,
      supportedLocales: const [
        Locale('en'),
        Locale('hi'),
        Locale('ml'),
        Locale('kn'),
      ],
      localizationsDelegates: [
        const AppLocalizationsDelegate(),
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/onboarding': (context) => const OnboardingScreen(),
        '/home': (context) => const MainScreen(),
        '/learn': (context) => const LearnScreen(),
        '/privacy': (context) => const PrivacyTrustScreen(),
      },
    );
  }
}
