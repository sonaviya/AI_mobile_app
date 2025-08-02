// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
// import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
// import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
// import 'package:ir_mobile_app/component_library/custom_widgets/custom_text_field/custom_text.dart';
// import 'package:ir_mobile_app/component_library/custom_widgets/image_components/image_display_widget.dart';
// import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
// import 'package:ir_mobile_app/view/dashboard/widgets/job_offer_card.dart';
// import 'package:ir_mobile_app/view/employement_and_diploma_recognition/widgets/distance_bottom_sheet_widget.dart';
// import 'package:ir_mobile_app/view/employement_and_diploma_recognition/vacancy/widget/build_job_filter_widget.dart';
// import 'package:ir_mobile_app/view/employement_and_diploma_recognition/widgets/pay_widget.dart';
// import '../../component_library/custom_widgets/bottom_sheet/jobs_offer_bottom_sheet.dart';
// import '../../component_library/utils/constants/constants.dart';
// import '../quebec_information/views/legal_aspect/free_legal_aid/widgets/select_city_widget.dart';
//
// class JobOffersAvalaibleScreens extends ConsumerStatefulWidget {
//   static const String route = "JobOffersAvalaibleScreens";
//
//   const JobOffersAvalaibleScreens({super.key});
//
//   @override
//   ConsumerState<JobOffersAvalaibleScreens> createState() =>
//       _JobOffersAvalaibleScreensState();
// }
//
// class _JobOffersAvalaibleScreensState
//     extends ConsumerState<JobOffersAvalaibleScreens> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.white,
//       body: SafeArea(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Expanded(
//               child: Padding(
//                 padding: EdgeInsets.all(pageSidePadding),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     InkWell(
//                       onTap: () {
//                         Navigator.pop(context);
//                       },
//                       child: ImageDisplayWidget(
//                         imagePath: Images.arrowLeftWithContainer,
//                         type: "PNG",
//                         height: 30.sp,
//                         width: 30.sp,
//                       ),
//                     ),
//                     SizedBox(
//                       height: 10.sp,
//                     ),
//                     Row(
//                       children: [
//                         Container(
//                           height: 30.sp,
//                           width: 80.sp,
//                           decoration: BoxDecoration(
//                             color: AppColors.textLightBlackColor1,
//                             boxShadow: const [
//                               BoxShadow(
//                                 blurRadius: 6,
//                                 color: Color(0xFFecebeb),
//                               ),
//                             ],
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           child: Center(
//                               child: CustomText(
//                             title: 'Jobs offers',
//                             fontSize: 12.sp,
//                             textColor: AppColors.white,
//                             fontWeight: FontWeight.normal,
//                           )),
//                         ),
//                       ],
//                     ),
//                     SizedBox(height: 16.sp),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Container(
//                             height: 35.0.sp,
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(30.0),
//                               border: Border.all(color: Colors.grey.shade300),
//                             ),
//                             child: TextFormField(
//                               decoration: InputDecoration(
//                                 prefixIcon: Padding(
//                                   padding: EdgeInsets.all(10.w),
//                                   child: Image.asset(Images.searchIconImg),
//                                 ),
//                                 hintText: 'Agricultural equipment technician',
//                                 hintStyle: TextStyle(
//                                     color: Colors.grey, fontSize: 12.sp),
//                                 border:
//                                     InputBorder.none, // Adjust for alignment
//                               ),
//                             ),
//                           ),
//                         )
//                       ],
//                     ),
//                     SizedBox(
//                       height: 10.sp,
//                     ),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Container(
//                             height: 35.0.sp,
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(30.0),
//                               border: Border.all(color: Colors.grey.shade300),
//                             ),
//                             child: Padding(
//                               padding: EdgeInsets.symmetric(horizontal: 10.w),
//                               child: Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 crossAxisAlignment: CrossAxisAlignment.center,
//                                 children: [
//                                   InkWell(
//                                     onTap: () {
//                                       showModalBottomSheet(
//                                         context: context,
//                                         scrollControlDisabledMaxHeightRatio: 0.9,
//                                         shape: RoundedRectangleBorder(
//                                           borderRadius: BorderRadius.only(
//                                             topLeft: Radius.circular(16.r),
//                                             topRight: Radius.circular(16.r),
//                                           ),
//                                         ),
//                                         builder: (context) {
//                                           return const SelectCityWidget(
//                                             title: "Location",
//                                           );
//                                         },
//                                       );
//                                     },
//                                     child: Row(
//                                       children: [
//                                         Icon(
//                                           Icons.location_on,
//                                           color: Colors.grey,
//                                           size: 20.sp,
//                                         ),
//                                         10.wb,
//                                         CustomText(
//                                           title: 'Location',
//                                           fontSize: 12.sp,
//                                           textColor: Colors.grey,
//                                           fontWeight: FontWeight.normal,
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                   InkWell(
//                                     onTap: () {
//                                       // showModalBottomSheet(
//                                       //   context: context,
//                                       //   isScrollControlled: true,
//                                       //   shape: RoundedRectangleBorder(
//                                       //     borderRadius: BorderRadius.vertical(
//                                       //         top: Radius.circular(20.r)),
//                                       //   ),
//                                       //   builder: (context) =>
//                                       //       const DistanceBottomSheetWidget(),
//                                       // );
//                                     },
//                                     child: Row(
//                                       children: [
//                                         Image.asset(
//                                           Images.carPngImg,
//                                           height: 12.h,
//                                           width: 12.w,
//                                         ),
//                                         5.wb,
//                                         CustomText(
//                                           title: '--',
//                                           fontSize: 12.sp,
//                                           textColor: Colors.grey,
//                                           fontWeight: FontWeight.normal,
//                                         ),
//                                         5.wb,
//                                         CustomText(
//                                           title: 'KM',
//                                           fontSize: 12.sp,
//                                           textColor: Colors.grey,
//                                           fontWeight: FontWeight.normal,
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             // child: TextFormField(
//                             //   decoration: InputDecoration(
//                             //     prefixIcon: Icon(
//                             //       Icons.location_on,
//                             //       color: Colors.grey,
//                             //       size: 20.sp,
//                             //     ),
//                             //     suffixIcon: Padding(
//                             //       padding: EdgeInsets.all(10.w),
//                             //       child: Image.asset(
//                             //         Images.carKmImg,
//                             //       ),
//                             //     ),
//                             //     hintText: 'Location',
//                             //     hintStyle: TextStyle(
//                             //         color: Colors.grey, fontSize: 12.sp),
//                             //     border: InputBorder
//                             //         .none, // Adjust for alignment
//                             //   ),
//                             // ),
//                           ),
//                         )
//                       ],
//                     ),
//                     14.hb,
//                     Row(
//                       children: [
//                         InkWell(
//                           onTap: () {
//                             // showModalBottomSheet(
//                             //     context: context,
//                             //     isScrollControlled: true,
//                             //     shape: RoundedRectangleBorder(
//                             //       borderRadius: BorderRadius.vertical(
//                             //           top: Radius.circular(20.r)),
//                             //     ),
//                             //     builder: (context) {
//                             //       return JobFilterWidget();
//                             //     });
//                           },
//                           child: Container(
//                             height: 36.h,
//                             width: 115.w,
//                             decoration: BoxDecoration(
//                               color: AppColors.black.withOpacity(0.1),
//                               borderRadius: BorderRadius.circular(30.r),
//                             ),
//                             child: Center(
//                               child: Padding(
//                                 padding: EdgeInsets.all(8.0.w),
//                                 child: Row(
//                                   mainAxisAlignment:
//                                       MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     Image.asset(
//                                       Images.filterOutlineImg,
//                                       height: 20.h,
//                                       width: 20.w,
//                                     ),
//                                     CustomText(
//                                       title: 'Filter',
//                                       fontSize: 12.sp,
//                                       textColor:
//                                           AppColors.black.withOpacity(0.8),
//                                       fontWeight: FontWeight.w400,
//                                     ),
//                                     const Icon(
//                                       Icons.keyboard_arrow_down_rounded,
//                                       color: Color(0xFF939393),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                         14.wb,
//                         InkWell(
//                           onTap: () {
//                             // showModalBottomSheet(
//                             //     context: context,
//                             //     isScrollControlled: true,
//                             //     shape: RoundedRectangleBorder(
//                             //       borderRadius: BorderRadius.vertical(
//                             //           top: Radius.circular(20.r)),
//                             //     ),
//                             //     builder: (context) {
//                             //       return const PayWidget();
//                             //     });
//                           },
//                           child: Container(
//                             height: 36.h,
//                             width: 75.w,
//                             decoration: BoxDecoration(
//                               color: AppColors.black.withOpacity(0.1),
//                               borderRadius: BorderRadius.circular(30.r),
//                             ),
//                             child: Center(
//                               child: Padding(
//                                 padding: EdgeInsets.all(8.0.w),
//                                 child: Row(
//                                   mainAxisAlignment:
//                                       MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     // Image.asset(
//                                     //   Images.filterOutlineImg,
//                                     //   height: 20.h,
//                                     //   width: 20.w,
//                                     // ),
//                                     CustomText(
//                                       title: 'Pay',
//                                       fontSize: 12.sp,
//                                       textColor:
//                                           AppColors.black.withOpacity(0.8),
//                                       fontWeight: FontWeight.w400,
//                                     ),
//                                     const Icon(
//                                       Icons.keyboard_arrow_down_rounded,
//                                       color: Color(0xFF939393),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                     25.hb,
//                     // Padding(
//                     //   padding: const EdgeInsets.only(top: 10, bottom: 10),
//                     //   child: Row(
//                     //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     //     children: [
//                     //       CustomText(
//                     //         title: 'Job offers of the week',
//                     //         fontSize: 14.sp,
//                     //         fontWeight: FontWeight.w600,
//                     //         textColor: AppColors.textLightBlackColor,
//                     //       ),
//                     //       CustomText(
//                     //         title: 'View All',
//                     //         fontSize: 12.sp,
//                     //         textColor: AppColors.fadedTextColor,
//                     //         fontWeight: FontWeight.normal,
//                     //       ),
//                     //     ],
//                     //   ),
//                     // ),
//                     Expanded(
//                       // height: 150.sp,
//                       child: ListView.builder(
//                         // scrollDirection: Axis.horizontal,
//                         itemCount: 2,
//                         itemBuilder: (context, index) {
//                           return Padding(
//                             padding: EdgeInsets.only(
//                                 left: 5.sp, right: 5.sp, bottom: 40.sp),
//                             child: InkWell(
//                                 onTap: () {
//                                   showModalBottomSheet(
//                                     context: context,
//                                     isScrollControlled: true,
//                                     backgroundColor: Colors.white,
//                                     shape: const RoundedRectangleBorder(
//                                       borderRadius: BorderRadius.vertical(
//                                         top: Radius.circular(20),
//                                       ),
//                                     ),
//                                     builder: (context) =>
//                                         JobDetailsBottomSheet(),
//                                   );
//                                 },
//                                 child: const JobOfferCard()),
//                           );
//                         },
//                       ),
//                     ),
//                     // Padding(
//                     //   padding: const EdgeInsets.only(top: 10, bottom: 10),
//                     //   child: Row(
//                     //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     //     children: [
//                     //       CustomText(
//                     //         title: 'Recommendation for you',
//                     //         fontSize: 14.sp,
//                     //         fontWeight: FontWeight.w600,
//                     //         textColor: AppColors.textLightBlackColor,
//                     //       ),
//                     //       CustomText(
//                     //         title: 'View All',
//                     //         fontSize: 12.sp,
//                     //         textColor: AppColors.fadedTextColor,
//                     //         fontWeight: FontWeight.normal,
//                     //       ),
//                     //     ],
//                     //   ),
//                     // ),
//                     // SizedBox(
//                     //   height: 150.sp,
//                     //   child: ListView.builder(
//                     //     scrollDirection: Axis.horizontal,
//                     //     itemCount: 5,
//                     //     itemBuilder: (context, index) {
//                     //       return Padding(
//                     //         padding:
//                     //             EdgeInsets.only(left: 5.sp, right: 5.sp),
//                     //         child: InkWell(
//                     //             onTap: () {
//                     //               showModalBottomSheet(
//                     //                 context: context,
//                     //                 isScrollControlled: true,
//                     //                 backgroundColor: Colors.white,
//                     //                 shape: const RoundedRectangleBorder(
//                     //                   borderRadius: BorderRadius.vertical(
//                     //                     top: Radius.circular(20),
//                     //                   ),
//                     //                 ),
//                     //                 builder: (context) =>
//                     //                     JobDetailsBottomSheet(),
//                     //               );
//                     //             },
//                     //             child: const JobOfferCard(
//                     //               findJob: true,
//                     //             )),
//                     //       );
//                     //     },
//                     //   ),
//                     // ),
//                   ],
//                 ),
//               ),
//             ),
//             const Divider(
//               thickness: 1,
//             ),
//             16.hb,
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: 15.w),
//               child: AppFilledButton(
//                   color: AppColors.textLightBlackColor1,
//                   height: 50.sp,
//                   radius: 8.r,
//                   onTap: () {},
//                   title: "Next page"),
//             ),
//             16.hb,
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildGridItem({String? title, String? imagePath}) {
//     return Container(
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
//       child: Center(
//         child: Container(
//           padding: const EdgeInsets.all(8.0),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             mainAxisAlignment: MainAxisAlignment.center,
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               Padding(
//                 padding: const EdgeInsets.all(4.0),
//                 child: ImageDisplayWidget(
//                   imagePath: imagePath ?? "",
//                   type: "PNG",
//                   height: 20.sp,
//                   width: 20.sp,
//                 ),
//               ),
//               const SizedBox(height: 8),
//               CustomText(
//                 title: title,
//                 fontSize: 12.sp,
//                 maxLines: 2,
//                 fontWeight: FontWeight.normal,
//                 textAlign: TextAlign.center, // Center the text
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
