import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class PageIndicator extends ConsumerWidget {
  PageIndicator(
      {required this.count,
      required this.current,
      this.color,
      this.blurryColor,
      super.key});

  final int current;
  final int count;
  Color? color;
  Color? blurryColor;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      decoration: BoxDecoration(
        color: blurryColor ?? AppColors.primaryColorTemp.withOpacity(0.6),
        borderRadius: BorderRadius.circular(12.r),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: 11.w,
        vertical: 4.h,
      ),
      child: AnimatedSmoothIndicator(
        activeIndex: current,
        count: count,
        effect: CustomizableEffect(
          spacing: 4.w,
          activeDotDecoration: DotDecoration(
            width: 10.r,
            height: 10.r,
            color: color != null ? color! : AppColors.primaryColor,
            // Active dot color
            borderRadius: BorderRadius.circular(12.r),
          ),
          dotDecoration: DotDecoration(
            width: 5.r,
            height: 5.r,
            color: Colors.white, // Inactive dot color
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
      ),
    );
  }
}
