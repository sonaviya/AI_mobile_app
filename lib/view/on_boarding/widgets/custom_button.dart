import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';

import '../../../component_library/custom_widgets/custom_text_field/custom_text.dart';

class CustomButton extends StatelessWidget {
  final String? text;
  final String? logoUrl;
  final Color? backgroundColors;
  final Color? textColor;
  final Color? borderColor;
  final double? width;
  final double? height;
  final IconData? icon;
  final double? borderRadiusValue;
  final VoidCallback onPressed;
  final String? emailId;
  final String? password;
  final bool? isLoading;
  const CustomButton({
    super.key,
    this.text,
    this.logoUrl,
    this.backgroundColors,
    this.width,
    this.height,
    this.icon,
    this.borderRadiusValue,
    this.borderColor,
    this.emailId,
    this.password,
    this.isLoading,
    required this.onPressed,
    this.textColor, Center? child,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(borderRadiusValue ?? 30),
        onTap: isLoading! ? null : onPressed,
      child: Container(
        width: width ?? double.infinity,
        height: height ?? 50.sp,
        decoration: BoxDecoration(
            color: backgroundColors ?? AppColors.primaryColor,
            borderRadius: BorderRadius.circular(borderRadiusValue ?? 16),
            border: Border.all(color: borderColor ?? AppColors.white)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            logoUrl != null
                ? Image.asset(
                    logoUrl ?? "",
                    height: 16.sp,
                    width: 16.sp,
                  )
                : const SizedBox.shrink(),
            SizedBox(
              width: 3.sp,
            ),
            if (!isLoading! && text != null)
              CustomText(
                title: text,
                textColor: textColor ?? AppColors.white,
                fontSize: 12.sp,
                fontWeight: FontWeight.w400,
              ),
            if (isLoading!)
              const CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2.0,
              ),
          ],
        ),
      ),
    );
  }
}


// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../../../component_library/colors/app_colors.dart';
// import '../../../component_library/custom_widgets/custom_text_field/custom_text.dart';
//
// class CustomButton extends StatelessWidget {
//   final String? text;
//   final String? logoUrl;
//   final Color? backgroundColors;
//   final Color? textColor;
//   final Color? borderColor;
//   final double? width;
//   final double? height;
//   final IconData? icon;
//   final double? borderRadiusValue;
//   final VoidCallback? onPressed;
//   final bool? isLoading;
//   final String? emailId;
//   final String? password;
//
//   const CustomButton({
//     super.key,
//     this.text,
//     this.logoUrl,
//     this.backgroundColors,
//     this.width,
//     this.height,
//     this.icon,
//     this.borderRadiusValue,
//     this.borderColor,
//     required this.onPressed,
//     this.textColor,
//     this.isLoading, ///new property to control the loader
//     this.emailId,
//     this.password,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       borderRadius: BorderRadius.circular(borderRadiusValue ?? 30),
//       onTap: isLoading! ? null : onPressed, // Disable button when loading
//       child: Container(
//         width: width ?? double.infinity,
//         height: height ?? 50.sp,
//         decoration: BoxDecoration(
//           color: backgroundColors ?? AppColors.primaryColor,
//           borderRadius: BorderRadius.circular(borderRadiusValue ?? 16),
//           border: Border.all(color: borderColor ?? AppColors.white),
//         ),
//         child:  Stack(
//           alignment: Alignment.center, // Align content to center
//           children: [
//             // Show text only if not loading
//             if (!isLoading! && text != null)
//               CustomText(
//                 title: text,
//                 textColor: textColor ?? AppColors.white,
//                 fontSize: 12.sp,
//                 fontWeight: FontWeight.w400,
//               ),
//
//             // Show CircularProgressIndicator when loading
//             if (isLoading!)
//               const CircularProgressIndicator(
//                 color: Colors.white,
//                 strokeWidth: 2.0,
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }

