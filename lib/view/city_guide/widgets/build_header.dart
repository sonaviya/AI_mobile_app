import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import '../../../component_library/colors/app_colors.dart';

class BuildHeader extends StatelessWidget {
  const BuildHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 20.w,
          ),
        ),
        Text(
          'City Guide',
          style: TextStyle(
            fontSize: 20.sp,
            color: AppColors.primaryColorTemp,
            fontWeight: FontWeight.w500,
          ),
        ),
        20.wb,
      ],
    );
  }
}
