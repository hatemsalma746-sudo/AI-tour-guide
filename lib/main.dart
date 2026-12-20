import 'package:ai_tour_guide/utils/app_route.dart';
import 'package:ai_tour_guide/utils/app_language.dart';
import 'package:ai_tour_guide/view/create_account.dart';
import 'package:ai_tour_guide/view/home_screen.dart';
import 'package:ai_tour_guide/view/artifact_details_screen.dart';
import 'package:ai_tour_guide/view/artifact_data.dart';
import 'package:ai_tour_guide/view/artifact_list_screen.dart';
import 'package:ai_tour_guide/view/artifact_location_screen.dart';
import 'package:ai_tour_guide/view/ask_bast_screen.dart';
import 'package:ai_tour_guide/view/related_artifacts_screen.dart';
import 'package:ai_tour_guide/view/ai_reconstruction_screen.dart';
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
    return ValueListenableBuilder<Locale>(
      valueListenable: appLocale,
      builder: (context, locale, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,

          // Smooth scrolling
          scrollBehavior: const _SmoothScrollBehavior(),

          // Preserve your Light and Dark themes
          theme: currentTheme.copyWith(
            canvasColor: currentTheme.brightness == Brightness.dark
                ? const Color(0xff111110)
                : currentTheme.scaffoldBackgroundColor,

            textSelectionTheme: const TextSelectionThemeData(
              cursorColor: Color(0xffc49b50),
              selectionColor: Color(0x66c49b50),
              selectionHandleColor: Color(0xffc49b50),
            ),

            // Smooth page transitions
            pageTransitionsTheme: const PageTransitionsTheme(
              builders: {
                TargetPlatform.android:
                    _SoftFadePageTransitionsBuilder(),
                TargetPlatform.iOS:
                    _SoftFadePageTransitionsBuilder(),
                TargetPlatform.macOS:
                    _SoftFadePageTransitionsBuilder(),
                TargetPlatform.windows:
                    _SoftFadePageTransitionsBuilder(),
                TargetPlatform.linux:
                    _SoftFadePageTransitionsBuilder(),
                TargetPlatform.fuchsia:
                    _SoftFadePageTransitionsBuilder(),
              },
            ),
          ),

          // Localization
          locale: locale,
          localizationsDelegates:
              AppLocalizations.localizationsDelegates,
          supportedLocales:
              AppLocalizations.supportedLocales,

          // Animated theme switching
          builder: (context, child) {
            return animated.ThemeSwitchingArea(
              child: child ?? const SizedBox.shrink(),
            );
          },

          initialRoute: AppRoute.welcomeScreen,

          // All application routes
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

            AppRoute.relatedArtifactsScreen: (context) =>
                RelatedArtifactsScreen(
                  artifact: artifactForId(
                    ModalRoute.of(context)?.settings.arguments,
                  ),
                ),

            AppRoute.artifactLocationScreen: (context) =>
                ArtifactLocationScreen(
                  artifact: artifactForId(
                    ModalRoute.of(context)?.settings.arguments,
                  ),
                ),

            AppRoute.askBastScreen: (context) =>
                AskBastScreen(
                  artifact: artifactForId(
                    ModalRoute.of(context)?.settings.arguments,
                  ),
                ),

            AppRoute.aiReconstructionScreen: (context) =>
                AiReconstructionScreen(
                  artifact: artifactForId(
                    ModalRoute.of(context)?.settings.arguments,
                  ),
                ),
          },
        );
      },
    );
  }
}

// Smooth page transitions
class _SoftFadePageTransitionsBuilder
    extends PageTransitionsBuilder {
  const _SoftFadePageTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final curvedAnimation = CurvedAnimation(
      parent: animation,
      curve: Curves.easeInOutCubic,
    );

    final slideAnimation = Tween<Offset>(
      begin: const Offset(0.012, 0),
      end: Offset.zero,
    ).animate(curvedAnimation);

    return FadeTransition(
      opacity: curvedAnimation,
      child: SlideTransition(
        position: slideAnimation,
        child: child,
      ),
    );
  }
}

// Smooth scrolling
class _SmoothScrollBehavior extends MaterialScrollBehavior {
  const _SmoothScrollBehavior();

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) =>
      const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      );
}

// Route argument helper
String? _routeId(BuildContext context) {
  final argument = ModalRoute.of(context)?.settings.arguments;
  return argument is String ? argument : null;
}
