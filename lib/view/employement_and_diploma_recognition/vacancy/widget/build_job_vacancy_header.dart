import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../component_library/assets_names/images_names.dart';
import '../../../../component_library/colors/app_colors.dart';
import '../../../../component_library/custom_widgets/custom_text_field/custom_text.dart';
import '../labor_market/labor_market_home_screen.dart';

class BuildJobVacancyHeader extends StatelessWidget {
  const BuildJobVacancyHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Image.asset(
          Images.cancel,
          height: 24.h,
          width: 24.w,
        ),
        CustomText(
          title: "Job Vacancy",
          fontSize: 20.sp,
          textColor: AppColors.white,
          fontWeight: FontWeight.w600,
        ),
        InkWell(
          onTap: () {
            Navigator.pushNamed(context, LaborMarketHomeScreen.route);
          },
          child: Image.asset(
            Images.link,
            height: 42.h,
            width: 42.w,
          ),
        ),
      ],
    );
  }
}
