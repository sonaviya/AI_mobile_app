import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

import '../../../../component_library/assets_names/images_names.dart';

class WrittenExpressionWidget extends ConsumerWidget {
  const WrittenExpressionWidget({super.key});

  static String route = "WrittenExpressionWidget";

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
            child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                color: AppColors.white,
                alignment: Alignment.center,
                height: 60.h,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    BackButtonWidget(),
                    Expanded(
                        child: Center(
                      child: Text(
                        "Task 1/5",
                        style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            color: AppColors.primaryColorTemp),
                      ),
                    ))
                  ],
                ),
              ),
              Text(
                "Write an email thanking a colleague after a meeting.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              8.hb,
              Center(
                child: Text(
                  "Must be written in 100 words text",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      color: AppColors.primaryColorTemp),
                ),
              ),
              40.hb,
              TextFormField(
                maxLines: 10,
                style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF0D1F51)),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.black.withOpacity(0.1),
                  hintText: "Write the text here...",
                  hintStyle: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: AppColors.primaryColorTemp),
                  border: OutlineInputBorder(
                    borderSide:
                        BorderSide(color: AppColors.black.withOpacity(0.15)),
                    borderRadius: BorderRadius.circular(24.r),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide:
                        BorderSide(color: AppColors.black.withOpacity(0.15)),
                    borderRadius: BorderRadius.circular(24.r),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderSide:
                        BorderSide(color: AppColors.black.withOpacity(0.15)),
                    borderRadius: BorderRadius.circular(24.r),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide:
                        BorderSide(color: AppColors.black.withOpacity(0.15)),
                    borderRadius: BorderRadius.circular(24.r),
                  ),
                ),
              ),
              10.hb,
              Spacer(),
              AppFilledButton(
                  color: Color(0xFF0D1F51),
                  textColor: AppColors.white,
                  radius: 8.r,
                  height: 40.h,
                  textSize: 12.sp,
                  onTap: () {},
                  title: "Next")
            ],
          ),
        )));
  }
}
