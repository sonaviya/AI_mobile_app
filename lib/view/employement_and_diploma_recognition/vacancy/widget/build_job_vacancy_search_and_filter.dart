import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../component_library/assets_names/images_names.dart';
import '../../../../component_library/colors/app_colors.dart';
import '../../../../component_library/custom_widgets/custom_text_field/custom_text.dart';
import 'build_job_filter_widget.dart';
import 'build_search_company_widget.dart';

class BuildJobVacancySearchAndFilter extends StatelessWidget {
  const BuildJobVacancySearchAndFilter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50.sp,
      decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(30.r),
          border: Border.all(color: const Color(0xFFC8C8C9))),
      child: InkWell(
        onTap: () {
          showModalBottomSheet(
            context: context,
            scrollControlDisabledMaxHeightRatio: 0.9,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16.r),
                topRight: Radius.circular(16.r),
              ),
            ),
            builder: (context) {
              return const BuildSearchCompanyWidget();
            },
          );
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                children: [
                  Padding(
                    padding: EdgeInsets.all(14.w),
                    child: Image.asset(
                      Images.searchIconImg,
                    ),
                  ),
                  CustomText(
                    title: 'Search job here...',
                    fontSize: 16.sp,
                    textColor: AppColors.textLightBlackColor.withOpacity(0.6),
                    fontWeight: FontWeight.w400,
                  ),
                ],
              ),
            ),
            InkWell(
              onTap: () {
                showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.vertical(top: Radius.circular(20.r)),
                    ),
                    builder: (context) {
                      return const BuildJobFilterWidget();
                    });
              },
              child: SizedBox(
                height: 50.sp,
                width: 50.sp,
                child: Padding(
                  padding: EdgeInsets.all(12.w),
                  child: Image.asset(
                    Images.filter,
                    height: 20.h,
                    width: 20.w,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
