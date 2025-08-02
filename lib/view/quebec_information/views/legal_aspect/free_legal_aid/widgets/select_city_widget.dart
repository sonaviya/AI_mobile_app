import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/strings/app_strings.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/providers/cities_provider/cities_provider.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../../../component_library/custom_widgets/searchbar_widget.dart';
import '../../../../../../providers/community_filter_provider/community_filter_provider.dart';

class SelectCityWidget extends ConsumerWidget {
  const SelectCityWidget({this.title, super.key});

  final String? title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final citiesAsyncValue = ref.watch(citiesTProvider);
    final searchQuery = ref.watch(searchQueryProvider);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          24.hb,
          Text(

            title ?? 'Find Transportation',
            style: TextStyle(

              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryColorTemp,
            ),
          ),
          16.hb,
          CustomSearchBarWidget(
            hintText: 'Search for a city...',
            onChanged: (query) {
              ref.read(searchQueryProvider.notifier).state =
                  query; // Update search query
            },
          ),
          12.hb,
          if (title == "Location")
            Column(
              children: [
                Row(
                  children: [
                    CircleAvatar(
                        radius: 12.r,
                        backgroundColor:
                            AppColors.primaryColorTemp.withOpacity(0.05),
                        child: Image.asset(
                          Images.locationIcon,
                          height: 16.h,
                          width: 16.w,
                          color: AppColors.primaryColorTemp.withOpacity(0.6),
                        )),
                    6.wb,
                    Text(
                      "Finds by my current location",
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.primaryColorTemp,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
                12.hb,
              ],
            ),
          citiesAsyncValue.when(
            data: (cities) {
              final filteredCities = cities.where((city) {
                return city.name!
                    .toLowerCase()
                    .contains(searchQuery.toLowerCase());
              }).toList();

              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: List.generate(
                    filteredCities.length,
                    (index) {
                      final city = filteredCities[index];
                      return InkWell(
                        onTap: () {
                          ref.read(selectedCityProvider.notifier).state = city;
                          Navigator.pop(context);
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 10.h),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                city.name ?? 'Unknown City',
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.primaryColorTemp,
                                  letterSpacing: 0.6,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
            loading: () => Flexible(
              child: Shimmer.fromColors(
                baseColor: Colors.grey.shade100,
                highlightColor: Colors.grey.shade300,
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: 10,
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
            error: (error, stackTrace) => Center(
              child: Text(
                'Failed to load cities: $error',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Colors.red,
                ),
              ),
            ),
          ),
          if (title == "Location")
            AppFilledButton(
              onTap: () {
                Navigator.pop(context);
              },
              title: AppStrings.searchTxt,
              height: 32.h,
              radius: 8.r,
              textSize: 12.sp,
            ),
          16.hb,
        ],
      ),
    );
  }
}
