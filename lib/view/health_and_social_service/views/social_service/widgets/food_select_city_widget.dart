import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/providers/cities_provider/cities_provider.dart';
import 'package:ir_mobile_app/view/quebec_information/widgets/search_bar_widget.dart';

class FoodSelectCityWidget extends ConsumerWidget {
  const FoodSelectCityWidget({this.title, super.key});

  final String? title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCity = ref.watch(selectedCityProvider);
    final citiesAsyncValue = ref.watch(citiesTProvider);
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
          SizedBox(
            height: 36.h,
            child: const SearchBarWidget(
              hintText: 'Search City',
              mainAxisAlignment: MainAxisAlignment.start,
            ),
          ),
          24.hb,
          citiesAsyncValue.when(
            data: (cities) => SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: List.generate(
                  cities.length,
                  (index) {
                    final city = cities[index];
                    final isSelected = selectedCity?.name == city.name;
                    return InkWell(
                      onTap: () {
                        // Update the selected city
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
                            //
                            // Text(
                            //   'QuebecQc, Canada',
                            //   style: TextStyle(
                            //     fontSize: 12.sp,
                            //     fontWeight: FontWeight.w400,
                            //     color: AppColors.primaryColorTemp.withOpacity(.6),
                            //   ),
                            // ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stackTrace) => Center(
              child: Text(
                'Failed to load cities: $error',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Colors.red,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
