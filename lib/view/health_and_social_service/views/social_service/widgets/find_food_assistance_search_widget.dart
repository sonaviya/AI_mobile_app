import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import '../../../../../component_library/custom_widgets/app_filled_button.dart';
import '../../../../../component_library/custom_widgets/custom_text_field/custom_text.dart';
import '../../../../../providers/clinics_without_appointment_provider/clinics_without_appointment_provider.dart/clinics_without_appointment_provider.dart';

class FindFoodAssistanceSearchWidget extends ConsumerWidget {

  const FindFoodAssistanceSearchWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    Widget buildHeathHeader() {
      return
        Padding(
          padding:  EdgeInsets.symmetric(horizontal: 10.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: () {
                  Get.back();
                },
                child: Icon(
                  Icons.arrow_back_ios_new_rounded,
                  size: 20.r,
                ),
              ),
              CustomText(
                title: "Find Food Assistance",
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                textColor: AppColors.textLightBlackColor,
              ),
              SizedBox(
                height: 30.sp,
                width: 30.sp,
              )
            ],
          ),
        );
    }
    return Scaffold(
      body: Stack(
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: Image.asset(
              Images.quebecMapBg,
              width: MediaQuery.of(context).size.width, // Make it full width
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: 50.h,
            right: 0.w,
            left: 0.w,
            child: buildHeathHeader(),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 500.h, // Fixed height
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20.r),
                  topRight: Radius.circular(20.r),
                ),
                boxShadow:  [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 8.r,
                    spreadRadius: 2,
                    offset: const Offset(0, -3), // Lift shadow upwards
                  ),
                ],
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Center(
                      child: SizedBox(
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
                            hintText: 'Quebec City, Montreal',
                            hintStyle: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.black,
                            ),
                            prefixIcon: Padding(
                              padding: EdgeInsets.all(13.w),
                              child: Image.asset(
                                Images.searchPng,
                                width: 16.w,
                                height: 16.h,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    16.hb,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "9 Food Assistance Found",
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: AppColors.primaryColorTemp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          "View All",
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: AppColors.jobNavTextColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    16.hb,
                    Consumer(
                      builder: (context, ref, _) {
                        final clinics = ref.watch(clinicsWithoutAppointmentProvider);
                        return SingleChildScrollView(
                          physics: const BouncingScrollPhysics(),
                          child: Column(
                            children: List.generate(
                              clinics.length,
                                  (index) {
                                final clinic = clinics[index];
                
                                return Padding(
                                  padding: EdgeInsets.only(bottom: 14.h),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        height: 100.r,
                                        width: 100.r,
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
                                            imageUrl: clinic.image,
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
                                              clinic.title,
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
                                                    clinic.address,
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
                                                    clinic.distance,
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
                                                    clinic.phone,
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
                                              textSize: 13.sp,
                                              height: 43.h,
                                              color: AppColors.primaryColor,
                                              width: 130.w,
                                              onTap: () {},
                                              title: 'Direct me here',
                                            ),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );


  }
}
