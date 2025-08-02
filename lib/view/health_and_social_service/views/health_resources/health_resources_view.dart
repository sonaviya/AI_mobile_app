import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/enums/health_resource_option.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/providers/health_resource_option_provider/health_resource_option_provider.dart';
import 'package:ir_mobile_app/view/health_and_social_service/views/health_resources/widgets/clinic_without_appointment_widget.dart';
import 'package:ir_mobile_app/view/health_and_social_service/views/health_resources/widgets/emergencies_widget.dart';
import 'package:ir_mobile_app/view/health_and_social_service/views/health_resources/widgets/mental_health_widget.dart';
import '../../../../component_library/assets_names/images_names.dart';
import '../../../../component_library/custom_widgets/app_bar/app_bar_with_arrow_icon_new.dart';

class HealthResourcesView extends ConsumerWidget {
  const HealthResourcesView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final option = ref.watch(healthResourceOptionProvider);
    return SingleChildScrollView(
      child: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 13.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppBarWithArrowIconNew(
              title: 'Health Resources',
            ),
            14.hb,
            SizedBox(
              height: 48.h,
              child: TextFormField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(100.r),
                    borderSide: BorderSide(
                      color: AppColors.jobSearchTextColor,
                      width: 1,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(100.r),
                    borderSide: BorderSide(
                      color: AppColors.jobSearchTextColor,
                      width: 1,
                    ),
                  ),
                  hintText: 'Search for services, places, or transport...',
                  hintStyle: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.black,
                  ),
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(13.w),
                    child: Container(
                      height: 16.h,
                      width: 16.w,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(
                            Images.searchPng,
                          ),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            15.hb,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(
                HealthResourceOption.values.length,
                (index) {
                  final item = HealthResourceOption.values[index];
                  final isSelected = option == item;

                  return InkWell(
                    borderRadius: BorderRadius.circular(12.r),
                    onTap: () {
                      ref.read(healthResourceOptionProvider.notifier).state = item;
                    },
                    child: Container(
                      width: 108.w,
                      height: 82.h,
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            item.imagePath,
                            height: 28.r,
                            width: 28.r,
                            color: isSelected
                                ? AppColors.jobHoursText
                                : AppColors.jobNavTextColor,
                          ),
                          8.hb,
                          Text(
                            item.name,
                            style: TextStyle(
                              fontSize: 12.sp,
                              color:isSelected
                                  ? AppColors.jobHoursText
                                  : AppColors.jobNavTextColor,
                              fontWeight: FontWeight.w400,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          4.hb,
                          // item.name == 'Mental Health'
                          //     ? Align(
                          //   alignment: Alignment.centerRight,
                          //       child: Container(
                          //           padding: EdgeInsets.all(2.w),
                          //           decoration: BoxDecoration(
                          //             color: AppColors.red,
                          //             borderRadius: BorderRadius.circular(30.r),
                          //           ),
                          //           // child: Text(
                          //           //   'Soon',
                          //           //   style: TextStyle(
                          //           //     fontSize: 7.sp,
                          //           //     color: AppColors.black,
                          //           //     fontWeight: FontWeight.w500,
                          //           //   ),
                          //           //   textAlign: TextAlign.center,
                          //           // ),
                          //         ),
                          //     )
                          //     : const SizedBox(),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            16.hb,
            if (option.isClinicAppointment) const ClinicWithoutAppointmentWidget(),
            if (option.isEmergencies) const EmergenciesWidget(),
            if (option.isMentalHealth) const MentalHealthWidget(),
          ],
        ),
      ),
    );
  }
}
