import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import '../../../../../component_library/assets_names/images_names.dart';
import '../../../../../component_library/colors/app_colors.dart';
import '../../../../../component_library/custom_widgets/app_filled_button.dart';
import '../../../../../providers/emergency_hospitals_provider/clinics_without_appointment_provider.dart/emergency_hospitals_provider.dart';

class MentalHealthWidget extends ConsumerWidget {
  const MentalHealthWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(15.r),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            color: AppColors.healthResourcesTextBg,
          ),
          child: Text(
            "Find medical emergencies near you using the Quebec government's health resources directory. It lists 24/7 emergency rooms.",
            style: TextStyle(
              fontSize: 12.sp,
              color: AppColors.primaryColorTemp,
              fontWeight: FontWeight.w300,
            ),
          ),
        ),
        16.hb,
        Text(
          "Search by City or Postal Code",
          style: TextStyle(
            fontSize: 12.sp,
            color: AppColors.primaryColorTemp,
            fontWeight: FontWeight.w500,
          ),
        ),
        10.hb,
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
              hintText: 'Search here...',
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
        12.hb,
        Row(
          children: [
            Image.asset(Images.jobDetailLocation,height: 30.h,width: 30.w,),
            8.wb,
            Text(
              "Or, Finds by my current location",
              style: TextStyle(
                fontSize: 12.sp,
                color: AppColors.jobHoursText,
                decoration: TextDecoration.underline,
              ),
            ),
          ],
        ),
        20.hb,
        Text(
          "Available Emergency Hospital",
          style: TextStyle(
            fontSize: 16.sp,
            color: AppColors.primaryColorTemp,
            fontWeight: FontWeight.w600,
          ),
        ),
        16.hb,
        Consumer(
          builder: (context, ref, _) {
            final hospitals = ref.watch(emergencyHospitalsProvider);

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: List.generate(
                  hospitals.length,
                      (index) {
                    final hospital = hospitals[index];

                    return Padding(
                      padding: EdgeInsets.only(bottom: 14.h),
                      child: Container(
                        padding: EdgeInsets.all(10.r),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(12.r),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0xFFECEBEB),
                              blurRadius: 4,
                            )
                          ],
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 120.r,
                              width: 120.r,
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(8.r),
                                border: Border.all(
                                  color: AppColors.black.withOpacity(0.1),
                                ),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8.r),
                                child: CachedNetworkImage(
                                  imageUrl: hospital.image,
                                  fit: BoxFit.cover,
                                  errorWidget: (_, __, ___) {
                                    return const Icon(Icons.error);
                                  },
                                ),
                              ),
                            ),
                            12.wb,
                            SizedBox(
                              width: 194.w,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    hospital.title,
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.primaryColorTemp,
                                      letterSpacing: 0.2,
                                    ),
                                  ),
                                  10.hb,
                                  Row(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Image.asset(
                                        Images.locationBg,
                                        height: 25.r,
                                        width: 25.r,
                                      ),
                                      6.wb,
                                      SizedBox(
                                        width: 160.w,
                                        child: Text(
                                          maxLines: 2,
                                          hospital.address,
                                          style: TextStyle(
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.w400,
                                            color: AppColors.primaryColorTemp
                                                .withOpacity(0.6),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  10.hb,
                                  Row(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        Images.mapBg,
                                        height: 25.h,
                                        width: 25.w,
                                      ),
                                      6.wb,
                                      SizedBox(
                                        width: 160.w,
                                        child: Text(
                                          hospital.distance,
                                          style: TextStyle(
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.w400,
                                            color: AppColors.primaryColorTemp
                                                .withOpacity(0.6),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                  10.hb,
                                  Row(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.center,
                                    children: [
                                      // SvgPicture.asset(
                                      //   Images.phoneSvg,
                                      //   height: 18.r,
                                      //   width: 18.r,
                                      // ),
                                      Image.asset(
                                        Images.phoneBg,
                                        height: 25.r,
                                        width: 25.r,
                                      ),
                                      6.wb,
                                      SizedBox(
                                        width: 160.w,
                                        child: Text(
                                          hospital.phone,
                                          style: TextStyle(
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.w400,
                                            color: AppColors.primaryColorTemp
                                                .withOpacity(0.6),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),

                                  12.hb,
                                  AppFilledButton(
                                    height: 43.h,
                                    color: AppColors.primaryColor,
                                    width: 110,
                                    onTap: () {},
                                    title: 'Direct me here',
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
