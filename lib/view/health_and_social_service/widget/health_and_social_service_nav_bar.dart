import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/enums/bottom_nav_item.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/providers/nav_item_provider/nav_item_provider.dart';
import '../../../component_library/assets_names/images_names.dart';

class HealthAndSocialServiceCustomBottomNavBar extends ConsumerWidget {
  final int currentIndex;

  const HealthAndSocialServiceCustomBottomNavBar({
    super.key,
    required this.currentIndex,

  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentNavItem = ref.watch(HealthNavItemProvider);
    return Container(

      padding: EdgeInsets.symmetric(vertical: 10.h),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(HealthBottomNavItem.values.length, (index) {
          final item = HealthBottomNavItem.values[index];
          final isSelected = item == currentNavItem;

          return InkWell(
            onTap: () {
              ref.read(HealthNavItemProvider.notifier).state = item;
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
                  textAlign: TextAlign.center,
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
        return Images.healthSystem;
      case 1:
        return Images.healthResources;
      case 2:
        return Images.firstAid;
      case 3:
        return Images.socialService;
    }
  }

  String _getLabelForIndex(int index) {
    switch (index) {
      case 0:
        return 'Health\nSystem';
      case 1:
        return 'Health\nResources';
      case 2:
        return 'First\nAid';
      case 3:
        return 'Social\nService';
      default:
        return '';
    }
  }
}