import 'package:ai_tour_guide/utils/app_colors.dart';
import 'package:ai_tour_guide/utils/screen_utils.dart';
import 'package:flutter/material.dart';

class RecentlyViewedItem extends StatelessWidget {
  final String name;
  final String imagePath;
  final bool isDark;

  const RecentlyViewedItem({
    super.key,
    required this.name,
    required this.imagePath,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    var width=context.width;
    var height=context.height;
    return Padding(
      padding: EdgeInsets.only(right: 12),
      child: Column(
        children: [
          Expanded(
            child: Container(
              width: width*0.2,
              height: height*0.15,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(17),
                border: Border.all(
                  color: Color(0xffC6A15B).withValues(alpha: 0.4),
                ),
              ),
              clipBehavior: Clip.antiAlias,
              child: Image.asset(imagePath,fit: BoxFit.fill,
              errorBuilder: (context,error,StackTrace){
                return Icon(Icons.image_not_supported_outlined);
              },),
            ),
          ),
          SizedBox(height: 7),
          Text(
            name,
            style: TextStyle(
              color: isDark
                  ? AppColors.darkSecondaryText
                  : AppColors.lightSecondaryText,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}
