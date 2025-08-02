import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/custom_text_field/custom_text_form_field.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/networking_and_community/widgets/professional_contact_categories.dart';
import 'package:ir_mobile_app/view/networking_and_community/widgets/user_profile_card.dart';

class ProfessionalContactView extends StatelessWidget {
  const ProfessionalContactView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Text(
            "What you’re looking for?",
            style: TextStyle(
              color: AppColors.primaryColor,
              fontWeight: FontWeight.w600,
              fontSize: 12.sp,
            ),
          ),
        ),
        12.hb,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            children: [
              Expanded(
                child: CustomTextFormField(
                  validator: (v) {},
                  hintText: 'Search',
                  fillColor: AppColors.white,
                  radius: 100,
                  enabledBorderColor: AppColors.borderGrey,
                  focusedBorderColor: AppColors.borderGrey,
                  textAlign: TextAlign.start,
                  hintTextStyle: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.hintGrey,
                  ),
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(16.r),
                    child: Image.asset(
                      Images.searchIcon,
                      height: 12.r,
                    ),
                  ),
                  contentPadding: EdgeInsets.only(
                    left: 16.w,
                    right: 16.w,
                    bottom: 21.h,
                  ),
                ),
              ),
              8.wb,
              Image.asset(
                Images.filterIconWithRoundContainer,
                height: 46.r,
                width: 46.r,
              )
            ],
          ),
        ),
        18.hb,
        const ProfessionalContactCategories(),
        16.hb,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: const UserProfileCard(),
        ),
        16.hb,
      ],
    );
  }
}
