import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/learning_french_language_%20test/learn_french_language/widgets/chapter_1_4_widget.dart';
import '../../../component_library/assets_names/images_names.dart';
import '../../../component_library/colors/app_colors.dart';


class Chapter14Screen extends ConsumerStatefulWidget {
  const Chapter14Screen({super.key});

  static String route = "Chapter12Screen";

  @override
  ConsumerState<Chapter14Screen> createState() => _Chapter14ScreenState();
}

class _Chapter14ScreenState extends ConsumerState<Chapter14Screen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding:
              EdgeInsets.symmetric(horizontal: 16.0.w, vertical: 8.0.h),
              child: Row(
                children: [
                  Image.asset(
                    Images.backArrowImg,
                    height: 24.h,
                    width: 24.w,
                  ),
                  8.wb,
                  Expanded(
                    flex: 9,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: 1 / 12,
                        backgroundColor: Colors.grey[300],
                        color: const Color(0xFF0D1F51),
                        minHeight: 12.h,
                      ),
                    ),
                  ),
                  8.wb,
                  Text("1/12",
                      style:
                      TextStyle(color: AppColors.black, fontSize: 12.sp)),
                ],
              ),
            ),
            16.hb,
            Text(
              "Complete the sentence",
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryColorTemp.withOpacity(0.8),
              ),
            ),
            24.hb,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0.w),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16.r),
                      child: Image.asset(
                        Images.sample1Img, // Replace with your image path
                        fit: BoxFit.cover,
                        height: 250.h,
                        width: double.infinity,
                      ),
                    ),
                    Positioned(
                      bottom: 16.h,
                      left: 40.w,
                      right: 40.w,
                      child: Container(
                        height: 40.h,
                        decoration: BoxDecoration(
                          color: AppColors.primaryColorTemp.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(30.r),
                        ),
                        padding: EdgeInsets.symmetric(
                            horizontal: 8.w, vertical: 8.h),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Image.asset(
                              Images.playIconImg,
                              height: 26.h,
                              width: 26.w,
                            ),
                            Expanded(
                              child: Slider(
                                value: 0.3,
                                onChanged: null,
                                activeColor: AppColors.white,
                                inactiveColor: Colors.grey,
                              ),
                            ),
                            Text(
                              "1x",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            24.hb,
            Image.asset(Images.imageImg,height: 15.h,width: 90.w,),
            12.hb,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 100.w),
              child: Row(
                children: [
                  Expanded(
                    child:
                    InkWell(
                      onTap: (){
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
                            return const Chapter14Widget();
                          },
                        );
                      },
                      child:
                      Container(
                        height: 40.h,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(
                                color: AppColors.black.withOpacity(0.1),
                                width: 1.5.w)),
                        child: Center(child: Text(
                          "M'applelle",
                          style: TextStyle(
                              color: AppColors.introTextColor.withOpacity(0.6),
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400),
                        ),),
                      ),
                    ),),
                  12.wb,
                  Expanded(
                      child: Container(
                        height: 40.h,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(
                                color: AppColors.black.withOpacity(0.1),
                                width: 1.5.w)),
                        child: Center(child: Text(
                          "mapple",
                          style: TextStyle(
                              color: AppColors.introTextColor.withOpacity(0.6),
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400),
                        ),),
                      ))
                ],
              ),
            ),
            16.hb,
          ],
        ),
      ),
    );
  }
}
