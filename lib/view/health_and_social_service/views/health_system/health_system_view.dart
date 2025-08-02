import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/health_and_social_service/views/health_system/health_insurance_guide_details.dart';
import 'package:ir_mobile_app/view/health_and_social_service/views/health_system/health_system_Overview.dart';
import 'package:ir_mobile_app/view/quebec_information/widgets/quebec_basic_tile.dart';


class HealthSystemView extends ConsumerWidget {

  const HealthSystemView({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        16.hb,
        Align(
          alignment: Alignment.topLeft,
          child: Text(
            'Quebec’s Health Systems',
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColors.primaryColorTemp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        14.hb,
        Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: QuebecBasicTile(
            title: "Quebec Health System Overview",
            image: Images.healthSystemOverviewPng,
            description:
                "Discover Quebec health system, including the role of the Ministry of Health and Social Services.",
            onTap: () {
              Navigator.pushNamed(context, HealthSystemOverview.route);
            },
          ),
        ),
        Align(
          alignment: Alignment.topLeft,
          child: Text(
            'Health Insurance Guides',
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColors.primaryColorTemp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        16.hb,
        Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: QuebecBasicTile(
            title: "Health Insurance Guides",
            image: Images.healthSystemOverviewPng,
            description:
                "Register for the health insurance plan if you meet the eligibility conditions.",
            onTap: () {
              Navigator.pushNamed(
                  context, HealthInsuranceGuideDetailsView.route);
            },
          ),
        ),
        30.hb,
        Container(
          margin: EdgeInsets.symmetric(horizontal: 8.w),
          height: 116.w,
          decoration: BoxDecoration(
            color: AppColors.black,
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Center(
            child: Text(
              "ADS 3",
              style: TextStyle(
                fontSize: 64.sp,
                fontWeight: FontWeight.w400,
                color: AppColors.white,
              ),
            ),
          ),
        ),
        30.hb,
      ],
    );

  }

}

