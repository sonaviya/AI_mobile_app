import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/enums/bottom_nav_item.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/providers/nav_item_provider/nav_item_provider.dart';

import '../../../component_library/assets_names/images_names.dart';

class BottomNavBar extends ConsumerWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentNavItem = ref.watch(navItemProvider);

    return Container(
      padding: EdgeInsets.symmetric(vertical: 9.h),
      color: AppColors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: List.generate(
          BottomNavItem.values.length,
          (index) {
            final item = BottomNavItem.values[index];
            final isSelected = item == currentNavItem;

            return InkWell(
              onTap: () {
                ref.read(navItemProvider.notifier).state = item;
              },
              child: Column(
                children: [
                  CircleAvatar(
                    backgroundColor: isSelected
                        ? index == 2
                            ? AppColors.white
                            : AppColors.primaryColor
                        : AppColors.white,
                    child: Image.asset(
                      item.iconPath,
                      color: isSelected
                          ? index == 2
                              ? AppColors.primaryColor
                              : AppColors.white
                          : AppColors.primaryColor,
                      height: 20.r,
                      width: 20.r,
                    ),
                  ),
                  8.hb,
                  Text(
                    item.name,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: isSelected
                          ? AppColors.white
                          // : AppColors.primaryColor
                          : AppColors.primaryColor.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class CustomBottomNavBar extends ConsumerWidget {
  final int currentIndex;

  // final Function(int) onItemSelected;

  const CustomBottomNavBar({
    Key? key,
    required this.currentIndex,
    // required this.onItemSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentNavItem = ref.watch(navItemProvider);
    print("Current item --> ${currentNavItem}");
    return Container(

      padding: EdgeInsets.symmetric(vertical: 10.h),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(BottomNavItem.values.length, (index) {
          final isCenterItem = index == 2;
          final item = BottomNavItem.values[index];
          final isSelected = item == currentNavItem;
          if (isCenterItem) {
            return InkWell(
              onTap: () {
                ref.read(navItemProvider.notifier).state = item;
              },
              child: Container(
                  height: 27.h,
                  width: 27.w,
                  decoration: BoxDecoration(
                    // color:
                    //     isSelected ? const Color(0xFF0D1F51) : Colors.grey[200],
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Image.asset(
                    Images.addImg,

                  )),
            );
          }
          return InkWell(
            onTap: () {
              ref.read(navItemProvider.notifier).state = item;
            },
            child: Column(
              children: [
                CircleAvatar(
                  radius: 15.r,
                  backgroundColor:
                      isSelected ?   AppColors.textLightBlackColor1 : AppColors.white,
                  child: Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: Image.asset(
                      _getIconForIndex(index),
                      height: 18.h,
                      width: 18.w,
                      color: isSelected
                          ? AppColors.white
                          : AppColors.textLightBlackColor1,
                    ),
                  ),
                ),
                4.hb,
                Text(
                  _getLabelForIndex(index),
                  style: TextStyle(
                    color: isSelected
                        ? AppColors.textLightBlackColor
                        : AppColors.textLightBlackColor.withOpacity(0.6),
                    fontSize: 12.sp,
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
        return Images.navHome;
      case 1:
        return Images.navCalendar;
      case 2:
        return Images.addImg; // This is for the center item.
      case 3:
        return Images.navNotification;
      case 4:
        return Images.navProfile;
      default:
        return Icons.help;
    }
  }

  String _getLabelForIndex(int index) {
    switch (index) {
      case 0:
        return 'Home';
      case 1:
        return 'Calendar';
      case 3:
        return 'Notification';
      case 4:
        return 'Profile';
      default:
        return '';
    }
  }
}
