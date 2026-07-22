import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:rent_easy/l10n/app_localizations.dart';
import 'package:rent_easy/providers/app_provider.dart';
import 'package:rent_easy/core/theme.dart';
import 'package:rent_easy/core/mobile_frame_wrapper.dart';
import 'package:rent_easy/screens/shared/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AppProvider(),
      child: Consumer<AppProvider>(
        builder: (context, provider, child) {
          return MaterialApp(
            title: 'RentEasy',
            debugShowCheckedModeBanner: false,
            
            // Themes
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: provider.themeMode,
            
            // Localizations config
            locale: provider.locale,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [
              Locale('en'), // English
              Locale('hi'), // Hindi
              Locale('te'), // Telugu
              Locale('ta'), // Tamil
              Locale('ml'), // Malayalam
            ],
            
            // Root Screen
            home: const SplashScreen(),
            
            // Adaptive Device Bezel Wrapper for desktop browsers
            builder: (context, screenChild) {
              return MobileFrameWrapper(child: screenChild ?? const SizedBox());
            },
          );
        },
      ),
    );
  }
}
