import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import '../../../../../component_library/custom_widgets/custom_text_field/custom_text.dart';
import 'find_food_assistance_search_widget.dart';

class FindFoodAssistanceWidget extends ConsumerWidget {

  const FindFoodAssistanceWidget({super.key});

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
              height: 120.h, // Fixed height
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
              child: InkWell(onTap: (){
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => const FindFoodAssistanceSearchWidget()));
              },

                child: Center(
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
                        hintText: 'Find area for food assistance here...',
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
              ),
            ),
          ),
        ],
      ),
    );


  }
}
