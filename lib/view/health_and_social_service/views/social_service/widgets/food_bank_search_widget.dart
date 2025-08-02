// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
// import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
// import 'package:ir_mobile_app/providers/cities_provider/cities_provider.dart';
// import 'package:ir_mobile_app/view/quebec_information/widgets/search_bar_widget.dart';
//
// import '../../../../../component_library/assets_names/images_names.dart';
// import '../../../../../component_library/custom_widgets/app_filled_button.dart';
// import '../../../../../component_library/custom_widgets/back_button_widget.dart';
// import '../../../../../component_library/custom_widgets/custom_text_field/custom_text_form_field.dart';
// import '../../../../../providers/clinics_without_appointment_provider/clinics_without_appointment_provider.dart/clinics_without_appointment_provider.dart';
// import '../../../../../providers/food_bank_provider/food_bank_provider.dart';
// import '../../../../../providers/food_cities_provider/food-cities_provider.dart';
// import '../../../../quebec_information/views/legal_aspect/free_legal_aid/widgets/select_city_widget.dart';
//
// class FoodBankSearchWidget extends ConsumerWidget {
//   const FoodBankSearchWidget({this.title, super.key});
//
//   final String? title;
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final selectedCity  = ref.watch(selectedFoodCityProvider);
//     return
//         // Padding(
//         // padding: EdgeInsets.symmetric(horizontal: 16.w),
//         // child:
//         Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         // 24.hb,
//         Row(
//           children: [
//             Expanded(
//                 child: InkWell(
//               onTap: () {
//                 showModalBottomSheet(
//                   context: context,
//                   scrollControlDisabledMaxHeightRatio: 0.9,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.only(
//                       topLeft: Radius.circular(16.r),
//                       topRight: Radius.circular(16.r),
//                     ),
//                   ),
//                   builder: (context) {
//                     return const SelectCityWidget();
//                   },
//                 );
//               },
//               child: Container(
//                 height: 45.h,
//
//                 padding: EdgeInsets.all(10.w),
//                 decoration: BoxDecoration(
//                   border: Border.all(color: AppColors.lightGrey),
//                   borderRadius: BorderRadius.circular(10.r),
//                 ),
//                 child: Row(
//                   children: [
//                     Image.asset(
//                       Images.searchIcon,
//                       height: 16.h,
//                       width: 16.w,
//                     ),
//                     10.wb,
//                     Text(
//                       selectedCity != null ? selectedCity.name : 'Select City',
//                       style: TextStyle(
//                         fontSize: 12.sp,
//                         fontWeight: FontWeight.w600,
//                         color: AppColors.primaryColorTemp,
//                         letterSpacing: 0.6,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             )),
//             10.wb,
//             InkWell(
//               onTap: () {
//                 showModalBottomSheet(
//                   context: context,
//                   scrollControlDisabledMaxHeightRatio: 0.9,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.only(
//                       topLeft: Radius.circular(16.r),
//                       topRight: Radius.circular(16.r),
//                     ),
//                   ),
//                   builder: (context) {
//                     return const SelectCityWidget();
//                   },
//                 );
//               },
//               borderRadius: BorderRadius.circular(10.r),
//               child: Container(
//                 width: 100.w,
//                 height: 45.h,
//                 alignment: Alignment.center,
//                 decoration: BoxDecoration(
//                   color: AppColors.primaryColorTemp,
//                   borderRadius: BorderRadius.circular(10.r),
//                 ),
//                 child: Text(
//                   'Search',
//                   style: TextStyle(
//                     fontSize: 12.sp,
//                     fontWeight: FontWeight.w500,
//                     color: AppColors.white,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//         24.hb,
//         Image.asset(Images.mapImg),
//         12.hb,
//         Text(
//           'Details :',
//           style: TextStyle(
//             fontSize: 12.sp,
//             fontWeight: FontWeight.w500,
//             color: AppColors.primaryColorTemp,
//           ),
//         ),
//         12.hb,
//         Consumer(
//           builder: (context, ref, _) {
//             final foodBanks = ref.watch(foodBankProvider);
//
//             return SingleChildScrollView(
//               physics: const BouncingScrollPhysics(),
//               child: Column(
//                 children: List.generate(
//                   foodBanks.length,
//                   (index) {
//                     final clinic = foodBanks[index];
//
//                     return Padding(
//                       padding: EdgeInsets.only(bottom: 14.h),
//                       child: Container(
//                         padding: EdgeInsets.all(10.r),
//                         decoration: BoxDecoration(
//                           color: AppColors.white,
//                           borderRadius: BorderRadius.circular(12.r),
//                           boxShadow: const [
//                             BoxShadow(
//                               color: Color(0xFFECEBEB),
//                               blurRadius: 4,
//                             )
//                           ],
//                         ),
//                         child: Row(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Container(
//                               height: 120.r,
//                               width: 120.r,
//                               decoration: BoxDecoration(
//                                 color: AppColors.white,
//                                 borderRadius: BorderRadius.circular(8.r),
//                                 border: Border.all(
//                                   color: AppColors.black.withOpacity(0.1),
//                                 ),
//                               ),
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.circular(8.r),
//                                 child: CachedNetworkImage(
//                                   imageUrl: clinic.image,
//                                   fit: BoxFit.cover,
//                                   errorWidget: (_, __, ___) {
//                                     return const Icon(Icons.error);
//                                   },
//                                 ),
//                               ),
//                             ),
//                             12.wb,
//                             SizedBox(
//                               width: 194.w,
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     clinic.title,
//                                     style: TextStyle(
//                                       fontSize: 14.sp,
//                                       fontWeight: FontWeight.w700,
//                                       color: AppColors.primaryColorTemp,
//                                       letterSpacing: 0.2,
//                                     ),
//                                   ),
//                                   12.hb,
//                                   Row(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       SvgPicture.asset(
//                                         Images.location,
//                                         height: 18.r,
//                                         width: 18.r,
//                                       ),
//                                       6.wb,
//                                       SizedBox(
//                                         width: 168.w,
//                                         child: Text(
//                                           clinic.address,
//                                           style: TextStyle(
//                                             fontSize: 12.sp,
//                                             fontWeight: FontWeight.w400,
//                                             color: AppColors.primaryColorTemp
//                                                 .withOpacity(0.6),
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                   12.hb,
//                                   Row(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       // SvgPicture.asset(
//                                       //   Images.phoneSvg,
//                                       //   height: 18.r,
//                                       //   width: 18.r,
//                                       // ),
//                                       Image.asset(Images.phoneOutlineImg,
//                                           height: 18.r, width: 18.r),
//                                       6.wb,
//                                       SizedBox(
//                                         width: 168.w,
//                                         child: Text(
//                                           clinic.phone,
//                                           style: TextStyle(
//                                             fontSize: 12.sp,
//                                             fontWeight: FontWeight.w400,
//                                             color: AppColors.primaryColorTemp
//                                                 .withOpacity(0.6),
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                   12.hb,
//                                   Row(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       Image.asset(
//                                         Images.distancePng,
//                                         height: 18.r,
//                                         width: 18.r,
//                                       ),
//                                       6.wb,
//                                       SizedBox(
//                                         width: 168.w,
//                                         child: Text(
//                                           clinic.distance,
//                                           style: TextStyle(
//                                             fontSize: 12.sp,
//                                             fontWeight: FontWeight.w400,
//                                             color: AppColors.primaryColorTemp
//                                                 .withOpacity(0.6),
//                                           ),
//                                         ),
//                                       )
//                                     ],
//                                   ),
//                                   16.hb,
//                                   AppFilledButton(
//                                     color: const Color(0xFF0D1F51),
//                                     width: 110,
//                                     onTap: () {},
//                                     title: 'Direct me here',
//                                   ),
//                                 ],
//                               ),
//                             )
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             );
//           },
//         ),
//       ],
//     );
//     // );
//   }
// }
//

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/providers/food_bank_provider/food_bank_provider.dart';
import '../../../../../component_library/assets_names/images_names.dart';
import '../../../../../providers/food_cities_provider/food-cities_provider.dart';
import '../../../../quebec_information/views/legal_aspect/free_legal_aid/widgets/select_city_widget.dart';

class FoodBankSearchWidget extends ConsumerWidget {
  const FoodBankSearchWidget({this.title, super.key});

  final String? title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCity  = ref.watch(selectedFoodCityProvider);
    final foodBanks = ref.watch(foodBankProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: InkWell(
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(16.r),
                      ),
                    ),
                    builder: (_) => const SelectCityWidget(),
                  );
                },
                child: Container(
                  height: 45.h,
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.lightGrey),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Row(
                    children: [
                      Image.asset(Images.searchIcon, height: 16.h, width: 16.w),
                      10.wb,
                      Text(
                        selectedCity?.name ?? 'Select City',
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryColorTemp,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            10.wb,
            InkWell(
              onTap: () {
                // Trigger search functionality
              },
              borderRadius: BorderRadius.circular(10.r),
              child: Container(
                width: 100.w,
                height: 45.h,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.primaryColorTemp,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Text(
                  'Search',
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
        24.hb,
        foodBanks.isEmpty
            ? Center(child: Text('No results found.'))
            : ListView.builder(
          shrinkWrap: true,
          physics: const BouncingScrollPhysics(),
          itemCount: foodBanks.length,
          itemBuilder: (context, index) {
            final clinic = foodBanks[index];
            return ClinicCard(clinic: clinic);
          },
        ),
      ],
    );
  }
}

class ClinicCard extends StatelessWidget {
  final dynamic clinic;

  const ClinicCard({required this.clinic, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10.r),
      margin: EdgeInsets.only(bottom: 14.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: const [BoxShadow(color: Color(0xFFECEBEB), blurRadius: 4)],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 120.r,
            width: 120.r,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(color: AppColors.black.withOpacity(0.1)),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: CachedNetworkImage(
                imageUrl: clinic.image,
                fit: BoxFit.cover,
                errorWidget: (_, __, ___) => const Icon(Icons.error),
              ),
            ),
          ),
          12.wb,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  clinic.title,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryColorTemp,
                  ),
                ),
                12.hb,
                Row(
                  children: [
                    SvgPicture.asset(Images.location, height: 18.r),
                    6.wb,
                    Expanded(
                      child: Text(
                        clinic.address,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.primaryColorTemp.withOpacity(0.6),
                        ),
                      ),
                    ),
                  ],
                ),
                12.hb,
                Row(
                  children: [
                    Image.asset(Images.phoneOutlineImg, height: 18.r),
                    6.wb,
                    Expanded(
                      child: Text(
                        clinic.phone,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.primaryColorTemp.withOpacity(0.6),
                        ),
                      ),
                    ),
                  ],
                ),
                16.hb,
                AppFilledButton(
                  color: const Color(0xFF0D1F51),
                  width: 110,
                  onTap: () {
                    // Navigate to clinic
                  },
                  title: 'Direct me here',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

