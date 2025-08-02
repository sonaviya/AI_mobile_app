import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/custom_text_field/custom_text.dart';
import 'package:ir_mobile_app/component_library/utils/constants/size_config.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/dashboard/widgets/tag_widget.dart';

class GrowthPolesCard extends StatelessWidget {
  const GrowthPolesCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 342.w,
      // padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(
          color: AppColors.primaryColorTemp.withOpacity(0.1),
        ),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
         
          // 12.hb,
          Container(
              height: 150.h,
              // width: 310.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16.r),
                  topRight: Radius.circular(16.r),
                ),
                image: DecorationImage(image: AssetImage(Images.imageBanner),fit: BoxFit.fill)
              ),
            alignment: Alignment.bottomRight,
            child: Padding(
              padding:  EdgeInsets.only(bottom: 12.h,right: 12.w),
              child: CustomText(
                title: r'Sherbrooke',
                fontWeight: FontWeight.w900,
                textColor: AppColors.white,
                fontSize: 16.sp,
              ),
            ),
          ),
          4.hb,
          Divider(
            thickness: 0.5,
            color: AppColors.black.withOpacity(0.1),
          ),
          8.hb,
          Padding(
            padding:  EdgeInsets.symmetric(horizontal: 8.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Image.asset(
                      Images.handDollarIcon,
                      height: 24.h,
                      width: 24.w,
                    ),
                    5.wb,
                    CustomText(
                      title: r'$ 68,000',
                      fontWeight: FontWeight.w700,
                      textColor: AppColors.textLightBlackColor.withOpacity(0.8),
                      fontSize: 12.sp,
                    ),
                  ],
                ),
                Row(
                  children: [
                    Image.asset(
                      Images.homeIconImg,
                      height: 24.h,
                      width: 24.w,
                    ),
                    5.wb,
                    CustomText(
                      title: r'$487,00',
                      fontWeight: FontWeight.w700,
                      textColor: AppColors.textLightBlackColor.withOpacity(0.8),
                      fontSize: 12.sp,
                    ),
                  ],
                ),
                Row(
                  children: [
                    Image.asset(
                      Images.personIconImg,
                      height: 24.h,
                      width: 24.w,
                    ),
                    5.wb,
                    CustomText(
                      title: r'5%',
                      fontWeight: FontWeight.w700,
                      textColor: AppColors.textLightBlackColor.withOpacity(0.8),
                      fontSize: 12.sp,
                    ),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
