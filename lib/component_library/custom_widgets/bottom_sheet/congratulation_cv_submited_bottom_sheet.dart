import 'package:dotted_decoration/dotted_decoration.dart';
import 'package:flutter/material.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/bottom_sheet/apply_with_cv_bottom_sheet.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/custom_text_field/custom_text.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/image_components/image_display_widget.dart';
import 'package:ir_mobile_app/component_library/navigator_obj/navigator_obj.dart';
import 'package:ir_mobile_app/component_library/utils/constants/constants.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/constants/size_config.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/application_status.dart';

import '../../../view/on_boarding/widgets/custom_button.dart';

class CongratulationCVSubmitedBottomSheet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: EdgeInsets.all(pageSidePadding),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: ImageDisplayWidget(
                  imagePath: Images.crossIconWithCircleBorder,
                  height: 25.sp,
                  width: 25.sp,
                ),
              ),
            ],
          ),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ImageDisplayWidget(
              imagePath: Images.congratulation_upload_cv_icon,
              height: 50.sp,
              width: 50.sp,
            ),
          ],
        ),
        SizedBox(
          height: 10.sp,
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomText(
              title: 'Congratulations, your CV submitted.',
              fontSize: 12.sp,
              fontWeight: FontWeight.w300,
            ),
          ],
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomText(
              title: 'While waiting, you can monitor your application status',
              fontSize: 12.sp,
              fontWeight: FontWeight.w300,
              textColor: AppColors.fadedTextColor,
            ),
          ],
        ),
        SizedBox(
          height: 40.sp,
        ),
        Container(
          height: 80.sp,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                offset: Offset(0, -3), // Move the shadow upwards
                blurRadius:
                    6, // Adjust the blur radius for a softer or sharper shadow
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: CustomButton(
                  text: "Application Tracking",
                  borderRadiusValue: 10,
                  onPressed: () {
                    Navigator.pushNamed(context, ApplicationStatusScreen.route);

                    // Navigator.pushNamed(context, ApplicationScreen.route);
                  },
                  textColor: AppColors.white,
                  borderColor: AppColors.textLightBlackColor1,
                  backgroundColors: AppColors.textLightBlackColor1,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
