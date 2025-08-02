import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/custom_text_field/custom_text.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import '../../employement_and_diploma_recognition/vacancy/job_specification_screen.dart';

class JobOfferCard extends StatelessWidget {
  final bool? fromApplicationStatsScreen;
  final bool? totalApplication;
  final bool? application;
  final bool? shortlistApplication;
  final bool? findJob;
  final bool? rejectApplication;

  const JobOfferCard(
      {super.key,
      this.findJob = false,
      this.application = false,
      this.fromApplicationStatsScreen = false,
      this.totalApplication,
      this.shortlistApplication,
      this.rejectApplication});

  @override
  Widget build(BuildContext context) {
    return InkWell(onTap: (){
      Navigator.pushNamed(context, JobSpecificationScreen.route);
    },
      child: Container(
        width: 342.w,
        padding: EdgeInsets.all(12.r),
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
                  child: Text(
                    'Agricultural equipment Technician',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16.sp,
                      color: AppColors.textLightBlackColor.withOpacity(0.8),
                    ),
                  ),
                ),
                Image.asset(
                  Images.file,
                  height: 24.h,
                  width: 24.w,
                  color: AppColors.textLightBlackColor.withOpacity(0.6),
                )
              ],
            ),
            7.hb,
            Padding(
              padding: EdgeInsets.only(left: 40.w),
              child: Row(
                children: [
                  // SvgPicture.asset(
                  //   Images.location,
                  //   color: findJob == true
                  //       ? AppColors.textLightBlackColor.withOpacity(0.6)
                  //       : application == true
                  //           ? AppColors.textLightBlackColor.withOpacity(0.6)
                  //           : AppColors.navyBlue,
                  //   height: 16.r,
                  // ),
                  // 4.wb,
                  // Text(
                  //   'Montreal',
                  //   style: TextStyle(
                  //     fontWeight: FontWeight.w600,
                  //     fontSize: 14.sp,
                  //     color: findJob == true
                  //         ? AppColors.textLightBlackColor.withOpacity(0.6)
                  //         : application == true
                  //             ? AppColors.textLightBlackColor.withOpacity(0.6)
                  //             : AppColors.navyBlue,
                  //   ),
                  // ),
                  //    12.wb,
                  // application == true
                  //     ? Container()
                  //     : Text(
                  //         '•',
                  //         style: TextStyle(
                  //           fontWeight: FontWeight.w600,
                  //           fontSize: 14.sp,
                  //           color: findJob == true
                  //               ? AppColors.textLightBlackColor.withOpacity(0.6)
                  //               : AppColors.navyBlue.withOpacity(0.6),
                  //         ),
                  //       ),
                  10.wb,
                  application == true
                      ? Container()
                      : Text(
                          '2 hours ago',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14.sp,
                            color:
                                //findJob == true
                                //  ? AppColors.textLightBlackColor.withOpacity(0.6)
                                AppColors.jobNavTextColor,
                          ),
                        ),
                ],
              ),
            ),
            20.hb,
            Row(
              children: [
                Text("Montreal, QC",
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.jobNavTextColor,
                    letterSpacing: 0.2.w,
                    fontWeight: FontWeight.w400,
                  ),
                ),5.wb,
                Container(height: 12.h,width: 2.w,
                  decoration: BoxDecoration(
                    color: AppColors.jobNavTextColor.withOpacity(0.2),

                  ),

                ),10.wb,
                Text("On Site",
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.jobNavTextColor,
                    letterSpacing: 0.2.w,
                    fontWeight: FontWeight.w400,
                  ),
                ),5.wb,
                Container(height: 12.h,width: 2.w,
                  decoration: BoxDecoration(
                    color: AppColors.jobNavTextColor.withOpacity(0.2),

                  ),
                ),10.wb,
                Text("French, English",
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.jobNavTextColor,
                    letterSpacing: 0.2.w,
                    fontWeight: FontWeight.w400,
                  ),
                ),5.wb,
              ],
            ),


            // findJob == true
            //     ? Container()
            //     :
            // Row(
            //   children: [
            //     Wrap(
            //       children: List.generate(
            //       ['Montreal, QC','On Site', 'French, English'].length,
            //         (index) {
            //           return Padding(
            //             padding: EdgeInsets.only(right: 8.w),
            //             child: TagWidget(
            //               text: ['Montreal, QC','On Site', 'French, English'][index],
            //             ),
            //           );
            //         },
            //       ),
            //     ),
            //   ],
            // ),

            findJob == true ? Container() : 14.hb,
            Divider(
              thickness: 1,
              color: AppColors.textFieldBGColor,
            ),
            findJob == true ? Container() : 8.hb,
            Visibility(
              visible: fromApplicationStatsScreen == false ?? false,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      // CircleAvatar(
                      //   radius: 18.r,
                      //   backgroundColor: AppColors.textLightBlackColor1,
                      //   child: SvgPicture.asset(Images.fullTime),
                      // ),
                      5.5.wb,
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.jobCardTextContainerColor.withOpacity(0.2),

                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Padding(
                          padding:  EdgeInsets.all(10.r),
                          child: Text(
                            'Full Time',
                            style: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: 12.sp,
                              color: AppColors.textLightBlackColor.withOpacity(0.6),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  Row(
                    children: [
                      // CircleAvatar(
                      //   radius: 18.r,
                      //   backgroundColor: AppColors.textLightBlackColor1,
                      //   child: SvgPicture.asset(Images.french),
                      // ),
                      5.5.wb,
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.jobCardTextContainerColor.withOpacity(0.2),

                          borderRadius: BorderRadius.circular(25.r),
                        ),
                        child: Padding(
                          padding:  EdgeInsets.all(10.r),
                          child: Text(
                            '1 - 2 Years of Exp',
                            style: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: 12.sp,
                              color: AppColors.textLightBlackColor.withOpacity(0.6),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      // CircleAvatar(
                      //   radius: 18.r,
                      //   backgroundColor: AppColors.textLightBlackColor1,
                      //   child: SvgPicture.asset(Images.money),
                      // ),
                      5.5.wb,
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "\$33/",
                              style: TextStyle(
                                fontWeight:  FontWeight.w600, // Apply bold weight
                                fontSize: 18.sp,
                                color:AppColors.navyBlue,
                              ),
                            ),
                            TextSpan(
                              text: "hour",
                              style: TextStyle(
                                fontWeight: FontWeight.normal, // Apply normal weight
                                fontSize: 16.sp,
                                color: AppColors.navyBlue,
                              ),
                            ),
                          ],
                        ),
                      )


                    ],
                  ),
                ],
              ),
            ),
            Visibility(
              visible: fromApplicationStatsScreen ?? false,
              child: Row(
                children: [
                  CustomText(
                    title: '2 days ago',
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    textColor: AppColors.introTextColor.withOpacity(0.6),
                  ),
                  SizedBox(
                      height: 15.sp,
                      child: VerticalDivider(
                        width: 20,
                        thickness: 1,
                        color: AppColors.lightFadedTextColor,
                      )),
                  CustomText(
                    title: '650 Applicants',
                    fontWeight: FontWeight.w400,
                    textColor: AppColors.introTextColor.withOpacity(0.6),
                    fontSize: 12.sp,
                  ),
                  SizedBox(
                    width: 4.sp,
                  ),
                  Container(
                    width: 1.sw / 2.6,
                    padding: EdgeInsets.only(left: 10.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                color: shortlistApplication == true
                                    ? AppColors.textLightBlackColor1
                                        .withOpacity(0.1)
                                    : rejectApplication == true
                                        ? AppColors.red.withOpacity(0.1)
                                        : AppColors.appliedButtonColor
                                            .withOpacity(0.1),
                                border: Border.all(
                                    color: shortlistApplication == true
                                        ? AppColors.textLightBlackColor1
                                        : rejectApplication == true
                                            ? AppColors.red
                                            : AppColors.appliedButtonColor)),
                            height: 25.sp,
                            width: 50.sp,
                            child: Center(
                              child: CustomText(
                                title: shortlistApplication == true
                                    ? 'Resume Download'
                                    : rejectApplication == true
                                        ? 'Rejected'
                                        : 'Applied',
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                textColor: shortlistApplication == true
                                    ? AppColors.textLightBlackColor1
                                    : rejectApplication == true
                                        ? AppColors.red
                                        : AppColors.appliedButtonColor,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class JobFindOfferCard extends StatelessWidget {
  final bool? fromApplicationStatsScreen;
  final bool? totalApplication;
  final bool? shortlistApplication;

  final bool? rejectApplicatoon;

  const JobFindOfferCard(
      {super.key,
      this.fromApplicationStatsScreen = false,
      this.totalApplication,
      this.shortlistApplication,
      this.rejectApplicatoon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 342.w,
      padding: EdgeInsets.all(12.r),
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
                child: Text(
                  'Agricultural Equipment Technician',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14.sp,
                    color: AppColors.textLightBlackColor.withOpacity(0.8),
                  ),
                ),
              ),
              Icon(
                Icons.favorite_outline_rounded,
                size: 24.r,
                color: AppColors.primaryColor.withOpacity(0.6),
              )
            ],
          ),
          10.hb,
          Padding(
            padding: EdgeInsets.only(left: 40.w),
            child: Row(
              children: [
                SvgPicture.asset(
                  Images.location,
                  color: AppColors.textLightBlackColor.withOpacity(0.6),
                  height: 16.r,
                ),
                4.wb,
                Text(
                  'Montreal',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 12.sp,
                    color: AppColors.textLightBlackColor.withOpacity(0.6),
                  ),
                ),
                12.wb,
                Text(
                  '•',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 12.sp,
                    color: AppColors.textLightBlackColor.withOpacity(0.6),
                  ),
                ),
                4.wb,
                Text(
                  '3 hours ago',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 12.sp,
                    color: AppColors.textLightBlackColor.withOpacity(0.6),
                  ),
                ),
              ],
            ),
          ),
          10.hb,
          Divider(
            color: AppColors.black.withOpacity(0.1),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 18.r,
                    backgroundColor: AppColors.textLightBlackColor1,
                    child: SvgPicture.asset(Images.fullTime),
                  ),
                  5.5.wb,
                  Text(
                    'Full Time',
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 12.sp,
                      color: AppColors.textLightBlackColor.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  CircleAvatar(
                    radius: 18.r,
                    backgroundColor: AppColors.textLightBlackColor1,
                    child: SvgPicture.asset(Images.money),
                  ),
                  5.5.wb,
                  Text(
                    '\$33/hour',
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 12.sp,
                      color: AppColors.textLightBlackColor.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  CircleAvatar(
                    radius: 18.r,
                    backgroundColor: AppColors.textLightBlackColor1,
                    child: SvgPicture.asset(Images.french),
                  ),
                  5.5.wb,
                  Text(
                    'French',
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 12.sp,
                      color: AppColors.textLightBlackColor.withOpacity(0.6),
                    ),
                  ),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }
}
