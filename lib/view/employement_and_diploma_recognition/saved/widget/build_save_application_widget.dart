import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import '../../../../component_library/assets_names/images_names.dart';
import '../../../../component_library/colors/app_colors.dart';
import '../../../../component_library/custom_widgets/app_filled_button.dart';
import '../../../../component_library/custom_widgets/app_outlined_button.dart';

class BuildSaveApplicationWidget extends StatefulWidget {
  final VoidCallback onIndicate;

  const BuildSaveApplicationWidget({super.key, required this.onIndicate});

  @override
  State<BuildSaveApplicationWidget> createState() =>
      _BuildSaveApplicationWidgetState();
}

class _BuildSaveApplicationWidgetState
    extends State<BuildSaveApplicationWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 48.0.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              24.hb,
              Image.asset(
                Images.tickCircleImg,
                height: 40.h,
                width: 40.w,
              ),
              16.hb,
              Text(
                'Indicate that you have applied',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 18.sp,
                  color: AppColors.primaryColorTemp,
                ),
              ),
              12.hb,
              Text(
                'Are you sure you want to indicate that you have applied for this job ?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 14.sp,
                  color: AppColors.primaryColorTemp,
                ),
              ),
            ],
          ),
        ),
        40.hb,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: AppOutlinedButton(
                  height: 43.sp,
                  color: AppColors.primaryColor,
                  radius: 100.r,
                  onTap: () {
                    Navigator.pop(context);
                  },
                  title: "Cancel",
                  textSize: 14.sp,
                ),
              ),
              8.wb,
              Expanded(
                child: AppFilledButton(
                  height: 50.sp,
                  radius: 100.r,
                  onTap: () {
                    widget.onIndicate(); // Call function to change icon
                    Navigator.pop(context);
                  },
                  title: "Yes, Indicate",
                  textSize: 14.sp,
                ),
              ),
            ],
          ),
        ),
        24.hb,
      ],
    );
  }
}
