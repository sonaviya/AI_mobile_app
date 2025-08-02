import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import '../../../../component_library/assets_names/images_names.dart';
import '../../../../component_library/colors/app_colors.dart';

class BuildUploadPdfBox extends StatelessWidget {
  final String title;
  final String description;
  final Function()? uploadPdf;

  const BuildUploadPdfBox(
      {super.key,
        required this.title,
        required this.description,
        this.uploadPdf});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.introTextColor)),
        5.hb,
        InkWell(
          onTap: uploadPdf != null ? () => uploadPdf!() : null,
          child: DottedBorder(
            borderType: BorderType.RRect,
            radius: Radius.circular(12.r),
            dashPattern: const [6, 3],
            strokeWidth: 2,
            color: AppColors.primaryColor,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 20.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    Images.upload,
                    height: 30.h,
                    width: 30.w,
                  ),
                  13.hb,
                  RichText(
                    text: TextSpan(
                      text: "Click here ",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryColor,
                        fontSize: 14.sp,
                      ),
                      children: [
                        TextSpan(
                          text: "to $description",
                          style: TextStyle(
                              fontWeight: FontWeight.w400,
                              color: AppColors.black),
                        ),
                      ],
                    ),
                  ),
                  5.hb,
                  Text("Supported file: PDF (max. size 10 MB)",
                      style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.jobSearchTextColor,
                          fontWeight: FontWeight.w400)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}