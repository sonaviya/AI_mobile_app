import 'package:dotted_decoration/dotted_decoration.dart';
import 'package:flutter/material.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/bottom_sheet/apply_manually_form_bottom_sheet.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/bottom_sheet/apply_with_cv_bottom_sheet.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/custom_text_field/custom_text.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/image_components/image_display_widget.dart';
import 'package:ir_mobile_app/component_library/utils/constants/constants.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/constants/size_config.dart';

import '../../../view/on_boarding/widgets/custom_button.dart';

class ApplyJobSelection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Padding(
      padding: EdgeInsets.all(pageSidePadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(),
              Padding(
                padding:  EdgeInsets.only(left: 20.sp),
                child: CustomText(
                  title: 'Apply Job',
                  fontSize: 13.sp,
                ),
              ),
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
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CustomButton(
              text: "Apply With CV",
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
                  builder: (context) => ApplyWithCVBottomSheet(),
                );
              },
              textColor: AppColors.white,
              borderColor: AppColors.textLightBlackColor1,
              backgroundColors: AppColors.textLightBlackColor1,

            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CustomButton(
              text: "Apply Manually",
              borderRadiusValue: 10,
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.white,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                  ),
                  builder: (context) => ApplyManuallyFormBottomSheet(),
                );
              },
              textColor: AppColors.black,
              borderColor: AppColors.black,
              backgroundColors: Colors.transparent,
            ),
          ),

        ],
      ),
    );
  }

  Widget _buildFileUploadSection(
      String title, String fileName, String uploadDate) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.orangeAccent),
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.all(12.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(fileName),
                  SizedBox(height: 5),
                  Text(
                    '13MB, Uploaded $uploadDate',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
              IconButton(
                onPressed: () {
                  // Handle file delete action
                },
                icon: Icon(Icons.delete, color: Colors.red),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
