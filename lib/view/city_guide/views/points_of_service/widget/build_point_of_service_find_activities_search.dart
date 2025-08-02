import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../component_library/assets_names/images_names.dart';
import '../../../../../component_library/colors/app_colors.dart';
import '../../../../../providers/city_guide/point_of_interest/point_of_interest_provider.dart';


class BuildPointOfServiceFindActivitiesSearch extends ConsumerWidget {
  const BuildPointOfServiceFindActivitiesSearch({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SizedBox(
      child: TextFormField(
        onFieldSubmitted: (value) {
          ref.read(searchKeywordProvider.notifier).state = value;
        },
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30.r),
            borderSide: const BorderSide(color: Color(0xFFC8C8C9)),
          ),
          contentPadding: EdgeInsets.all(8.w),
          prefixIcon: Padding(
            padding: EdgeInsets.all(12.w),
            child: Image.asset(
              Images.searchIconImg,
              height: 12.h,
              width: 12.w,
            ),
          ),
          hintText: "Find activities",
          filled: true,
          fillColor: AppColors.white,
          hintStyle: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryColorTemp.withOpacity(0.6),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30.r),
            borderSide: const BorderSide(color: Color(0xFFC8C8C9)),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30.r),
            borderSide: const BorderSide(color: Color(0xFFC8C8C9)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30.r),
            borderSide: const BorderSide(color: Color(0xFFC8C8C9)),
          ),
        ),
      ),
    );
  }
}
