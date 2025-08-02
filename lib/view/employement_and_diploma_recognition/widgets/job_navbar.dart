import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/enums/bottom_nav_item.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/providers/nav_item_provider/nav_item_provider.dart';

import '../../../component_library/assets_names/images_names.dart';

class JobCustomBottomNavBar extends ConsumerWidget {
  final int currentIndex;

  const JobCustomBottomNavBar({
    super.key,
    required this.currentIndex,

  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentNavItem = ref.watch(jobNavItemProvider);
    return Container(

      padding: EdgeInsets.symmetric(vertical: 10.h),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(JobBottomNavItem.values.length, (index) {
          final item = JobBottomNavItem.values[index];
          final isSelected = item == currentNavItem;

          return InkWell(
            onTap: () {
              ref.read(jobNavItemProvider.notifier).state = item;
            },
            child: Column(
              children: [
                Image.asset(
                  _getIconForIndex(index),
                  height: 20.h,
                  width: 20.w,
                  color: isSelected
                      ? AppColors.primaryColor
                      : AppColors.jobNavTextColor,
                ),
                4.hb,
                Text(
                  _getLabelForIndex(index),
                  style: TextStyle(
                    color: isSelected
                        ? AppColors.textLightBlackColor
                        : AppColors.textLightBlackColor.withOpacity(0.6),
                    fontSize: 14.sp,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  _getIconForIndex(int index) {
    switch (index) {
      case 0:
        return Images.vacancy;
      case 1:
        return Images.jobSchool;
      case 2:
        return Images.validation;
      case 3:
        return Images.saved;
    }
  }

  String _getLabelForIndex(int index) {
    switch (index) {
      case 0:
        return 'Vacancy';
      case 1:
        return 'School';
      case 2:
        return 'Validation';
      case 3:
        return 'Saved';
      default:
        return '';
    }
  }
}