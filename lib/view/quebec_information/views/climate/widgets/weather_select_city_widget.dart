// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
// import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
// import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
// import 'package:ir_mobile_app/component_library/strings/app_strings.dart';
// import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
// import 'package:ir_mobile_app/providers/cities_provider/cities_provider.dart';
// import 'package:shimmer/shimmer.dart';
// import '../../../../../../component_library/custom_widgets/searchbar_widget.dart';
// import '../../../../../../providers/community_filter_provider/community_filter_provider.dart';
//
// class WeatherSelectCityWidget extends ConsumerWidget {
//   const WeatherSelectCityWidget({this.title, super.key});
//
//   final String? title;
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final selectedCountry = ref.watch(selectedWeatherCountryProvider);
//     final selectedCity = ref.watch(selectedWeatherCityProvider);
//     final countriesAsyncValue = ref.watch(weatherCountryProvider);
//     final citiesAsyncValue =
//         ref.watch(weatherCitiesProvider(selectedCountry ?? ''));
//     final searchQuery = ref.watch(searchQueryProvider);
//
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 16.w),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           24.hb,
//           Text(
//             title ?? 'Find Transportation',
//             style: TextStyle(
//               fontSize: 12.sp,
//               fontWeight: FontWeight.w600,
//               color: AppColors.primaryColorTemp,
//             ),
//           ),
//           16.hb,
//           if (selectedCountry == null)
//             CustomSearchBarWidget(
//               hintText: 'Search for a country...',
//               onChanged: (query) {
//                 ref.read(searchQueryProvider.notifier).state =
//                     query; // Update search query
//               },
//             ),
//           12.hb,
//           if (title == "Location")
//             Column(
//               children: [
//                 Row(
//                   children: [
//                     CircleAvatar(
//                         radius: 12.r,
//                         backgroundColor:
//                             AppColors.primaryColorTemp.withOpacity(0.05),
//                         child: Image.asset(
//                           Images.locationIcon,
//                           height: 16.h,
//                           width: 16.w,
//                           color: AppColors.primaryColorTemp.withOpacity(0.6),
//                         )),
//                     6.wb,
//                     Text(
//                       "Finds by my current location",
//                       style: TextStyle(
//                         fontSize: 12.sp,
//                         fontWeight: FontWeight.w400,
//                         color: AppColors.primaryColorTemp,
//                         decoration: TextDecoration.underline,
//                       ),
//                     ),
//                   ],
//                 ),
//                 12.hb,
//               ],
//             ),
//           if (selectedCountry != null)
//             Padding(
//               padding: EdgeInsets.symmetric(vertical: 8.h),
//               child: Text(
//                 selectedCountry,
//                 style: TextStyle(
//                   fontSize: 14.sp,
//                   fontWeight: FontWeight.w600,
//                   color: AppColors.primaryColorTemp,
//                 ),
//               ),
//             )
//           else
//             Expanded(
//               child: countriesAsyncValue.when(
//                 data: (countries) {
//                   // Filter cities based on search query
//                   final filteredCountry = countries
//                       .where((country) => country
//                           .toLowerCase()
//                           .contains(searchQuery.toLowerCase()))
//                       .toList();
//                   return SingleChildScrollView(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: List.generate(
//                         filteredCountry.length,
//                         (index) {
//                           final country = filteredCountry[index];
//                           return InkWell(
//                             onTap: () {
//                               ref
//                                   .read(selectedWeatherCountryProvider.notifier)
//                                   .state = country;
//                             },
//                             child: Container(
//                               padding: EdgeInsets.symmetric(vertical: 10.h),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     country ?? 'Unknown City',
//                                     style: TextStyle(
//                                       fontSize: 12.sp,
//                                       fontWeight: FontWeight.w600,
//                                       color: AppColors.primaryColorTemp,
//                                       letterSpacing: 0.6,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//                   );
//                 },
//                 loading: () => Flexible(
//                   child: Shimmer.fromColors(
//                     baseColor: Colors.grey.shade100,
//                     highlightColor: Colors.grey.shade300,
//                     child: ListView.builder(
//                       shrinkWrap: true,
//                       itemCount: 10,
//                       itemBuilder: (context, index) {
//                         return Padding(
//                           padding: EdgeInsets.all(8.0.w),
//                           child: Row(
//                             children: [
//                               10.wb,
//                               Expanded(
//                                 child: Container(
//                                   height: 15.h,
//                                   decoration: BoxDecoration(
//                                       color: AppColors.darkGrey,
//                                       borderRadius: BorderRadius.circular(5.r)),
//                                   width: double.infinity,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//                 ),
//                 error: (error, stackTrace) => Center(
//                   child: Text(
//                     'Failed to load cities: $error',
//                     style: TextStyle(
//                       fontSize: 12.sp,
//                       color: Colors.red,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           12.hb,
//           if (selectedCountry != null)
//             CustomSearchBarWidget(
//               hintText: 'Search for a city...',
//               onChanged: (query) {
//                 ref.read(searchCityQueryProvider.notifier).state =
//                     query; // Update search query
//               },
//             ),
//           if (selectedCountry != null)
//             Expanded(
//               child: citiesAsyncValue.when(
//                 data: (cities) {
//                   // Filter cities based on search query
//                   final filteredCountry = cities
//                       .where((city) => city
//                           .toLowerCase()
//                           .contains(searchQuery.toLowerCase()))
//                       .toList();
//                   return SingleChildScrollView(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: List.generate(
//                         filteredCountry.length,
//                         (index) {
//                           final city = filteredCountry[index];
//                           return InkWell(
//                             onTap: () {
//                               ref
//                                   .read(selectedWeatherCityProvider.notifier)
//                                   .state = city;
//                             },
//                             child: Container(
//                               padding: EdgeInsets.symmetric(vertical: 10.h),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     city ?? 'Unknown City',
//                                     style: TextStyle(
//                                       fontSize: 12.sp,
//                                       fontWeight: FontWeight.w600,
//                                       color: AppColors.primaryColorTemp,
//                                       letterSpacing: 0.6,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//                   );
//                 },
//                 loading: () => Flexible(
//                   child: Shimmer.fromColors(
//                     baseColor: Colors.grey.shade100,
//                     highlightColor: Colors.grey.shade300,
//                     child: ListView.builder(
//                       shrinkWrap: true,
//                       itemCount: 10,
//                       itemBuilder: (context, index) {
//                         return Padding(
//                           padding: EdgeInsets.all(8.0.w),
//                           child: Row(
//                             children: [
//                               10.wb,
//                               Expanded(
//                                 child: Container(
//                                   height: 15.h,
//                                   decoration: BoxDecoration(
//                                       color: AppColors.darkGrey,
//                                       borderRadius: BorderRadius.circular(5.r)),
//                                   width: double.infinity,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//                 ),
//                 error: (error, stackTrace) => Center(
//                   child: Text(
//                     'Failed to load cities: $error',
//                     style: TextStyle(
//                       fontSize: 12.sp,
//                       color: Colors.red,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           if (title == "Location")
//             AppFilledButton(
//               onTap: () {
//                 Navigator.pop(context);
//               },
//               title: AppStrings.searchTxt,
//               height: 32.h,
//               radius: 8.r,
//               textSize: 12.sp,
//             ),
//           16.hb,
//         ],
//       ),
//     );
//   }
// }
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import '../../../../../component_library/colors/app_colors.dart';
import '../../../../../providers/cities_provider/cities_provider.dart';

class WeatherSelectCityWidget extends ConsumerStatefulWidget {
  WeatherSelectCityWidget(
      {super.key,
      this.selectedWeatherCityProviderTemp,
      this.onCitySelected,
      this.isAvailable});

  StateProvider<String?>? selectedWeatherCityProviderTemp;
  final ValueChanged<String>? onCitySelected;
  bool? isAvailable;

  @override
  WeatherSelectCityWidgetState createState() => WeatherSelectCityWidgetState();
}

class WeatherSelectCityWidgetState
    extends ConsumerState<WeatherSelectCityWidget> {
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce; // Timer for debouncing

  @override
  void dispose() {
    _searchController.dispose();
    _debounce?.cancel(); // Cancel the debounce timer when disposing
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final citySuggestions = ref.watch(citySearchProvider);

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          SizedBox(
            // height: 45.h,
            child: TextField(
              controller: _searchController, // ✅ Persistent Controller
              onChanged: (input) {
                if (_debounce?.isActive ?? false)
                  _debounce?.cancel(); // Cancel any previous debounce timer

                if (input.length >= 3) {
                  // Check if input has at least 3 characters
                  _debounce = Timer(const Duration(milliseconds: 500), () {
                    // After 500ms of inactivity, trigger the API call
                    ref
                        .read(citySearchProvider.notifier)
                        .getCitySuggestions(input);
                  });
                } else {
                  ref
                      .read(citySearchProvider.notifier)
                      .clearSuggestions(); // Clear suggestions if input is less than 3 characters
                }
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
            child: ListView.builder(
              itemCount: citySuggestions.length,
              itemBuilder: (context, index) {
                final suggestion = citySuggestions[index];
                return ListTile(
                  leading: const Icon(Icons.location_city),
                  title: Text(suggestion),
                  onTap: () async {
                    _searchController.text =
                        suggestion; // ✅ Preserve selected text
                    ref
                            .read(widget.selectedWeatherCityProviderTemp!.notifier)
                            .state =
                        suggestion.split(',')[0].replaceAllMapped(
                            RegExp(r'([a-z])([A-Z])'), (match) {
                      return '${match.group(1)} ${match.group(2)}';
                    });
                    // Add the null check for onCitySelected before calling it
                    if (widget.onCitySelected != null) {
                      widget.onCitySelected!(suggestion
                          .split(',')[0]
                          .replaceAllMapped(RegExp(r'([a-z])([A-Z])'), (match) {
                        return '${match.group(1)} ${match.group(2)}';
                      }));
                    }
                    ref.read(citySearchProvider.notifier).clearSuggestions();
                    Navigator.pop(context);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
