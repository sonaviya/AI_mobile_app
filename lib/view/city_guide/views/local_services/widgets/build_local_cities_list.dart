import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../component_library/colors/app_colors.dart';
import '../../../../../providers/city_guide/local_services/quebec_cities_provider.dart';
import 'cities_widget.dart';

class BuildLocalCitiesList extends ConsumerWidget {
  final String selectedCity; // ✅ Make it final
  final WidgetRef ref; // ✅ Make it final

  const BuildLocalCitiesList({super.key, required this.selectedCity,required this.ref});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    return Column(
      children: [
        SizedBox(
          height: 50.h,
          child: InkWell(
            onTap: () {
              Future.delayed(Duration.zero, () {
                ref.read(citySearchProviderLocal.notifier).filterCities('');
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
                  return const CitiesWidget();
                },
              );
            },
            child: Container(
              alignment: Alignment.centerLeft,
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(
                  color: const Color(0xFFACB5BB),
                ),
              ),
              child: Text(
                selectedCity,
                style: TextStyle(
                  fontWeight: selectedCity != 'Select city'
                      ? FontWeight.w500
                      : FontWeight.w400,
                  fontSize: 14.sp,
                  color: selectedCity != 'Select city'
                      ? AppColors.black
                      : AppColors.hintGrey,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ),
        )
      ],
    );
  }
}
