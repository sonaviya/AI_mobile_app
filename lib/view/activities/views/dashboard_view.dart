import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import '../../../component_library/assets_names/images_names.dart';
import '../../../component_library/custom_widgets/app_bar/app_bar_with_arrow_icon_new.dart';
import '../../../providers/cities_provider/cities_provider.dart';
import '../../city_guide/views/points_of_service/widget/build_point_of_service_cities.dart';

class DashboardView extends ConsumerWidget {
  static String route = "DashboardView";
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final selectedCity = ref.watch(selectCityActivitiesDashboardCity);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 14.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppBarWithArrowIconNew(
            title: 'Dashboard',
          ),
          10.hb,
          BuildPointOfServiceCities(
            isActivitiesEvents: false,
              isActivitiesDashboard: true,
              isStatistics: false,
              isTrending: false,
              isSchool: false,
              selectedCity: selectedCity ?? 'Select city'),
          8.hb,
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
                hintText: 'What service you are looking for?',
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
          // Container(
          //   height: 500,
          //   child: GridView.builder(
          //       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          //           mainAxisSpacing: 10,
          //           crossAxisSpacing: 10,
          //           crossAxisCount: 2,
          //
          //       ),
          //       itemBuilder: (context, index) {
          //         return Container(
          //           decoration: BoxDecoration(
          //             image: DecorationImage(
          //               image: AssetImage(
          //                 Images.favoritesBg,
          //               ),
          //               fit: BoxFit.fill,
          //             ),
          //           ),
          //           height: 115.h,
          //           width: 171.w,
          //           alignment: Alignment.center,
          //           child: Column(
          //             crossAxisAlignment: CrossAxisAlignment.center,
          //             mainAxisAlignment: MainAxisAlignment.center,
          //             children: [
          //               Text(
          //                 "10",
          //                 style: TextStyle(
          //                   color: AppColors.textLightBlackColor,
          //                   fontWeight: FontWeight.w600,
          //                   fontSize: 16.sp,
          //                 ),
          //               ),
          //               10.hb,
          //               Text(
          //                 "Favorites",
          //                 style: TextStyle(
          //                   color: AppColors.primaryColor.withOpacity(0.8),
          //                   fontSize: 12.sp,
          //                 ),
          //               ),
          //
          //             ],
          //           ),
          //         );
          //       }),
          // )
          //
14.hb,
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16.r),
                      image: DecorationImage(

                        image: AssetImage(
                          Images.favoritesBg,
                        ),
                        fit: BoxFit.fill,
                      ),
                    ),
                    height: 115.h,
                    width: 155.w,
                    alignment: Alignment.center,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "10",
                          style: TextStyle(
                            color: AppColors.textLightBlackColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 16.sp,
                          ),
                        ),
                        10.hb,
                        Text(
                          "Favorites",
                          style: TextStyle(
                            color: AppColors.primaryColor.withOpacity(0.8),
                            fontSize: 12.sp,
                          ),
                        ),

                      ],
                    ),
                  ),
                  10.wb,
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16.r),
                      image: DecorationImage(
                        image: AssetImage(Images.ticketsBg,),
                        fit: BoxFit.fill,
                      ),
                    ),
                    height: 115.h,
                    width: 155.w,
                    alignment: Alignment.center,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "2",
                          style: TextStyle(
                            color: AppColors.textLightBlackColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 16.sp,
                          ),
                        ),
                        10.hb,
                        Text(
                          "Tickets",
                          style: TextStyle(
                            color: AppColors.textLightBlackColor.withOpacity(0.8),
                            fontSize: 12.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
15.hb,
              Container(
                height: 115.h,
                width: 155.w,
                alignment: Alignment.center,

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.r),
                  image: DecorationImage(
                    image: AssetImage(Images.organizerBg,),
                    fit: BoxFit.fill,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "18",
                      style: TextStyle(
                        color: AppColors.textLightBlackColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 16.sp,
                      ),
                    ),
                    10.hb,
                    Text(
                      "Organizer Follow",
                      style: TextStyle(
                        color: AppColors.textLightBlackColor.withOpacity(0.8),
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          // Text(
          //   'Add your primary location',
          //   style: TextStyle(
          //     fontSize: 12.sp,
          //     fontWeight: FontWeight.w400,
          //     color: AppColors.textLightBlackColor.withOpacity(0.8),
          //   ),
          // ),

          // InkWell(
          //   onTap: () {
          //     showModalBottomSheet(
          //       context: context,
          //       scrollControlDisabledMaxHeightRatio: 0.9,
          //       shape: RoundedRectangleBorder(
          //         borderRadius: BorderRadius.only(
          //           topLeft: Radius.circular(16.r),
          //           topRight: Radius.circular(16.r),
          //         ),
          //       ),
          //       builder: (context) {
          //         return const SelectCityWidget(
          //           title: 'Find Activities',
          //         );
          //       },
          //     );
          //   },
          //   child: Consumer(builder: (context, ref, _) {
          //     final selectedCity = ref.watch(selectedCityProvider);
          //
          //     return Padding(
          //       padding: const EdgeInsets.all(2.0),
          //       child: Row(
          //         children: [
          //           Text(
          //             selectedCity != null
          //                 ? selectedCity.name!
          //                 : "Select City",
          //             style: TextStyle(
          //               fontSize: 18.sp,
          //               fontWeight: FontWeight.w700,
          //               color: AppColors.primaryColorTemp,
          //             ),
          //           ),
          //           4.wb,
          //           Container(
          //             height: 24.h,
          //             width: 24.w,
          //             decoration: BoxDecoration(
          //               color: AppColors.textLightBlackColor.withOpacity(0.1),
          //               shape: BoxShape.circle,
          //             ),
          //             child: Padding(
          //               padding:  EdgeInsets.all(5.w),
          //               child: Image.asset(
          //                 Images.editOutlineImg,
          //                 height: 20.h,
          //                 width: 20.w,
          //               ),
          //             ),
          //           )
          //         ],
          //       ),
          //     );
          //   }),
          // ),
        ],
      ),
    );
  }
}
