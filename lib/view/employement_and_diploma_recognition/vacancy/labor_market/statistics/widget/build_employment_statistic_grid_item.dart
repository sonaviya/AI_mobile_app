import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../component_library/colors/app_colors.dart';
import '../../../../../../component_library/custom_widgets/custom_text_field/custom_text.dart';
import '../../../../../../component_library/custom_widgets/image_components/image_display_widget.dart';

class BuildEmploymentStatisticGridItem extends StatelessWidget {
  final String? title;
  final String? imagePath;
  final String? description;
  final String? prices;
  final String? imageBackground;

  const BuildEmploymentStatisticGridItem(
      {super.key,
      this.description,
      this.imageBackground,
      this.imagePath,
      this.prices,
      this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        image: DecorationImage(
          image: AssetImage(imageBackground!),
          fit: BoxFit.cover,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(14.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ImageDisplayWidget(
                  imagePath: imagePath ?? "",
                  type: "PNG",
                  height: 35.sp,
                  width: 35.sp,
                ),
                SizedBox(width: 5.sp),
                Expanded(
                  child: CustomText(
                    title: title,
                    fontSize: 14.sp,
                    maxLines: 2,
                    fontWeight: FontWeight.w500,
                    textColor: AppColors.jobNavTextColor,
                    textAlign: TextAlign.start, // Center the text
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.sp),
            CustomText(
              title: prices,
              fontSize: 24.sp,
              maxLines: 2,
              fontWeight: FontWeight.w700,
              textColor: AppColors.primaryColorTemp,
              textAlign: TextAlign.start, // Center the text
            ),
            SizedBox(height: 10.sp),
            CustomText(
              title: description,
              fontSize: 14.sp,
              maxLines: 2,
              fontWeight: FontWeight.normal,
              textColor: AppColors.primaryColorTemp,
              textAlign: TextAlign.start, // Center the text
            ),
          ],
        ),
      ),
    );
  }
}
