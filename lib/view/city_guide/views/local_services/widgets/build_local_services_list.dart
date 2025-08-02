import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/city_guide/views/local_services/widgets/service_list_widget.dart';
import '../../../../../component_library/colors/app_colors.dart';

class BuildLocalServicesList extends ConsumerWidget {
  final String selectedService; // ✅ Make it final

  const BuildLocalServicesList({super.key, required this.selectedService});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              'Service',
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 14.sp,
                color: AppColors.textLightBlackColor,
              ),
            ),
            4.wb,
            Text(
              '*',
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 16.sp,
                color: AppColors.red,
              ),
            ),
          ],
        ),
        6.hb,
        Consumer(builder: (context, ref, _) {
          return InkWell(
            onTap: () {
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
                  return const ServiceListWidget();
                },
              );
            },
            child: Container(
              height: 50.h,
              alignment: Alignment.center,
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(
                  color: const Color(0xFFACB5BB),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: 248.w,
                    child: Text(
                      selectedService,
                      style: TextStyle(
                        fontWeight: selectedService != 'Select service'
                            ? FontWeight.w500
                            : FontWeight.w400,
                        fontSize: 14.sp,
                        color: selectedService != 'Select service'
                            ? AppColors.black
                            : AppColors.hintGrey,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.keyboard_arrow_down,
                    size: 24.r,
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}
