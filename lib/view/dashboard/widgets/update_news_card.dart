import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/custom_text_field/custom_text.dart';
import 'package:ir_mobile_app/component_library/utils/constants/size_config.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/dashboard/widgets/tag_widget.dart';

class UpdateNewsCard extends StatelessWidget {
  const UpdateNewsCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: 342.w,
          height: 140.h,
          padding: EdgeInsets.only(left: 40.w,top: 20.h,bottom: 5.h),
          decoration: BoxDecoration(
            border: Border.all(
              color: AppColors.textLightBlackColor.withOpacity(0.1),
            ),
            borderRadius: BorderRadius.circular(16.r),
            color: AppColors.textLightBlackColor1,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomText(
                title: 'Find the right way in immigration',
                fontWeight: FontWeight.w700,
                textColor: AppColors.white,
                fontSize: 12.sp,
              ),
              8.hb,
              CustomText(
                title:
                    'As Quebec continues to be a beacon of\nopportunity for skilled workers and\nimmigrants',
                fontWeight: FontWeight.w400,
                textColor: AppColors.white.withOpacity(0.7),
                fontSize: 12.sp,
              ),
              8.hb,
              Padding(
                padding:  EdgeInsets.only(right: 40.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Image.asset(Images.bookIconImg, height: 10.h, width: 10.w),
                    CustomText(
                      title: '1 min',
                      fontWeight: FontWeight.w400,
                      textColor: AppColors.white,
                      fontSize: 7.sp,
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: Container(
            width: 80.w,
            height: 70.h,
              child: Padding(
                padding:  EdgeInsets.only(right: 30.sp,top: 20.sp),
                child: Image.asset(Images.bgImage),
              )),
        ),
      ],
    );
  }
}
