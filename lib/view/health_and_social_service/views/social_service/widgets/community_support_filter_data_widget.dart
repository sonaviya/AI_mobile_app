import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/providers/community_filter_data_provider/community_filter_data_provider.dart';
import '../../../../../component_library/custom_widgets/app_bar/app_bar_with_arrow_icon_new.dart';
import 'community_filter_widget.dart';

class CommunitySupportFilterDataWidget extends ConsumerWidget {
  const CommunitySupportFilterDataWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 10.w,vertical: 40.h),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppBarWithArrowIconNew(
                title: 'Find Community Support',
              ),
              20.hb,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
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
                          hintText: 'Search job here...',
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
                  ),
                  12.wb,
                  Image.asset(Images.filterCircle,height: 50.h,width: 50.h,),
                ],
              ),
              // Row(
              //   children: [
              //     Text(
              //       'Filter result : ',
              //       style: TextStyle(
              //         fontSize: 12.sp,
              //         fontWeight: FontWeight.w400,
              //         color: AppColors.primaryColorTemp.withOpacity(0.6),
              //       ),
              //     ),
              //     Text(
              //       '2',
              //       style: TextStyle(
              //         fontSize: 12.sp,
              //         fontWeight: FontWeight.w600,
              //         color: AppColors.primaryColorTemp,
              //       ),
              //     ),
              //   ],
              // ),
              18.hb,
              Consumer(
                builder: (context, ref, _) {
                  final communityFilterData = ref.watch(communityFilterDataProvider);

                  return SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children: List.generate(
                        communityFilterData.length,
                            (index) {
                          final communityFilter = communityFilterData[index];

                          return Padding(
                            padding: EdgeInsets.only(bottom: 14.h),
                            child: Container(
                              padding: EdgeInsets.all(12.r),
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
                                children: [
                                  SizedBox(
                                    height: 120.r,
                                    width: 120.r,
                                    child: CachedNetworkImage(
                                      imageUrl: communityFilter.image,
                                      errorWidget: (_, __, ___) {
                                        return const Icon(Icons.error);
                                      },
                                    ),
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          communityFilter.title,
                                          style: TextStyle(
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.primaryColorTemp,
                                            letterSpacing: 0.2,
                                          ),
                                        ),
                                        12.hb,
                                        Row(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                          children: [
                                            Image.asset(height: 28.h,
                                              width: 28.w,
                                              Images.locationBg,
                                            ),
                                            6.wb,
                                            SizedBox(
                                              width: 168.w,
                                              child: Text(
                                                communityFilter.address,
                                                style: TextStyle(
                                                  fontSize: 12.sp,
                                                  fontWeight: FontWeight.w400,
                                                  color: AppColors.primaryColorTemp
                                                      .withOpacity(0.6),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),12.hb,
                                        Row(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              Images.mapBg,
                                              height: 28.r,
                                              width: 28.r,
                                            ),
                                            6.wb,
                                            SizedBox(
                                              width: 168.w,
                                              child: Text(
                                                communityFilter.distance,
                                                style: TextStyle(
                                                  fontSize: 12.sp,
                                                  fontWeight: FontWeight.w400,
                                                  color: AppColors.textLightBlackColor
                                                      .withOpacity(0.6),
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                        12.hb,
                                        Row(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                          children: [
                                            // SvgPicture.asset(
                                            //   Images.phoneSvg,
                                            // ),
                                            Image.asset(
                                              Images.phoneBg,
                                              height: 28.h,
                                              width: 28.w,
                                            ),
                                            6.wb,
                                            Column(
                                              children: List.generate(
                                                  communityFilter.phone.length, (index) {
                                                return SizedBox(
                                                  width: 168.w,
                                                  child: Text(
                                                    communityFilter.phone[index],
                                                    style: TextStyle(
                                                      fontSize: 12.sp,
                                                      fontWeight: FontWeight.w400,
                                                      color: AppColors
                                                          .primaryColorTemp
                                                          .withOpacity(0.6),
                                                    ),
                                                  ),
                                                );
                                              }),
                                            )
                                          ],
                                        ),
                                        12.hb,
                                        Row(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              Images.jobDetailLanguage,
                                              height: 28.r,
                                              width: 28.r,
                                            ),
                                            6.wb,
                                            SizedBox(
                                              width: 168.w,
                                              child: Text(
                                                communityFilter.website,
                                                style: TextStyle(
                                                  fontSize: 12.sp,
                                                  fontWeight: FontWeight.w400,
                                                  color: AppColors.textLightBlackColor
                                                      .withOpacity(0.6),
                                                ),
                                              ),
                                            )
                                          ],
                                        ),

                                        16.hb,
                                        AppFilledButton(height: 43.h,
                                          textSize: 14.sp,
                                          width: 131.w,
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
                                                return const CommunityFilterWidget();
                                              },
                                            );
                                          },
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
              )
            ],
          ),
        ),
      ),
    );
  }
}
