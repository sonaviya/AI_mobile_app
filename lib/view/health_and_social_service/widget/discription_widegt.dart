import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../component_library/colors/app_colors.dart';


class DiscriptionWidget extends StatelessWidget {
  final String text;

  const DiscriptionWidget({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 6.w, // Small brown dot
          height: 6.w,
          margin: EdgeInsets.only(top: 5.h, right: 6.w), // Adjust spacing
          decoration: BoxDecoration(
            color: AppColors.lightBlackColor1,
            shape: BoxShape.circle,
          ),
        ),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColors.primaryColorTemp.withOpacity(0.8),
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}
