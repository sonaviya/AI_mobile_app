import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/saved/widget/build_save_application_widget.dart';

import '../../../../component_library/assets_names/images_names.dart';
import '../../../../component_library/colors/app_colors.dart';

class SavedJobCardWidget extends ConsumerStatefulWidget {
  bool? isAppliedShortlisted;

  SavedJobCardWidget({super.key, this.isAppliedShortlisted});

  @override
  ConsumerState<SavedJobCardWidget> createState() => _SavedJobCardWidgetState();
}

class _SavedJobCardWidgetState extends ConsumerState<SavedJobCardWidget> {
  bool isSaved = false;

  void _updateSavedState() {
    setState(() {
      isSaved = true; // Change to saved when "Yes, Indicate" is tapped
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: const [
          BoxShadow(
            blurRadius: 6,
            color: Color(0xFFecebeb),
          ),
        ],
        border: Border.all(
          color: AppColors.black.withOpacity(0.1),
        ),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.isAppliedShortlisted == true)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 10.h),
              height: 45.h,
              decoration: BoxDecoration(
                color: const Color(0xFFE7FFED),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16.r),
                  topRight: Radius.circular(16.r),
                ),
              ),
              child: Row(children: [
                Image.asset(
                  Images.tickCircleGreenImg,
                  height: 24.h,
                  width: 24.w,
                ),
                6.wb,
                Text(
                  'Shortlisted',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 14.sp,
                    color: const Color(0xFF34A853),
                  ),
                ),
              ]),
            ),
          10.hb,
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Image.asset(
                      Images.appLogo,
                      height: 40.r,
                      width: 40.r,
                    ),
                    10.wb,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Industrial XYZ Inc',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16.sp,
                              color: AppColors.textLightBlackColor
                                  .withOpacity(0.8),
                            ),
                          ),
                          Text(
                            '1 hours ago',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 12.sp,
                              color: AppColors.jobSearchTextColor,
                            ),
                          )
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        // setState(() {
                        //   isSaved = !isSaved;
                        // });
                        showModalBottomSheet(
                          context: context,
                          scrollControlDisabledMaxHeightRatio: 0.5,
                          shape: const RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.vertical(top: Radius.circular(16)),
                          ),
                          isScrollControlled: true,
                          builder: (context) {
                            return BuildSaveApplicationWidget(
                              onIndicate: _updateSavedState,
                            );
                          },
                        );
                      },
                      child: Image.asset(
                        isSaved ? Images.jobSaved : Images.jobSave,
                        // Change image based on state
                        height: 20.h,
                        width: 20.w,
                      ),
                    ),
                  ],
                ),
                7.hb,
                Text(
                  'Construction Equipment Engineer',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16.sp,
                    color: AppColors.introTextColor,
                  ),
                ),
                5.hb,
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "\$33/",
                        style: TextStyle(
                          fontWeight: FontWeight.w600, // Apply bold weight
                          fontSize: 18.sp,
                          color: AppColors.jobHoursText,
                        ),
                      ),
                      TextSpan(
                        text: "hour",
                        style: TextStyle(
                          fontWeight: FontWeight.normal, // Apply normal weight
                          fontSize: 16.sp,
                          color: AppColors.jobHoursText,
                        ),
                      ),
                    ],
                  ),
                ),
                14.hb,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: 50.h,
                      width: 145.w,
                      decoration: BoxDecoration(
                        color: AppColors.jobCardTextContainerColor
                            .withOpacity(0.2),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Padding(
                        padding: EdgeInsets.only(left: 10.w),
                        child: Row(
                          children: [
                            Container(
                              height: 20.h,
                              width: 20.w,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(Images.jobLocation),
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                            5.wb,
                            Text(
                              'Montreal, QC',
                              style: TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 14.sp,
                                color: AppColors.textLightBlackColor
                                    .withOpacity(0.6),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      height: 50.h,
                      width: 145.w,
                      decoration: BoxDecoration(
                        color: AppColors.jobCardTextContainerColor
                            .withOpacity(0.2),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Padding(
                        padding: EdgeInsets.only(left: 10.w),
                        child: Row(
                          children: [
                            Container(
                              height: 20.h,
                              width: 20.w,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(Images.jobOnSite),
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                            5.wb,
                            Text(
                              'On Site',
                              style: TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 14.sp,
                                color: AppColors.textLightBlackColor
                                    .withOpacity(0.6),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
