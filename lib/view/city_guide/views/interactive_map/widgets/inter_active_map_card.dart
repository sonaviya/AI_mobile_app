import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import '../../../../../component_library/colors/app_colors.dart';
import '../../../../../models/place/place.dart';
import '../../../../../providers/city_guide/interactive_map_of_quebec/places_provider.dart';
import '../interactive_map_view.dart';
import 'filter_widget.dart';

class InteractiveMapCard extends ConsumerWidget {
  const InteractiveMapCard({
    required this.place,
    super.key,
  });

  final PlaceModel place;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedPlace = ref.watch(selectedPlaceProvider);

    return InkWell(
      borderRadius: BorderRadius.circular(12.r),
      onTap: () {
        if (place.type != "See More") {
          ref.read(selectedPlaceLatLngProvider.notifier).state = null;
          ref.read(selectedPlaceProvider.notifier).state = place;
        } else {
          showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
              ),
              builder: (context) {
                return const FilterWidget();
              });
        }
      },
      child: SizedBox(
        height: 90.h,
        width: 90.w,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height: 42.r,
              width: 42.r,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selectedPlace == place
                    ? const Color(0xFF407BFF)
                    : const Color(0xFFFFFFFF),
              ),
              child: place.icon != ""
                  ? Image.asset(place.icon,
                  height: 24.r,
                  width: 24.r,
                  color: selectedPlace == place
                      ? AppColors.white
                      : const Color(0xFF5F6368))
                  : const SizedBox(),
            ),
            8.hb,
            Expanded(
              child: Text(
                place.type,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    color: selectedPlace == place
                        ? const Color(0xFF407BFF)
                        : const Color(0xFF5F6368),
                    fontSize: 14.sp,
                    fontWeight: selectedPlace == place
                        ? FontWeight.w500
                        : FontWeight.w400),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}