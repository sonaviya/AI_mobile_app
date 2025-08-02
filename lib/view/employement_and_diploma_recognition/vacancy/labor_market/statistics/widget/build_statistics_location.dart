import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../city_guide/views/points_of_service/widget/build_point_of_service_cities.dart';

class BuildStatisticsLocation extends StatelessWidget {
  final String? cityName;

  const BuildStatisticsLocation({super.key, this.cityName});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const SizedBox(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              height: 20.h,
              width: 20.h,
            ),
            BuildPointOfServiceCities(
                isActivitiesEvents: false,
                isActivitiesDashboard: false,
                isStatistics: true,
                isTrending: true,
                isSchool: false,
                selectedCity: cityName ?? 'Select city'),
            SizedBox(
              height: 20.h,
              width: 20.h,
            )
          ],
        ),
        const SizedBox(),
      ],
    );
  }
}
