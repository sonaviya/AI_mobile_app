import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import '../../../../../../component_library/colors/app_colors.dart';
import '../../../../../../component_library/custom_widgets/custom_text_field/custom_text.dart';
import '../../../../../../component_library/custom_widgets/image_components/image_display_widget.dart';

class BuildIntegrationResourcesGridItem extends StatelessWidget {
  final String? title;
  final String? imagePath;
  final String? description;

  const BuildIntegrationResourcesGridItem(
      {super.key, this.description, this.imagePath, this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.1),
            blurRadius: 6,
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ImageDisplayWidget(
                imagePath: imagePath ?? "",
                type: "PNG",
                height: 110.sp,
                width: 145.sp,
              ),
            ),
            SizedBox(width: 5.sp),
            CustomText(
              title: title,
              fontSize: 13.sp,
              maxLines: 2,
              fontWeight: FontWeight.w400,
              textColor: AppColors.jobNavTextColor,
              textAlign: TextAlign.start, // Center the text
            ),

            4.hb,
            CustomText(
              title: description,
              fontSize: 16.sp,
              maxLines: 2,
              fontWeight: FontWeight.w500,
              textColor: AppColors.primaryColorTemp,
              textAlign: TextAlign.start, // Center the text
            ),
          ],
        ),
      ),
    );
  }
}
