import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

import '../../../../../component_library/colors/app_colors.dart';

class BuildErrorView extends StatelessWidget {
  final String err; // ✅ Make it final
  final String stack; // ✅ Make it final

  const BuildErrorView({super.key, required this.stack, required this.err});

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Column(
      children: [
        30.hb,
        Text(
          err.toString(),
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w400,
            color: AppColors.textLightBlackColor,
          ),
        ),
      ],
    ));
  }
}
