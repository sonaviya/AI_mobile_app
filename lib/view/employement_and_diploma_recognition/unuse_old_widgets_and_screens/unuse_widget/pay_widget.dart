// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
// import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
// import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
//
// class PayWidget extends StatefulWidget {
//   const PayWidget({super.key});
//
//   @override
//   State<PayWidget> createState() => _PayWidgetState();
// }
//
// class _PayWidgetState extends State<PayWidget> {
//   String selectedSalary = "\$60.00+/hour";
//   final List<String> salaries = [
//     "All salaries",
//     "\$20.00+/hour",
//     "\$30.00+/hour",
//     "\$40.00+/hour",
//     "\$50.00+/hour",
//     "\$60.00+/hour",
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Padding(
//           padding: EdgeInsets.all(16.w),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               20.hb,
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.end,
//                 children: [
//                   InkWell(
//                     onTap: () {
//                       Navigator.pop(context);
//                     },
//                     child: Container(
//                       height: 24.h,
//                       width: 24.w,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         border:
//                             Border.all(color: Colors.black.withOpacity(0.1)),
//                       ),
//                       child: Center(child: Icon(Icons.close, size: 16.sp)),
//                     ),
//                   ),
//                 ],
//               ),
//               // 20.hb,
//               Text(
//                 "Pay",
//                 style: TextStyle(
//                     color: AppColors.primaryColorTemp,
//                     fontWeight: FontWeight.w600,
//                     fontSize: 14.sp),
//               ),
//               20.hb,
//               Wrap(
//                 spacing: 12,
//                 runSpacing: 12,
//                 children: salaries.map((salary) {
//                   bool isSelected = selectedSalary == salary;
//                   return GestureDetector(
//                     onTap: () {
//                       setState(() {
//                         selectedSalary = salary;
//                       });
//                     },
//                     child: Container(
//                       padding: EdgeInsets.all(8.w),
//                       decoration: BoxDecoration(
//                         color: isSelected
//                             ? const Color(0xFF0D1F51)
//                             : Colors.black.withOpacity(0.05),
//                         borderRadius: BorderRadius.circular(30.r),
//                       ),
//                       child: Text(
//                         salary,
//                         style: TextStyle(
//                             color: isSelected
//                                 ? Colors.white.withOpacity(0.6)
//                                 : AppColors.primaryColorTemp.withOpacity(0.6),
//                             fontWeight: FontWeight.w400,
//                             fontSize: 12.sp),
//                       ),
//                     ),
//                   );
//                 }).toList(),
//               ),
//               12.hb,
//             ],
//           ),
//         ),
//         const Divider(
//           thickness: 1,
//         ),
//         16.hb,
//         Padding(
//           padding: EdgeInsets.symmetric(horizontal: 16.w),
//           child: AppFilledButton(
//               radius: 8.r,
//               onTap: () {
//                 Navigator.pop(context);
//               },
//               title: "Finds jobs",
//               height: 50.sp),
//         ),
//         16.hb,
//       ],
//     );
//   }
// }
