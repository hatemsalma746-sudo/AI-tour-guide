import 'package:ai_tour_guide/utils/app_colors.dart';
import 'package:ai_tour_guide/utils/app_route.dart';
import 'package:ai_tour_guide/utils/screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:ai_tour_guide/widget/home_action_card.dart';
import 'package:ai_tour_guide/widget/recently_viewed_item.dart';
import 'package:ai_tour_guide/widget/featured_museum_card.dart';
class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  // static const Color backgroundColor = Color(0xffFAF7EE);
  static const Color goldColor = Color(0xffC6A15B);

  @override
  Widget build(BuildContext context) {
    var height = context.height;
    var width = context.width;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors
          .lightBackground,
      body: Container(
        decoration: isDark ? BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topLeft,
            end: Alignment.bottomRight, colors: [
              Color(0xff302D1C),
              Color(0xff191916),
              Color(0xff121212),
            ],),
        )
            : null,

        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.05,
              vertical: height * 0.015,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Hello, Nour",
                          style: TextStyle(
                            color: isDark ? AppColors.darkText : AppColors
                                .lightText,
                            fontSize: width * 0.075,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          "Discover Egyptian heritage",
                          style: TextStyle(
                            color: isDark
                                ? AppColors.darkSecondaryText
                                : AppColors.lightSecondaryText,
                            fontSize: width * 0.035,
                          ),
                        ),
                      ],
                    ),

                    // Language Button
                    OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.keyboard_arrow_down,
                        size: 18,
                      ),
                      label: Text("EN"),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: isDark ? AppColors.white : AppColors
                            .primaryColor,
                        backgroundColor: isDark
                            ? AppColors.darkCard
                            : AppColors.cardColor,
                        side: BorderSide.none,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: height * 0.035),

                // Main Actions
                Row(
                  children: [
                    Expanded(
                      child: HomeActionCard(
                        title: "Scan Artifact",
                        icon: Icons.camera_alt_outlined,
                        color: isDark ? AppColors.darkGradient1 : AppColors
                            .cardScan,
                        height: height * 0.19,
                        isDark: isDark,
                      ),
                    ),

                    SizedBox(width: width * 0.035),

                    Expanded(
                      child: HomeActionCard(
                        title: "Explore\nMuseums",
                        icon: Icons.account_balance,
                        color: isDark ? AppColors.darkCard : AppColors
                            .cardColor,
                        height: height * 0.19,
                        isDark: isDark,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: height * 0.035),

                // Recently Viewed
                Text(
                  "Recently viewed",
                  style: TextStyle(
                    color: isDark ? AppColors.darkText : AppColors.lightText,
                    fontSize: width * 0.06,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                SizedBox(height: height * 0.02),

                SizedBox(
                  height: height * 0.14,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      RecentlyViewedItem(
                        name: "Ramesses II",
                        imagePath: "assets/images/ramsses ii.jpg",
                        isDark: isDark,
                      ),
                      RecentlyViewedItem(
                        name: "Tut Mask",
                        imagePath: "assets/images/king Tut anckh amon.jpg",
                        isDark: isDark,
                      ),
                      RecentlyViewedItem(
                        name: "Nefertiti",
                        imagePath: "assets/images/nefertiti.jpg",
                        isDark: isDark,
                      ),
                      RecentlyViewedItem(
                        name: "Rosetta",
                        imagePath: "assets/images/Piedra de Rosetta (BM).jpg",
                        isDark: isDark,
                      ),
                    ],
                  ),
                ),

                SizedBox(height: height * 0.035),

                // Featured Museum
                Container(
                  width: double.infinity,
                  height: height * 0.17,
                  padding: EdgeInsets.all(width * 0.045),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    gradient: LinearGradient(
                      colors: [
                        Color(0xff287D7E),
                        Color(0xff64B3AC),
                        Color(0xffD2B875),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          "✦ Featured",
                          style: TextStyle(
                            color: AppColors.primaryColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            "Grand Egyptian Museum",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 21,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            "Giza · 4 artifacts",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(height: height * 0.025),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

