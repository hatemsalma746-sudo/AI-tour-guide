
import 'package:ai_tour_guide/utils/app_colors.dart';
import 'package:ai_tour_guide/utils/app_images.dart';
import 'package:ai_tour_guide/utils/app_route.dart';
import 'package:ai_tour_guide/utils/screen_utils.dart';
import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = context.height;
    var width = context.width;

    final isDark =
        Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Different background for Light and Dark Mode
          Image.asset(
            isDark
                ? AppImages.welcomeScreen
                : AppImages.lightWelcomePhoto,
            fit: BoxFit.cover,
          ),

          Container(
            color: Colors.black.withValues(
              alpha: isDark ? 0.25 : 0.2,
            ),
          ),

          SafeArea(
            child: Stack(
              children: [
                // Welcome Text
                Positioned(
                  top: 20,
                  left: 14,
                  right: 14,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "WELCOME",
                        style: TextStyle(
                          color: Color(0xFFBA8E63),
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),

                      SizedBox(height: height * 0.01),

                      Text(
                        'Ancient\nEgypt,\nAlive Again',
                        style: const TextStyle(
                          color: Color(0xFFD6D0E2),
                          fontSize: 55,
                          height: 1.0,
                          fontFamily: 'serif',
                          fontWeight: FontWeight.normal,
                          decoration: TextDecoration.none,
                        ),
                      ),

                      SizedBox(height: height * 0.01),

                      Text(
                        "point your camera at any artifact\nand hear its story",
                        style: TextStyle(
                          fontSize: 16,
                          height: height * 0.0015,
                          color: isDark
                              ? AppColors.darkSecondaryText
                              : const Color(0xFFD6D0E2),
                        ),
                      ),
                    ],
                  ),
                ),

                // Bottom Buttons
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                      0,
                      0,
                      0,
                      4,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Get Started
                        SizedBox(
                          width: width * 0.8,
                          height: height * 0.06,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pushReplacementNamed(
                                context,
                                AppRoute.homeScreen,
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: isDark
                                  ? AppColors.darkSecondaryText
                                  : AppColors.lightText,
                              foregroundColor: isDark
                                  ? AppColors.darkBackground
                                  : AppColors.lightBackground,
                              shape: const StadiumBorder(),
                              elevation: 0,
                            ),
                            child: const Text(
                              'Get Started',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),

                        SizedBox(height: height * 0.021),

                        // Login / Sign Up
                        SizedBox(
                          width: width * 0.8,
                          height: height * 0.06,
                          child: OutlinedButton(
                            onPressed: () {
                              Navigator.pushNamed(
                                context,
                                AppRoute.loginScreen,
                              );
                            },
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.black,
                              side: BorderSide(
                                color: isDark
                                    ? AppColors.darkBorder
                                    : AppColors.white,
                              ),
                              shape: const StadiumBorder(),
                            ),
                            child: Text(
                              "Log in/Sign up",
                              style: TextStyle(
                                color: isDark
                                    ? AppColors.darkBorder
                                    : AppColors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
