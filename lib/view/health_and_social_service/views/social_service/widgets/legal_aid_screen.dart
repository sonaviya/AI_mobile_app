import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_bar/app_bar_with_arrow_icon_new.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../../component_library/assets_names/images_names.dart';
import '../../../../../component_library/colors/app_colors.dart';
import '../../../../../component_library/custom_widgets/app_filled_button.dart';
import '../../../../../providers/cities_provider/cities_provider.dart';
import '../../../../../providers/community_filter_provider/community_filter_provider.dart';
import '../../../../../providers/quebec_information/legal/free_legal_aid_provider/free_legal_aid_provider.dart';
import '../../../../quebec_information/views/legal_aspect/free_legal_aid/widgets/select_city_widget.dart';

class LegalAidScreen extends ConsumerWidget {
  const LegalAidScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCity = ref.watch(selectedCityProvider);
    final legalAidsAsyncValue = ref.watch(freeLegalAidProvider(
        "${selectedCity != null ? selectedCity.id! : ""}"));
    return Scaffold(
      body: SafeArea(
          child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          children: [
            const AppBarWithArrowIconNew(title: "Free Legal Aid Services"),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    8.hb,
                    InkWell(
                      onTap: () {
                        Future.delayed(Duration.zero, () {
                          ref.read(searchQueryProvider.notifier).state =
                              ''; // Clear search query on re-entry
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
                            return const SelectCityWidget(
                              title: "Find Activities",
                            );
                          },
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(2.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              Images.jobDetailLocation,
                              height: 30.h,
                              width: 30.w,
                            ),
                            10.wb,
                            Text(
                              selectedCity != null
                                  ? selectedCity.name!
                                  : "All Cities",
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.jobNavTextColor,
                              ),
                            ),
                            10.wb,
                            5.hb,
                            Image.asset(
                              Images.jobDetailArrowDown,
                              height: 15.h,
                              width: 15.w,
                            )
                          ],
                        ),
                      ),
                    ),
                    20.hb,
                    Consumer(
                      builder: (context, ref, _) {
                        return legalAidsAsyncValue.when(
                          data: (legalAids) {
                            return SingleChildScrollView(
                              physics: const BouncingScrollPhysics(),
                              child: Column(
                                  children: legalAids.isNotEmpty
                                      ? List.generate(
                                          legalAids.length,
                                          (index) {
                                            final aid = legalAids[index];
                                            return Padding(
                                              padding:
                                                  EdgeInsets.only(bottom: 14.h),
                                              child: Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  SizedBox(
                                                    height: 100.r,
                                                    width: 100.r,
                                                    child: ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10.r),
                                                      child: CachedNetworkImage(
                                                        imageUrl:
                                                            aid.imagePath!,
                                                        fit: BoxFit.fill,
                                                        errorWidget:
                                                            (_, __, ___) {
                                                          return const Icon(
                                                              Icons.error);
                                                        },
                                                      ),
                                                    ),
                                                  ),
                                                  10.wb,
                                                  Expanded(
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          aid.title!,
                                                          style: TextStyle(
                                                            fontSize: 16.sp,
                                                            fontWeight:
                                                                FontWeight.w700,
                                                            color: AppColors
                                                                .primaryColorTemp,
                                                            letterSpacing: 0.2,
                                                          ),
                                                        ),
                                                        12.hb,
                                                        InkWell(
                                                          onTap: () {
                                                            // openMap(aid.address!);
                                                          },
                                                          child: Row(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Image.asset(
                                                                Images
                                                                    .locationBg,
                                                                height: 28.h,
                                                                width: 28.w,
                                                              ),
                                                              6.wb,
                                                              SizedBox(
                                                                width: 168.w,
                                                                child: Text(
                                                                  aid.address!,
                                                                  style:
                                                                      TextStyle(
                                                                    fontSize:
                                                                        14.sp,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                    color: AppColors
                                                                        .primaryColorTemp
                                                                        .withOpacity(
                                                                            0.6),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        12.hb,
                                                        InkWell(
                                                          onTap: () {
                                                            // callPhoneNumber(
                                                            //     aid.phoneNo!);
                                                          },
                                                          child: Row(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Image.asset(
                                                                Images.phoneBg,
                                                                height: 28.h,
                                                                width: 28.w,
                                                              ),
                                                              6.wb,
                                                              SizedBox(
                                                                width: 168.w,
                                                                child: Text(
                                                                  aid.phoneNo!,
                                                                  style:
                                                                      TextStyle(
                                                                    fontSize:
                                                                        14.sp,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                    color: AppColors
                                                                        .primaryColorTemp
                                                                        .withOpacity(
                                                                            0.6),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        12.hb,
                                                        InkWell(
                                                          onTap: () {
                                                            // openEmail(aid.email!);
                                                          },
                                                          child: Row(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Image.asset(
                                                                Images.emailBg,
                                                                height: 28,
                                                                width: 28,
                                                              ),
                                                              6.wb,
                                                              SizedBox(
                                                                width: 168.w,
                                                                child: Text(
                                                                  aid.email!,
                                                                  style:
                                                                      TextStyle(
                                                                    fontSize:
                                                                        14.sp,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                    color: AppColors
                                                                        .textLightBlackColor
                                                                        .withOpacity(
                                                                            0.6),
                                                                  ),
                                                                ),
                                                              )
                                                            ],
                                                          ),
                                                        ),
                                                        12.hb,
                                                        AppFilledButton(
                                                          textSize: 13.sp,
                                                          height: 43.h,
                                                          color: AppColors
                                                              .primaryColor,
                                                          width: 131.w,
                                                          onTap: () {},
                                                          title:
                                                              'Direct me here',
                                                        ),
                                                      ],
                                                    ),
                                                  )
                                                ],
                                              ),
                                            );
                                          },
                                        )
                                      : [
                                          Padding(
                                            padding: EdgeInsets.only(top: 20.h),
                                            child: Center(
                                              child: Text(
                                                "No legal aid found",
                                                style: TextStyle(
                                                  fontSize: 14.sp,
                                                  color:
                                                      AppColors.primaryColorTemp,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ]),
                            );
                          },
                          loading: () => Expanded(
                            child: Shimmer.fromColors(
                              baseColor: Colors.grey.shade100,
                              highlightColor: Colors.grey.shade300,
                              child: ListView.builder(
                                shrinkWrap: true,
                                itemCount: 10,
                                itemBuilder: (context, index) {
                                  return Column(
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            margin: EdgeInsets.only(bottom: 8.h),
                                            height: 120.h,
                                            width: 120.w,
                                            decoration: BoxDecoration(
                                              color: AppColors.darkGrey,
                                              borderRadius:
                                                  BorderRadius.circular(5.r),
                                            ),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.all(8.0.w),
                                            child: Column(
                                              children: [
                                                Container(
                                                  margin: EdgeInsets.only(
                                                      bottom: 8.h),
                                                  height: 15.h,
                                                  width: 150.w,
                                                  decoration: BoxDecoration(
                                                    color: AppColors.darkGrey,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5.r),
                                                  ),
                                                ),
                                                Container(
                                                  margin: EdgeInsets.only(
                                                      bottom: 8.h),
                                                  height: 15.h,
                                                  width: 150.w,
                                                  decoration: BoxDecoration(
                                                    color: AppColors.darkGrey,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5.r),
                                                  ),
                                                ),
                                                Container(
                                                  margin: EdgeInsets.only(
                                                      bottom: 8.h),
                                                  height: 15.h,
                                                  width: 150.w,
                                                  decoration: BoxDecoration(
                                                    color: AppColors.darkGrey,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5.r),
                                                  ),
                                                ),
                                                Container(
                                                  margin: EdgeInsets.only(
                                                      bottom: 8.h),
                                                  height: 15.h,
                                                  width: 150.w,
                                                  decoration: BoxDecoration(
                                                    color: AppColors.darkGrey,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5.r),
                                                  ),
                                                ),
                                                Container(
                                                  margin: EdgeInsets.only(
                                                      bottom: 8.h),
                                                  height: 30.h,
                                                  width: 110.w,
                                                  decoration: BoxDecoration(
                                                    color: AppColors.darkGrey,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5.r),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  );
                                },
                              ),
                            ),
                          ),
                          error: (e, st) => Center(child: Text('Error: $e')),
                        );
                      },
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      )),
    );
  }
}
