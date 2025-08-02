// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
// import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
// import 'package:ir_mobile_app/component_library/custom_widgets/custom_text_field/custom_text.dart';
// import 'package:ir_mobile_app/component_library/custom_widgets/image_components/image_display_widget.dart';
// import 'package:ir_mobile_app/component_library/utils/constants/size_config.dart';
//
// import '../../on_boarding/widgets/custom_button.dart';
// class ContinuingCourseCard extends StatelessWidget {
//   final String title;
//   final String description;
//
//   ContinuingCourseCard({required this.title, required this.description});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.only(bottom: 20.h),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(10.r),
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.3),
//             spreadRadius: 1,
//             blurRadius: 5,
//             offset: Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Padding(
//         padding: EdgeInsets.all(16.w),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 ImageDisplayWidget(
//                   width: 80.sp,
//                   height: 80.sp,
//                   imagePath:  Images.under_graduate, // Replace with your asset
//                   fitType: BoxFit.cover,
//                 ),
//                 SizedBox(width: 12.w),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       CustomText(
//                         title: "${title}${description}",
//                         fontSize: 12.sp,
//                         fontWeight: FontWeight.normal,
//                         textColor: AppColors.black,
//                       ),
//                       SizedBox(height: 10.h),
//                       SizedBox(
//                         width: 100.sp,
//                         height: 40.sp,
//                         child: CustomButton(
//                           backgroundColors: AppColors.yellow,
//                           text: 'View details',
//                           textColor: AppColors.black,
//                           onPressed: () {
//                           },
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//
//           ],
//         ),
//       ),
//     );
//   }
// }