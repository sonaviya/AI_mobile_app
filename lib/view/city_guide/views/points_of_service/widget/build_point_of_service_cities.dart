import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import '../../../../../component_library/assets_names/images_names.dart';
import '../../../../../component_library/colors/app_colors.dart';
import '../../../../../providers/city_guide/point_of_interest/canada_cities_provider.dart';
import 'available_activities_cities.dart';

class BuildPointOfServiceCities extends ConsumerWidget {
  final String selectedCity;
  final bool isSchool;
  final bool isTrending;
  final bool isStatistics;
  final bool isActivitiesDashboard;
  final bool isActivitiesEvents;

  const BuildPointOfServiceCities(
      {super.key,
      required this.selectedCity,
      required this.isActivitiesDashboard,
      required this.isSchool,
      required this.isTrending,
      required this.isStatistics,
      required this.isActivitiesEvents});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          height: 20.h,
          width: 20.h,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 12.r,
              backgroundColor: const Color(0xFFE7EFFF),
              child: Image.asset(
                Images.locationFillIcon,
                height: 12.h,
                width: 12.w,
                color: AppColors.primaryColorTemp.withOpacity(0.6),
              ),
            ),
            5.wb,
            InkWell(
              onTap: () {
                Future.delayed(Duration.zero, () {
                  ref
                      .read(citySearchProviderAvailableActivities.notifier)
                      .filterCities('');
                });
                showModalBottomSheet(
                  context: context,
                  scrollControlDisabledMaxHeightRatio: 0.9,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(16.r),
                      topRight: Radius.circular(16.r),
                    ),
                  ),
                  builder: (context) {
                    return AvailableActivitiesCitiesWidget(
                        isActivitiesDashboard: isActivitiesDashboard,
                        isActivitiesEvents: isActivitiesEvents,
                        isStatistics: isStatistics,
                        isTrending: isTrending,
                        isCityGuidHome: false,
                        isSchool: isSchool);
                  },
                );
              },
              child: Row(
                children: [
                  Text(
                    selectedCity,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: const Color(0xFF5F6368),
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Icon(
                    Icons.arrow_drop_down,
                    size: 30.w,
                    color: const Color(0xFF5F6368),
                  ),
                ],
              ),
            )
          ],
        ),
        SizedBox(
          height: 20.h,
          width: 20.h,
        )
      ],
    );
  }
}
