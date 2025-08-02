import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/custom_text_field/custom_text.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

class OnboardingPage extends StatelessWidget {
  final String image;
  final String title;
  final String description;
  final bool showButton;

  const OnboardingPage({
    super.key,
    required this.image,
    required this.title,
    required this.description,
    this.showButton = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(30.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            flex: 5,
            child: Image.asset(image),
          ),
          Expanded(
            flex: 2,
            child: Column(
              children: [
                CustomText(
                  title: title,
                  fontSize: 24.0.sp,
                  fontWeight: FontWeight.w500,
                  textAlign: TextAlign.center,
                  textColor: AppColors.textLightBlackColor,
                ),
                10.hb,
                CustomText(
                  title: description,
                  fontSize: 12.0.sp,
                  fontWeight: FontWeight.w300,
                  textAlign: TextAlign.center,
                  textColor: const Color(0xFF0D1F51).withOpacity(0.6),
                ),
                20.hb,
                if (showButton)
                  ElevatedButton(
                    onPressed: () {
                      // Add navigation to the next screen here
                    },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      padding: EdgeInsets.symmetric(
                          horizontal: 40.0.w, vertical: 12.0.h),
                    ),
                    child: const Text("Get started"),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
