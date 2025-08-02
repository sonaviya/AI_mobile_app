// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
// import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
//
// import '../../../component_library/custom_widgets/custom_text_field/custom_text.dart';
//
// class DistanceBottomSheetWidget extends StatefulWidget {
//   const DistanceBottomSheetWidget({super.key});
//
//   @override
//   State<DistanceBottomSheetWidget> createState() =>
//       _DistanceBottomSheetWidgetState();
// }
//
// class _DistanceBottomSheetWidgetState extends State<DistanceBottomSheetWidget> {
//   double distanceValue = 0;
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Padding(
//           padding: EdgeInsets.all(16.0.w),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Title
//               Text(
//                 'Edit your search location',
//                 style: TextStyle(
//                     fontSize: 12.sp,
//                     fontWeight: FontWeight.w300,
//                     color: AppColors.textLightBlackColor.withOpacity(0.6)),
//               ),
//               10.hb,
//               SizedBox(
//                 height: 45.h,
//                 child: TextField(
//                   decoration: InputDecoration(
//                     prefixIcon: const Icon(Icons.location_on),
//                     hintText: 'Montreal, ac',
//                     filled: true,
//                     fillColor: Colors.white,
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(8.r),
//                       borderSide: const BorderSide(color: Color(0xFFC8C8C9)),
//                     ),
//                     focusedBorder: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(8.r),
//                       borderSide: const BorderSide(color: Color(0xFFC8C8C9)),
//                     ),
//                     disabledBorder: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(8.r),
//                       borderSide: const BorderSide(color: Color(0xFFC8C8C9)),
//                     ),
//                     enabledBorder: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(8.r),
//                       borderSide: const BorderSide(color: Color(0xFFC8C8C9)),
//                     ), // Adjust for alignment
//                   ),
//                 ),
//               ),
//               20.hb,
//
//               // Distance Title
//               Text(
//                 'Distance',
//                 style: TextStyle(
//                     fontSize: 12.sp,
//                     fontWeight: FontWeight.w700,
//                     color: AppColors.textLightBlackColor.withOpacity(0.6)),
//               ),
//               Text(
//                 '0 kilometre',
//                 style: TextStyle(
//                     fontSize: 12.sp,
//                     fontWeight: FontWeight.w300,
//                     color: AppColors.textLightBlackColor.withOpacity(0.6)),
//               ),
//               Slider(
//                 value: distanceValue,
//                 min: 0,
//                 max: 100,
//                 activeColor: AppColors.primaryColorTemp,
//                 inactiveColor: Color(0xFF595CFF).withOpacity(0.3),
//                 onChanged: (value) {
//                   setState(() {
//                     distanceValue = value;
//                   });
//                 },
//               ),
//
//               Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 16.w),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     CustomText(
//                       title: '0',
//                       fontSize: 12.sp,
//                       textColor: AppColors.textLightBlackColor.withOpacity(0.6),
//                       fontWeight: FontWeight.w300,
//                     ),
//                     CustomText(
//                       title: '100',
//                       fontSize: 12.sp,
//                       textColor: AppColors.textLightBlackColor.withOpacity(0.6),
//                       fontWeight: FontWeight.w300,
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//         16.hb,
//         const Divider(
//           thickness: 1,
//         ),
//         16.hb,
//         Padding(
//           padding: EdgeInsets.symmetric(horizontal: 16.0.w),
//           child: SizedBox(
//             width: double.infinity,
//             child: ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: const Color(0xFF0D1F51),
//                 padding: EdgeInsets.symmetric(vertical: 16.h),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10.r),
//                 ),
//               ),
//               onPressed: () {
//                 Navigator.pop(context);
//               },
//               child: CustomText(
//                 title: 'Find Jobs',
//                 fontSize: 12.sp,
//                 textColor: AppColors.white,
//                 fontWeight: FontWeight.w400,
//               ),
//             ),
//           ),
//         ),
//         16.hb,
//       ],
//     );
//   }
// }
