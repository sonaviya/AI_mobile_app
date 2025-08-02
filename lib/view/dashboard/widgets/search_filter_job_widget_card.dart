import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

class SearchAndFilterJobOfferCard extends ConsumerStatefulWidget {
  const SearchAndFilterJobOfferCard({
    super.key,
  });

  @override
  ConsumerState<SearchAndFilterJobOfferCard> createState() =>
      _SearchAndFilterJobOfferCardState();
}

class _SearchAndFilterJobOfferCardState
    extends ConsumerState<SearchAndFilterJobOfferCard> {
  bool isSaved = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Industrial XYZ Inc',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16.sp,
                        color: AppColors.textLightBlackColor.withOpacity(0.8),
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
                  setState(() {
                    isSaved = !isSaved;
                  });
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
                  color: AppColors.jobCardTextContainerColor.withOpacity(0.2),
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
                          color: AppColors.textLightBlackColor.withOpacity(0.6),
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
                  color: AppColors.jobCardTextContainerColor.withOpacity(0.2),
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
                          color: AppColors.textLightBlackColor.withOpacity(0.6),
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
    );
  }
}

// class JobFindOfferCard extends StatelessWidget {
//   final bool? fromApplicationStatsScreen;
//   final bool? totalApplication;
//   final bool? shortlistApplication;
//   final bool? rejectApplication;
//
//   const JobFindOfferCard(
//       {super.key,
//       this.fromApplicationStatsScreen = false,
//       this.totalApplication,
//       this.shortlistApplication,
//       this.rejectApplication});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 342.w,
//       padding: EdgeInsets.all(12.r),
//       decoration: BoxDecoration(
//         color: AppColors.white,
//         boxShadow: const [
//           BoxShadow(
//             blurRadius: 6,
//             color: Color(0xFFecebeb),
//           ),
//         ],
//         border: Border.all(
//           color: AppColors.black.withOpacity(0.1),
//         ),
//         borderRadius: BorderRadius.circular(16.r),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               Image.asset(
//                 Images.appLogo,
//                 height: 40.r,
//                 width: 40.r,
//               ),
//               10.wb,
//               Expanded(
//                 child: Text(
//                   'Agricultural Equipment Technician',
//                   style: TextStyle(
//                     fontWeight: FontWeight.w600,
//                     fontSize: 14.sp,
//                     color: AppColors.textLightBlackColor.withOpacity(0.8),
//                   ),
//                 ),
//               ),
//               Icon(
//                 Icons.favorite_outline_rounded,
//                 size: 24.r,
//                 color: AppColors.primaryColor.withOpacity(0.6),
//               )
//             ],
//           ),
//           10.hb,
//           Padding(
//             padding: EdgeInsets.only(left: 40.w),
//             child: Row(
//               children: [
//                 SvgPicture.asset(
//                   Images.location,
//                   color: AppColors.textLightBlackColor.withOpacity(0.6),
//                   height: 16.r,
//                 ),
//                 4.wb,
//                 Text(
//                   'Montreal',
//                   style: TextStyle(
//                     fontWeight: FontWeight.w600,
//                     fontSize: 12.sp,
//                     color: AppColors.textLightBlackColor.withOpacity(0.6),
//                   ),
//                 ),
//                 12.wb,
//                 Text(
//                   '•',
//                   style: TextStyle(
//                     fontWeight: FontWeight.w600,
//                     fontSize: 12.sp,
//                     color: AppColors.textLightBlackColor.withOpacity(0.6),
//                   ),
//                 ),
//                 4.wb,
//                 Text(
//                   '3 hours ago',
//                   style: TextStyle(
//                     fontWeight: FontWeight.w600,
//                     fontSize: 12.sp,
//                     color: AppColors.textLightBlackColor.withOpacity(0.6),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           10.hb,
//           Divider(
//             color: AppColors.black.withOpacity(0.1),
//           ),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: [
//               Row(
//                 children: [
//                   CircleAvatar(
//                     radius: 18.r,
//                     backgroundColor: AppColors.textLightBlackColor1,
//                     child: SvgPicture.asset(Images.fullTime),
//                   ),
//                   5.5.wb,
//                   Text(
//                     'Full Time',
//                     style: TextStyle(
//                       fontWeight: FontWeight.w400,
//                       fontSize: 12.sp,
//                       color: AppColors.textLightBlackColor.withOpacity(0.6),
//                     ),
//                   ),
//                 ],
//               ),
//               Row(
//                 children: [
//                   CircleAvatar(
//                     radius: 18.r,
//                     backgroundColor: AppColors.textLightBlackColor1,
//                     child: SvgPicture.asset(Images.money),
//                   ),
//                   5.5.wb,
//                   Text(
//                     '\$33/hour',
//                     style: TextStyle(
//                       fontWeight: FontWeight.w400,
//                       fontSize: 12.sp,
//                       color: AppColors.textLightBlackColor.withOpacity(0.6),
//                     ),
//                   ),
//                 ],
//               ),
//               Row(
//                 children: [
//                   CircleAvatar(
//                     radius: 18.r,
//                     backgroundColor: AppColors.textLightBlackColor1,
//                     child: SvgPicture.asset(Images.french),
//                   ),
//                   5.5.wb,
//                   Text(
//                     'French',
//                     style: TextStyle(
//                       fontWeight: FontWeight.w400,
//                       fontSize: 12.sp,
//                       color: AppColors.textLightBlackColor.withOpacity(0.6),
//                     ),
//                   ),
//                 ],
//               )
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
