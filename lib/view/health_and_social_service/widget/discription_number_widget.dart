import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../component_library/colors/app_colors.dart';


class DiscriptionNumberWidget extends StatelessWidget {

  final String title;
  final String description;
  final String imagePath;

  const DiscriptionNumberWidget({
    super.key,
    required this.title,
    required this.description,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8.r),
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.backGroundWhite,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.asset(
                imagePath,
                height: 20.h,
                width: 20.w,
              ),
              SizedBox(width: 8.w), // Spacing
              Text(
                title,
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryColorTemp,
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h), // Spacing
          Text(
            description,
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColors.primaryColorTemp.withOpacity(0.8),
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
