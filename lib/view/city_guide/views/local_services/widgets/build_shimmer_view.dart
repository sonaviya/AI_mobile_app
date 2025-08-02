import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../../component_library/colors/app_colors.dart';

class BuildShimmerView extends StatelessWidget {
  const BuildShimmerView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        30.hb,
        Shimmer.fromColors(
          baseColor: Colors.grey.shade100,
          highlightColor: Colors.grey.shade300,
          child: Column(
            children: [
              ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                itemCount: 2,
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.only(bottom: 12.h),
                    padding: EdgeInsets.all(14.r),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColors.black,
                      ),
                      borderRadius: BorderRadius.circular(21.r),
                    ),
                    child: Column(
                      children: [
                        Container(
                          height: 180.h,
                          decoration: BoxDecoration(
                            color: AppColors.darkGrey,
                            borderRadius: BorderRadius.circular(21.r),
                          ),
                          width: double.infinity,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(21.r),
                          ),
                        ),
                        16.hb,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  width: 300.w,
                                  height: 10.h,
                                  decoration: BoxDecoration(
                                    color: AppColors.darkGrey,
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                ),
                              ],
                            ),
                            18.hb,
                            Row(
                              children: [
                                Container(
                                  width: 100.w,
                                  height: 10.h,
                                  decoration: BoxDecoration(
                                    color: AppColors.darkGrey,
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                ),
                                4.wb,
                              ],
                            ),
                            18.hb,
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 300.w,
                                  height: 10.h,
                                  decoration: BoxDecoration(
                                    color: AppColors.darkGrey,
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                        24.hb,
                      ],
                    ),
                  );
                },
              )
            ],
          ),
        ),
      ],
    );
  }
}
