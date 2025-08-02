import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_outlined_button.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import '../../../../../models/place/place.dart';
import '../../../../../models/review/review_model.dart';
import '../../../../../providers/city_guide/interactive_map_of_quebec/places_provider.dart';
import '../../../../../providers/city_guide/interactive_map_of_quebec/selected_filter_provider.dart';
import '../interactive_map_view.dart';

class FilterWidget extends ConsumerWidget {
  const FilterWidget({super.key});

  /// List of all filter categories and their options.
  final Map<String, List<String>> filterCategories = const {
    "Food & Drink": [
      "Restaurants",
      "Dessert",
      "Bars",
      "Takeout",
      "Coffee",
      "Delivery",
      "Brunch"
    ],
    "Things to do": [
      "Attractions",
      "Live music",
      "Parks",
      "Movies",
      "Gyms",
      "Museums",
      "Art",
      "Libraries",
      "Nightlife"
    ],
    "Shopping": [
      "Groceries",
      "Shopping center",
      "Beauty supplies",
      "Electronics",
      "Car dealers",
      "Sporting goods",
      "Home & garden",
      "Convenience",
      "Apparel"
    ],
    "Services": [
      "Hotels",
      "Charging station",
      "ATMs",
      "Gas",
      "Beauty salons",
      "Hospitals",
      "Parking",
      "Car wash",
      "Car repair",
      "Pharmacies",
      "Dry cleaning"
    ],
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedFilter = ref.watch(selectedFilterProvider);
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
        ),
      ),
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.8,
        maxChildSize: 0.9,
        minChildSize: 0.6,
        builder: (context, scrollController) {
          return SingleChildScrollView(
            controller: scrollController,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  8.hb,
                  Row(
                    children: [
                      Icon(
                        Icons.arrow_back_ios_new_rounded,
                        size: 20.r,
                      ),
                      const Spacer(),
                      Center(
                        child: Text(
                          "Filter Categories",
                          style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.primaryColorTemp),
                        ),
                      ),
                      const Spacer(),
                    ],
                  ),
                  30.hb,
                  ...filterCategories.entries.map((entry) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          entry.key,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.primaryColorTemp,
                          ),
                        ),
                        14.hb,
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: entry.value.map((filter) {
                            final isSelected = selectedFilter == filter;
                            return ChoiceChip(
                              padding: EdgeInsets.all(16.w),
                              label: Text(
                                filter,
                                style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: isSelected
                                        ? FontWeight.w500
                                        : FontWeight.w400,
                                    color: isSelected
                                        ? Colors.black
                                        : const Color(0xFF868686)),
                              ),
                              selected: isSelected,
                              onSelected: (_) {
                                ref
                                    .read(selectedFilterProvider.notifier)
                                    .selectFilter(filter);
                              },
                              selectedColor: const Color(0xFFF2F6FF),
                              backgroundColor: const Color(0xFFF7F7F7),
                            );
                          }).toList(),
                        ),
                        20.hb,
                      ],
                    );
                  }),
                  20.hb,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: AppOutlinedButton(
                          height: 42.h,
                          radius: 100.r,
                          textSize: 14.sp,
                          color: const Color(0xFF001E75),
                          onTap: () {
                            ref
                                .read(selectedFilterProvider.notifier)
                                .clearFilters();
                          },
                          title: "Clear all filters",
                        ),
                      ),
                      8.wb,
                      Expanded(
                        child: AppFilledButton(
                          height: 50.h,
                          radius: 100.r,
                          textSize: 14.sp,
                          onTap: () {
                            final placeModel = PlaceModel(
                              type: selectedFilter!,
                              address: '',
                              icon: '',
                              name: '',
                              phone: '',
                              images: [],
                              keywords: [],
                              rating: 0.0,
                              reviews: [
                                ReviewModel(
                                  id: 0,
                                  userImage: '',
                                  username: '',
                                  date: '',
                                  comments: '',
                                  rating: 4.5,
                                  gallery: [''],
                                ),
                              ],
                              time: '',
                            );
                            ref
                                .read(selectedPlaceLatLngProvider.notifier)
                                .state = null;
                            ref.read(selectedPlaceProvider.notifier).state =
                                placeModel;
                            Navigator.pop(context);
                          },
                          color: const Color(0xFF001E75),
                          title:
                              "Apply filters (${selectedFilter != null ? 1 : 0})",
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
