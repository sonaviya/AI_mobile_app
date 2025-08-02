import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/enums/bottom_nav_item.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/providers/nav_item_provider/nav_item_provider.dart';
import '../../../../component_library/assets_names/images_names.dart';


class ActivitiesCustomBottomNavBar extends ConsumerWidget {
  final int currentIndex;

  const ActivitiesCustomBottomNavBar({
    super.key,
    required this.currentIndex,

  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentNavItem = ref.watch(ActivitiesNavItemProvider);
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(ActivitiesBottomNavItem.values.length, (index) {
          final item = ActivitiesBottomNavItem.values[index];
          final isSelected = item == currentNavItem;

          return InkWell(
            onTap: () {
              ref.read(ActivitiesNavItemProvider.notifier).state = item;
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
        return Images.eventsNav;
      case 1:
        return Images.ticketsNav;
      case 2:
        return Images.favoritesNav;
      case 3:
        return Images.dashboardNav;
    }
  }

  String _getLabelForIndex(int index) {
    switch (index) {
      case 0:
        return 'Events';
      case 1:
        return 'Tickets';
      case 2:
        return 'Favorites';
      case 3:
        return 'Dashboard';
      default:
        return '';
    }
  }
}