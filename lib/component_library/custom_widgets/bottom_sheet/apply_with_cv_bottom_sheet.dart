import 'package:dotted_decoration/dotted_decoration.dart';
import 'package:flutter/material.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/custom_text_field/custom_text.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/image_components/image_display_widget.dart';
import 'package:ir_mobile_app/component_library/utils/constants/constants.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../view/on_boarding/widgets/custom_button.dart';
import 'congratulation_cv_submited_bottom_sheet.dart';

class ApplyWithCVBottomSheet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(pageSidePadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              InkWell(
                onTap: (){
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
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ImageDisplayWidget(
                imagePath: Images.cv_upload,
                height: 30.sp,
                width: 30.sp,
              ),
            ],
          ),
          CustomText(
            title: 'Resume',
            textColor: AppColors.textLightBlackColor2,
            fontWeight: FontWeight.w500,
          ),
          SizedBox(height: 10.sp,),
          Container(
            height: 120.sp,
            width: double.infinity,
            decoration: DottedDecoration(
                color: AppColors.textLightBlackColor1,
                shape: Shape.box,
              borderRadius: BorderRadius.circular(10)
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomText(title: 'Upload your CV here',fontSize: 13.sp,),
              ],
            ),
          ),

          SizedBox(height: 10.sp,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(
                title: 'Supported file: pdf ',
                textColor: AppColors.textLightBlackColor2,
                fontWeight: FontWeight.w300,
                fontSize: 12.sp,
              ),
              CustomText(
                title: 'Maximum size: 100MB',
                textColor: AppColors.textLightBlackColor2,
                fontWeight: FontWeight.w300,
                fontSize: 12.sp,
              ),
            ],
          ),
          SizedBox(height: 10.sp,),
          CustomText(
            title: 'Motivation Letter',
            textColor: AppColors.textLightBlackColor2,
            fontWeight: FontWeight.w500,
          ),
          SizedBox(height: 10.sp,),
          Container(
            height: 120.sp,
            width: double.infinity,
            decoration: DottedDecoration(
                color: AppColors.textLightBlackColor1,
                shape: Shape.box,
                borderRadius: BorderRadius.circular(10)
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomText(title: 'Upload Motivation Letter here',fontSize: 13.sp,),
              ],
            ),
          ),
          SizedBox(height: 10.sp,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(
                title: 'Supported file: pdf ',
                textColor: AppColors.textLightBlackColor2,
                fontWeight: FontWeight.w300,
                fontSize: 12.sp,
              ),
              CustomText(
                title: 'Maximum size: 100MB',
                textColor: AppColors.textLightBlackColor2,
                fontWeight: FontWeight.w300,
                fontSize: 12.sp,
              ),
            ],
          ),
          Container(
            height: 80.sp,
            width: double.infinity,
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CustomButton(
                    text: "Submit Application",
                    borderRadiusValue: 10,
                    onPressed: () {

                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(20),
                          ),
                        ),
                        builder: (context) => CongratulationCVSubmitedBottomSheet(),
                      );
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
      ),
    );
  }


}
