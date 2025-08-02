import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import '../../../../component_library/assets_names/images_names.dart';
import '../../../../component_library/colors/app_colors.dart';
import 'build_search_and_filter_on_screen.dart';

class BuildSearchCompanyWidget extends ConsumerWidget {
  const BuildSearchCompanyWidget({this.title, super.key});

  final String? title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            24.hb,
            // Text(
            //   "Job title, keywords, or compagny",
            //   style: TextStyle(
            //     fontSize: 12.sp,
            //     fontWeight: FontWeight.w600,
            //     color: AppColors.primaryColorTemp,
            //   ),
            // ),
            16.hb,
            Row(
              children: [
                InkWell(onTap: (){
                  Navigator.pop(context);
                },
                    child: Icon(Icons.arrow_back_ios,color:AppColors.jobNavTextColor ,)),
                // Expanded(
                //   child: SizedBox(
                //     height: 48.h,
                //     child: const SearchBarWidget(
                //       hintText: 'Search job here...',
                //
                //       mainAxisAlignment: MainAxisAlignment.start,
                //     ),
                //   ),
                // ),
                Expanded(
                  child: SizedBox(
                    height: 48.h,
                    child: TextFormField(
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(100.r),
                            borderSide: BorderSide(
                                color: AppColors.jobSearchTextColor, width: 1),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(100.r),
                            borderSide: BorderSide(
                                color: AppColors.jobSearchTextColor, width: 1),
                          ),
                          hintText: 'Search job here...',
                          hintStyle: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            color: AppColors.black,
                          ),
                          prefixIcon: Padding(
                            padding: EdgeInsets. all(13.w),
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
            ),
            12.hb,
            Column(
              children: [
                Row(
                  children: [
                    Text(
                      "Recent searches",
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.introTextColor,
                    //    decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
                12.hb,
              ],
            ),
            Expanded(
              child: Builder(builder: (context) {
                // final cities = ref.watch(citiesProvider);
                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: List.generate(
                      1,
                      (index) {
                        return InkWell(
                          onTap: () {
                            Navigator.pushReplacementNamed(context, BuildSearchAndFilterOnScreen.route);
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(vertical: 10.h),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Machinist",
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.introTextColor,
                                    letterSpacing: 0.6,
                                  ),
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          '43new',
                                          style: TextStyle(
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.navyBlue,
                                          ),
                                        ),
                                        Text(
                                          ' in Montréal, QC',
                                          style: TextStyle(
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w400,
                                            color: AppColors.jobNavTextColor

                                          ),
                                        ),
                                      ],
                                    ),
                                    Container(height: 24.h,width: 24.w,
                                      decoration: BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage(
                                             Images.jobCancel,
                                        ),
                                      ),
                                    ))
                                    // Icon(
                                    //   Icons.close,
                                    //   size: 16.w,
                                    // )
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                );
              }),
            ),
            // AppFilledButton(
            //   onTap: () {
            //     Navigator.pop(context);
            //   },
            //   title: "Search",
            //   height: 32.h,
            //   radius: 8.r,
            //   textSize: 12.sp,
            // ),
            16.hb,
          ],
        ));
  }
}
