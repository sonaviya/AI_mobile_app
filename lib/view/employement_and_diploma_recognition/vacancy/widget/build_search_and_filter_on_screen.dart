import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import '../../../../component_library/assets_names/images_names.dart';
import '../../../../component_library/colors/app_colors.dart';
import '../../../../component_library/custom_widgets/custom_text_field/custom_text.dart';
import '../../../dashboard/widgets/search_filter_job_widget_card.dart';

class BuildSearchAndFilterOnScreen extends ConsumerWidget {
  final List list = [
    "Montreal, Quebec City",
    "On Site",
    "1 - 2 Years of Exp",
    r"$10 - 100",
    "This Week",
    "English",
  ];

  BuildSearchAndFilterOnScreen({super.key});

  static const route = 'BuildSearchAndFilterOnScreen';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                16.hb,
                _buildHeader(context),
                12.hb,
                _buildFilterList(),
                _buildJobCountText(),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  scrollDirection: Axis.vertical,
                  itemCount: 4,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding:
                          EdgeInsets.only(left: 5.sp, right: 5.sp, top: 10.sp),
                      child: const SearchAndFilterJobOfferCard(),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(
            Icons.arrow_back_ios,
            color: AppColors.jobNavTextColor,
          ),
        ),
        Expanded(
          child: SizedBox(
            height: 48.h,
            child: TextFormField(
                decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(100.r),
                borderSide:
                    BorderSide(color: AppColors.jobSearchTextColor, width: 1),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(100.r),
                borderSide:
                    BorderSide(color: AppColors.jobSearchTextColor, width: 1),
              ),
              hintText: 'Electrical Engineering',
              hintStyle: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: AppColors.black,
              ),
              prefixIcon: Padding(
                padding: EdgeInsets.all(13.w),
                child: Container(
                  height: 16.h,
                  width: 16.w,
                  decoration: BoxDecoration(
                      image: DecorationImage(
                          image: AssetImage(
                            Images.searchPng,
                          ),
                          fit: BoxFit.contain)),
                ),
              ),
            )),
          ),
        ),
      ],
    );
  }

  Widget _buildFilterList() {
    return SizedBox(
      height: 47.h, // Adjust height as needed
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: list.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 5.w),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: AppColors.backGroundFadedColor,
                borderRadius: BorderRadius.circular(30.r),
              ),
              child: Row(
                children: [
                  5.wb,
                  Text(
                    list[index],
                    style: TextStyle(
                        color: AppColors.primaryColorTemp,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400),
                  ),
                  5.wb,
                  Padding(
                    padding: EdgeInsets.all(10.sp),
                    child: Container(
                      height: 15.h,
                      width: 15.w,
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage(
                                Images.jobArrowDown,
                              ),
                              fit: BoxFit.contain)),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildJobCountText() {
    return Padding(
      padding: EdgeInsets.only(top: 10.h, bottom: 10.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomText(
              title: '13 Jobs Found',
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              textColor: AppColors.textLightBlackColor),
          CustomText(
            title: 'View All',
            fontSize: 14.sp,
            textColor: AppColors.jobSearchTextColor,
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
    );
  }
}
