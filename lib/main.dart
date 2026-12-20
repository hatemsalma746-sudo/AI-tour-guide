import 'package:ai_tour_guide/utils/app_route.dart';
import 'package:ai_tour_guide/view/create_account.dart';
import 'package:ai_tour_guide/view/home_screen.dart';
import 'package:ai_tour_guide/utils/app_language.dart';
import 'package:ai_tour_guide/view/artifact_details_screen.dart';
import 'package:ai_tour_guide/view/artifact_data.dart';
import 'package:ai_tour_guide/view/artifact_list_screen.dart';
import 'package:ai_tour_guide/view/login_screen.dart';
import 'package:ai_tour_guide/view/scan_error_screen.dart';
import 'package:ai_tour_guide/view/scan_screen.dart';
import 'package:ai_tour_guide/view/welcome_screen.dart';
import 'package:flutter/material.dart';
import 'package:ai_tour_guide/providers/Theme_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ai_tour_guide/utils/app_theme.dart';
import 'package:provider/provider.dart';
import 'package:animated_theme_switcher/animated_theme_switcher.dart'
as animated;
import 'l10n/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Read saved theme
  final prefs = await SharedPreferences.getInstance();

  final savedTheme = prefs.getString('themeMode');

  final initialTheme = savedTheme == 'dark'
      ? ThemeMode.dark
      : savedTheme == 'light'
      ? ThemeMode.light
      : ThemeMode.system;
  final systemBrightness =
      WidgetsBinding.instance.platformDispatcher.platformBrightness;

  final ThemeData initialThemeData;

  if (initialTheme == ThemeMode.system) {
    initialThemeData = systemBrightness == Brightness.dark
        ? AppTheme.darkTheme
        : AppTheme.lightTheme;
  } else {
    initialThemeData = initialTheme == ThemeMode.dark
        ? AppTheme.darkTheme
        : AppTheme.lightTheme;
  }
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(initialTheme),
      child: animated.ThemeProvider(
        initTheme: initialThemeData,
        builder: (context, themeData) {
          return MyApp(currentTheme: themeData);
        },
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  final ThemeData currentTheme;

  const MyApp({
    super.key,
    required this.currentTheme,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {

        final selectedTheme = themeProvider.themeMode;

        return ValueListenableBuilder<Locale>(
          valueListenable: appLocale,
          builder: (context, locale, _) {

            return MaterialApp(
              debugShowCheckedModeBanner: false,

              locale: locale,
              localizationsDelegates:
              AppLocalizations.localizationsDelegates,
              supportedLocales:
              AppLocalizations.supportedLocales,

              theme: currentTheme,
              builder: (context, child) {
                return animated.ThemeSwitchingArea(
                  child: child ?? const SizedBox.shrink(),
                );
              },

              initialRoute: AppRoute.welcomeScreen,

              routes: {
                AppRoute.loginScreen: (context) => LoginScreen(),
                AppRoute.welcomeScreen: (context) => WelcomeScreen(),
                AppRoute.createAccount: (context) => CreateAccount(),
                AppRoute.homeScreen: (context) => HomeScreen(),

                AppRoute.artifactsScreen: (context) =>
                    ArtifactListScreen(
                      museumId: _routeId(context) ?? mockMuseumId,
                    ),

                AppRoute.scanScreen: (context) =>
                    ScanScreen(
                      museumId: _routeId(context) ?? mockMuseumId,
                    ),

                AppRoute.scanErrorScreen: (context) =>
                    ScanErrorScreen(
                      museumId: _routeId(context) ?? mockMuseumId,
                    ),

                AppRoute.artifactDetailsScreen: (context) =>
                    ArtifactDetailsScreen(
                      artifact: artifactForId(
                        ModalRoute.of(context)?.settings.arguments,
                      ),
                    ),
              },
            );
          },
        );
      },
    );
  }

}

String? _routeId(BuildContext context) {
  final argument = ModalRoute.of(context)?.settings.arguments;
  return argument is String ? argument : null;
}