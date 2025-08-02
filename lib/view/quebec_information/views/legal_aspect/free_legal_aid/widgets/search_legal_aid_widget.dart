import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/providers/cities_provider/cities_provider.dart';
import 'package:ir_mobile_app/view/quebec_information/views/legal_aspect/free_legal_aid/widgets/select_city_widget.dart';
import 'package:shimmer/shimmer.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../../../providers/community_filter_provider/community_filter_provider.dart';
import '../../../../../../providers/quebec_information/legal/free_legal_aid_provider/free_legal_aid_provider.dart';

class SearchLegalAidWidget extends ConsumerWidget {
  const SearchLegalAidWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCity = ref.watch(selectedCityProvider);
    final legalAidsAsyncValue = ref.watch(freeLegalAidProvider(
        "${selectedCity != null ? selectedCity.id! : ""}"));
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Free Legal Aid',
            style: TextStyle(
              fontSize: 12.sp,
              color: AppColors.primaryColorTemp.withOpacity(0.8),
            ),
          ),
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
                children: [
                  Text(
                    selectedCity != null ? selectedCity.name! : "All Cities",
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryColorTemp,
                    ),
                  ),
                  4.wb,
                  Icon(
                    Icons.keyboard_arrow_down,
                    size: 28.r,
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
                                    padding: EdgeInsets.only(bottom: 14.h),
                                    child: Container(
                                      padding: EdgeInsets.all(12.r),
                                      decoration: BoxDecoration(
                                        color: AppColors.white,
                                        borderRadius:
                                            BorderRadius.circular(12.r),
                                        boxShadow: const [
                                          BoxShadow(
                                            color: Color(0xFFECEBEB),
                                            blurRadius: 4,
                                          )
                                        ],
                                      ),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          SizedBox(
                                            height: 120.r,
                                            width: 120.r,
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(10.r),
                                              child: CachedNetworkImage(
                                                imageUrl: aid.imagePath!,
                                                fit: BoxFit.fill,
                                                errorWidget: (_, __, ___) {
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
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  aid.title!,
                                                  style: TextStyle(
                                                    fontSize: 14.sp,
                                                    fontWeight: FontWeight.w700,
                                                    color: AppColors
                                                        .primaryColorTemp,
                                                    letterSpacing: 0.2,
                                                  ),
                                                ),
                                                12.hb,
                                                InkWell(
                                                  onTap: () {
                                                    openMap(aid.address!);
                                                  },
                                                  child: Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      SvgPicture.asset(
                                                        Images.location,
                                                      ),
                                                      6.wb,
                                                      SizedBox(
                                                        width: 168.w,
                                                        child: Text(
                                                          aid.address!,
                                                          style: TextStyle(
                                                            fontSize: 12.sp,
                                                            fontWeight:
                                                                FontWeight.w400,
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
                                                    callPhoneNumber(
                                                        aid.phoneNo!);
                                                  },
                                                  child: Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Image.asset(
                                                        Images.phonePng,
                                                        height: 16.h,
                                                        width: 16.w,
                                                      ),
                                                      6.wb,
                                                      SizedBox(
                                                        width: 168.w,
                                                        child: Text(
                                                          aid.phoneNo!,
                                                          style: TextStyle(
                                                            fontSize: 12.sp,
                                                            fontWeight:
                                                                FontWeight.w400,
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
                                                    openEmail(aid.email!);
                                                  },
                                                  child: Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      SvgPicture.asset(
                                                        Images.emailSvg,
                                                      ),
                                                      6.wb,
                                                      SizedBox(
                                                        width: 168.w,
                                                        child: Text(
                                                          aid.email!,
                                                          style: TextStyle(
                                                            fontSize: 12.sp,
                                                            fontWeight:
                                                                FontWeight.w400,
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
                                              ],
                                            ),
                                          )
                                        ],
                                      ),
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
                                        color: AppColors.primaryColorTemp,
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
                                    borderRadius: BorderRadius.circular(5.r),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.all(8.0.w),
                                  child: Column(
                                    children: [
                                      Container(
                                        margin: EdgeInsets.only(bottom: 8.h),
                                        height: 15.h,
                                        width: 150.w,
                                        decoration: BoxDecoration(
                                          color: AppColors.darkGrey,
                                          borderRadius:
                                              BorderRadius.circular(5.r),
                                        ),
                                      ),
                                      Container(
                                        margin: EdgeInsets.only(bottom: 8.h),
                                        height: 15.h,
                                        width: 150.w,
                                        decoration: BoxDecoration(
                                          color: AppColors.darkGrey,
                                          borderRadius:
                                              BorderRadius.circular(5.r),
                                        ),
                                      ),
                                      Container(
                                        margin: EdgeInsets.only(bottom: 8.h),
                                        height: 15.h,
                                        width: 150.w,
                                        decoration: BoxDecoration(
                                          color: AppColors.darkGrey,
                                          borderRadius:
                                              BorderRadius.circular(5.r),
                                        ),
                                      ),
                                      Container(
                                        margin: EdgeInsets.only(bottom: 8.h),
                                        height: 15.h,
                                        width: 150.w,
                                        decoration: BoxDecoration(
                                          color: AppColors.darkGrey,
                                          borderRadius:
                                              BorderRadius.circular(5.r),
                                        ),
                                      ),
                                      Container(
                                        margin: EdgeInsets.only(bottom: 8.h),
                                        height: 30.h,
                                        width: 110.w,
                                        decoration: BoxDecoration(
                                          color: AppColors.darkGrey,
                                          borderRadius:
                                              BorderRadius.circular(5.r),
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
    );
  }

  void openEmail(String email) async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: email,
    );

    try {
      // Ensure you're calling launchUrl with Uri and await its result
      bool success = await launchUrl(emailUri);
      if (!success) {
        throw 'Could not launch email app';
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error launching email: $e');
      }
    }
  }

  void callPhoneNumber(String phoneNumber) async {
    final Uri phoneUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );

    try {
      // Launch the phone URI to initiate the call
      bool success = await launchUrl(phoneUri);
      if (!success) {
        throw 'Could not make the call';
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error: $e');
      }
    }
  }

  void openMap(String address) async {
    String query = Uri.encodeComponent(address);
    String googleUrl = "https://www.google.com/maps/search/?api=1&query=$query";

    try {
      final Uri mapUri = Uri.parse(googleUrl);
      if (await canLaunchUrl(mapUri)) {
        await launchUrl(mapUri); // Launch the URL
      } else {
        throw 'Could not launch the map URL';
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error: $e');
      }
    }
  }
}
