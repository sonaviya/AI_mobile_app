import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../../../component_library/colors/app_colors.dart';
import '../../../../../../providers/cities_provider/cities_provider.dart';
import '../../../../../providers/city_guide/local_services/quebec_cities_provider.dart';
import '../../../../../providers/city_guide/point_of_interest/canada_cities_provider.dart';

class AvailableActivitiesCitiesWidget extends ConsumerStatefulWidget {
  AvailableActivitiesCitiesWidget(
      {super.key,
      this.isCityGuidHome,
      this.isActivitiesDashboard,
      this.isActivitiesEvents,
      required this.isSchool,
      required this.isTrending,
      required this.isStatistics});

  bool? isCityGuidHome;
  bool? isActivitiesDashboard;
  bool? isActivitiesEvents;
  bool? isSchool;
  bool? isTrending;
  bool? isStatistics;

  @override
  AvailableActivitiesCitiesWidgetState createState() =>
      AvailableActivitiesCitiesWidgetState();
}

class AvailableActivitiesCitiesWidgetState
    extends ConsumerState<AvailableActivitiesCitiesWidget> {
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final cities = ref.watch(citySearchProviderAvailableActivities);
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          SizedBox(
            height: 45.h,
            child: TextField(
              controller: _searchController, // ✅ Persistent Controller
              onChanged: (input) {
                ref
                    .read(citySearchProviderAvailableActivities.notifier)
                    .filterCities(input);
              },
              decoration: InputDecoration(
                hintText: "Search for a city",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(30.r)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.primaryColorTemp),
                  borderRadius: BorderRadius.all(Radius.circular(30.r)),
                ),
                focusColor: AppColors.primaryColorTemp,
                prefixIcon: const Icon(Icons.search),
              ),
            ),
          ),
          16.hb,
          Expanded(
            child: cities.isNotEmpty
                ? ListView.builder(
                    itemCount: cities.length,
                    itemBuilder: (context, index) {
                      final suggestion = cities[index];
                      return ListTile(
                        leading: const Icon(Icons.location_city),
                        title: Text(suggestion),
                        onTap: () {
                          if (widget.isSchool == true) {
                            ref.read(selectSchoolCity.notifier).state =
                                suggestion;
                            Navigator.pop(context);
                          } else if (widget.isTrending == true) {
                            ref.read(selectTrendingCity.notifier).state =
                                suggestion;
                            Navigator.pop(context);
                          } else if (widget.isStatistics == true) {
                            ref.read(selectStatisticCity.notifier).state =
                                suggestion;
                            Navigator.pop(context);
                          } else if (widget.isActivitiesDashboard == true) {
                            ref
                                .read(
                                    selectCityActivitiesDashboardCity.notifier)
                                .state = suggestion;
                            Navigator.pop(context);
                          } else if (widget.isActivitiesEvents == true) {
                            ref
                                .read(selectCityActivitiesEventsCity.notifier)
                                .state = suggestion;
                            Navigator.pop(context);
                          } else {
                            widget.isCityGuidHome == true
                                ? ref
                                    .read(
                                        selectedCityGuideHomeProvider.notifier)
                                    .state = suggestion
                                : ref
                                    .read(selectAvailableActivityCity.notifier)
                                    .state = suggestion;
                            Navigator.pop(context);
                          }
                        },
                      );
                    },
                  )
                : Shimmer.fromColors(
                    baseColor: Colors.grey.shade100,
                    highlightColor: Colors.grey.shade300,
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: 15,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.all(8.0.w),
                          child: Row(
                            children: [
                              10.wb,
                              Expanded(
                                child: Container(
                                  height: 15.h,
                                  decoration: BoxDecoration(
                                      color: AppColors.darkGrey,
                                      borderRadius: BorderRadius.circular(5.r)),
                                  width: double.infinity,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
