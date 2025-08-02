import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../assets_names/images_names.dart';
import '../../colors/app_colors.dart';
import '../../utils/constants/size_config.dart';
import '../custom_text_field/custom_text.dart';
import '../image_components/image_display_widget.dart';

class AppBarWithArrowIconNew extends StatelessWidget {
  final String title;
  final bool? iconShow;
  final VoidCallback? onBackButtonPressed;

  const AppBarWithArrowIconNew({
    super.key,
    required this.title,
    this.iconShow,
    this.onBackButtonPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        iconShow == null
            ? InkWell(
                onTap: onBackButtonPressed ??
                    () {
                      Navigator.pop(context);
                    },
                child: Icon(
                  Icons.arrow_back_ios_new_rounded,
                  size: 24.w,
                ))
            : iconShow!
                ? InkWell(
                    onTap: onBackButtonPressed ??
                        () {
                          Navigator.pop(context);
                        },
                    child: Icon(
                      Icons.arrow_back_ios_new_rounded,
                      size: 24.w,
                    ))
                : SizedBox(
                    height: 24.h,
                    width: 24.w,
                  ),
        CustomText(
          title: title,
          fontSize: 20.sp,
          fontWeight: FontWeight.w600,
          textColor: AppColors.textLightBlackColor,
        ),
        SizedBox(
          height: 24.h,
          width: 24.w,
        )
      ],
    );
  }
}
