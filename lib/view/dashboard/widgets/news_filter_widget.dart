import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

import '../../../component_library/assets_names/images_names.dart';
import '../../../component_library/custom_widgets/custom_text_field/custom_text.dart';

class NewsFilterWidget extends StatefulWidget {
  const NewsFilterWidget({super.key});

  @override
  State<NewsFilterWidget> createState() => _NewsFilterWidgetState();
}

class _NewsFilterWidgetState extends State<NewsFilterWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.r),
          topRight: Radius.circular(16.r),
        ),
      ),
      height: 315.h,
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(
                  title: "Filter",
                  fontWeight: FontWeight.w700,
                  textColor: const Color(0xFF041E2F),
                  fontSize: 22.sp,
                ),
                Container(
                  height: 30.h,
                  width: 80.w,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    border: Border.all(color: const Color(0xFF041E2F)),
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8.0.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset(Images.deleteOutlineImg,
                            height: 12.h, width: 12.w),
                        8.wb,
                        CustomText(
                          title: "Resets",
                          fontWeight: FontWeight.w600,
                          textColor: const Color(0xFF041E2F),
                          fontSize: 12.sp,
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
            24.hb,
            CustomText(
              title: "Sort By",
              fontWeight: FontWeight.w600,
              textColor: const Color(0xFF041E2F),
              fontSize: 14.sp,
            ),
            16.hb,
            Expanded(
              child: Wrap(
                spacing: 8.0,
                runSpacing: 8.0,
                children: [
                  _filterChip('Recommended', true),
                  _filterChip('Latest', false),
                  _filterChip('Most Viewed', false),
                  _filterChip('Channel', false),
                  _filterChip('Following', false),
                ],
              ),
            ),
            AppFilledButton(
                height: 48.h, onTap: () {}, title: "SAVE", textSize: 16.sp),
          ],
        ),
      ),
    );
  }

  Widget _filterChip(String label, bool isSelected) {
    return FilterChip(
      showCheckmark: false,
      label: Text(
        label,
        style: TextStyle(fontSize: 12.sp),
      ),
      selected: isSelected,
      onSelected: (selected) {},
      backgroundColor: Colors.white,
      selectedColor: const Color(0xFF041E2F),
      labelStyle:
          TextStyle(color: isSelected ? Colors.white : const Color(0xFF041E2F)),
    );
  }
}
