import 'package:ai_tour_guide/utils/app_colors.dart';
import 'package:ai_tour_guide/utils/app_route.dart';
import 'package:ai_tour_guide/view/tabs/explore_tab/explore_tab.dart';
import 'package:ai_tour_guide/view/tabs/history_tab/history_tab.dart';
import 'package:ai_tour_guide/view/tabs/home_tab/home_tab.dart';
import 'package:ai_tour_guide/view/tabs/profile_tab/profile_tab.dart';
import 'package:ai_tour_guide/widget/custombottomnavigationbar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:animated_theme_switcher/animated_theme_switcher.dart'
as animated;
import 'package:flutter/services.dart';

import '../utils/app_theme.dart';

import '../providers/Theme_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex=0;
  List <Widget>tabsList=[
    HomeTab(),ExploreTab(),HistoryTab(),ProfileTab()
  ];
  @override
  Widget build(BuildContext context) {
    final isDark1 = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      extendBodyBehindAppBar: true,
         appBar: AppBar(
           backgroundColor: AppColors.transparent,
           elevation: 0,
           scrolledUnderElevation: 0,
           surfaceTintColor: AppColors.transparent,
           systemOverlayStyle: SystemUiOverlayStyle(
             statusBarColor: AppColors.transparent,
             statusBarIconBrightness: isDark1?Brightness.light:Brightness.dark,
             statusBarBrightness:  isDark1?Brightness.light:Brightness.dark,
           ),
           actions: [
             animated.ThemeSwitcher.withTheme(
               clipper: const animated.ThemeSwitcherCircleClipper(),
               builder: (context, switcher, theme) {
                 final isDark = theme.brightness == Brightness.dark;

                 return IconButton(
                   onPressed: () async {
                     final newMode = isDark
                         ? ThemeMode.light
                         : ThemeMode.dark;

                     switcher.changeTheme(
                       theme: isDark
                           ? AppTheme.lightTheme
                           : AppTheme.darkTheme,
                       isReversed: !isDark,
                     );

                     await context
                         .read<ThemeProvider>()
                         .changeTheme(newMode);
                   },
                   icon: Icon(
                     isDark ? Icons.light_mode : Icons.dark_mode,
                   ),
                 );
               },
             ),
           ],
        ),
    body:
    tabsList[selectedIndex],
      bottomNavigationBar:CustomBottomNavigationBar(
      selectedIndex: selectedIndex,
      onTap: (index) {
        setState(() {
          selectedIndex = index;
        });
      },
      icons: [
        Icons.home_filled,
        Icons.explore,
        Icons.history_toggle_off,
        Icons.person,
      ],
      labels: [
        'Home',
        'Explore',
        'History',
        'Profile',
      ],
    ),
    );
  }
}
