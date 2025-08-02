import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../../component_library/colors/app_colors.dart';
import '../../../../../providers/cities_provider/cities_provider.dart';
import '../../../../../providers/city_guide/local_services/quebec_cities_provider.dart';

class CitiesWidget extends ConsumerStatefulWidget {
  const CitiesWidget({super.key});

  @override
  CitiesWidgetState createState() =>
      CitiesWidgetState();
}

class CitiesWidgetState
    extends ConsumerState<CitiesWidget> {
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final cities = ref.watch(citySearchProviderLocal);
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          SizedBox(
            height: 45.h,
            child: TextField(
              controller: _searchController, // ✅ Persistent Controller
              onChanged: (input) {
                ref.read(citySearchProviderLocal.notifier).filterCities(input);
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
                          ref.read(selectedCityGuideProvider.notifier).state =
                              suggestion;
                          Navigator.pop(context);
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
