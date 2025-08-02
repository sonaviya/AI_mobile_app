import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/support/widgets/custom_text_field_with_label.dart';

import '../../../component_library/assets_names/images_names.dart';
import '../../../component_library/colors/app_colors.dart';
import '../../../component_library/custom_widgets/custom_text_field/custom_text.dart';
import '../../../component_library/custom_widgets/image_components/image_display_widget.dart';
import '../../../component_library/utils/constants/constants.dart';

class StayAnonymousTab extends StatelessWidget {
  const StayAnonymousTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      child: Padding(
        padding: EdgeInsets.all(pageSidePadding),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CustomTextFormFieldWithLabel(
              label: 'Abuse Descriptions',
              hintText: 'Describe your abuse experienced here...',
              isRequired: true,
              maxLines: 5,
            ),
            const CustomTextFormFieldWithLabel(
              label: 'Address',
              hintText: 'Add your address here...',
              isRequired: true,
            ),
            CustomTextFormFieldWithLabel(
              label: 'Proof (optional)',
              prefixIcon: Padding(
                padding: const EdgeInsets.all(5),
                child: ImageDisplayWidget(
                  imagePath: Images.file_upload,
                  width: 2,
                  height: 2,
                ),
              ),
              hintText: 'upload proof of abuse here...',
              isRequired: false,
            ),
            CustomText(
              title: "Vocal Message",
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              textColor: AppColors.textLightBlackColor,
            ),
            8.hb,
            Container(
              height: 50.h,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30.r),
                  color: const Color(0xFF001E75)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    Images.voice_record,
                    width: 20.w,
                    height: 20.h,
                    color: Colors.white,
                  ),
                  6.hb,
                  CustomText(
                    title: "Start record your voice here",
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    textColor: AppColors.white,
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
