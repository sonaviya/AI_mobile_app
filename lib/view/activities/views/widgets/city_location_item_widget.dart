import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';

class CityLocationItemWidget extends StatelessWidget {
  final String imageUrl;
  final String descriptionImageUrl;
  final String cityName;
  final String transportation;

  const CityLocationItemWidget({
    super.key,
    required this.descriptionImageUrl,
    required this.imageUrl,
    required this.cityName,
    required this.transportation,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h), // Responsive vertical padding
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Circular Image
          ClipRRect(
            borderRadius: BorderRadius.circular(50.r), // Responsive border radius
            child: Image.asset(
              imageUrl,
              width: 68.w,  // Responsive width
              height: 68.h, // Responsive height
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 12.w), // Responsive spacing

          // Text Section
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  cityName,
                  style: TextStyle(
                    color: AppColors.introTextColor,
                    fontSize: 16.sp, // Responsive font size
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 4.h), // Responsive spacing
                Row(
                  children: [
                    Image.asset(
                      descriptionImageUrl,
                      width: 16.w,  // Responsive width
                      height: 16.h, // Responsive height
                      fit: BoxFit.cover,
                    ),
                    SizedBox(width: 4.w), // Responsive spacing
                    Text(
                      transportation,
                      style: TextStyle(
                        color: AppColors.lightBlackColor1,
                        fontSize: 14.sp, // Responsive font size
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
