import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import '../../../../../component_library/colors/app_colors.dart';


class BuildLocalServiceHeader extends ConsumerWidget {
  const BuildLocalServiceHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SizedBox(
      height: 60.h,
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 20.r,
              ),
            ),
            Text(
              'Local Services',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 20.sp,
                color: AppColors.primaryColorTemp,
              ),
            ),
            28.wb,
          ],
        ),
      ),
    );
  }
}
