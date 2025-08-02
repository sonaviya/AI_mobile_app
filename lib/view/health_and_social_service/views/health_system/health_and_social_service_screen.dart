import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/providers/health_and_social_service_option_provider/health_and_social_service_option_provider.dart';
import 'package:ir_mobile_app/view/health_and_social_service/views/first_aid/first_aid_view.dart';
import 'package:ir_mobile_app/view/health_and_social_service/views/health_resources/health_resources_view.dart';
import 'package:ir_mobile_app/view/health_and_social_service/views/health_system/health_system_view.dart';
import 'package:ir_mobile_app/view/health_and_social_service/views/social_service/social_service_view.dart';
import '../../../../component_library/custom_widgets/app_bar/app_bar_with_arrow_icon_new.dart';

class HealthAndSocialServiceScreen extends ConsumerStatefulWidget {
  const HealthAndSocialServiceScreen({super.key});

  static String route = "HealthAndSocialServiceScreen";

  @override
  ConsumerState<HealthAndSocialServiceScreen> createState() =>
      _HealthAndSocialServiceScreenState();
}

class _HealthAndSocialServiceScreenState
    extends ConsumerState<HealthAndSocialServiceScreen> {
  bool collapsed = false;

  @override
  Widget build(BuildContext context) {

    final options = ref.watch(healthAndSocialServiceOptionProvider);

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              sliver: const SliverToBoxAdapter(
                child: AppBarWithArrowIconNew(
                  title: "Health Systeam",
                ),
              ),
            ),
            SliverToBoxAdapter(child: SizedBox(height: 15.h,)),
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              sliver: SliverToBoxAdapter(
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
                      hintText: 'Search for services, places, or transport... ',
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
            ),
             SliverToBoxAdapter(child: SizedBox(height: 10.h,)),
            //  SliverPersistentHeader(
           //    pinned: true,
           //    delegate: _OptionsHeader(
           //      option: options,
           //      ref: ref,
           //    ),
           //  ),

            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              sliver: SliverList(
                delegate: SliverChildListDelegate(
                  [
                    if (options.isHealthSystem) const HealthSystemView(),
                    if (options.isHealthResources) const HealthResourcesView(),
                    if (options.isFirstAid) const FirstAidView(),
                    if (options.isSocialService) const SocialServiceView(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );

  }
}

// class _OptionsHeader extends SliverPersistentHeaderDelegate {
//   final HealthAndSocialServiceOption option;
//   final WidgetRef ref;
//
//   _OptionsHeader({required this.option, required this.ref});
//
//   @override
//   Widget build(
//       BuildContext context, double shrinkOffset, bool overlapsContent) {
//     return Container(
//       color: AppColors.white,
//       padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: List.generate(
//           HealthAndSocialServiceOption.values.length,
//           (index) {
//             final item = HealthAndSocialServiceOption.values[index];
//             final isSelected = option == item;
//
//             return Expanded(
//               child: InkWell(
//                 borderRadius: BorderRadius.circular(25.r),
//                 onTap: () {
//                   ref
//                       .read(healthAndSocialServiceOptionProvider.notifier)
//                       .state = item;
//                 },
//                 child: Padding(
//                   padding: EdgeInsets.all(5.r),
//                   child: AnimatedContainer(
//                     padding: EdgeInsets.only(left: 8.w, right: 8.w, top: 10.h),
//                     duration: const Duration(milliseconds: 300),
//                     decoration: BoxDecoration(
//                       color: isSelected
//                           ? AppColors.black.withOpacity(0.05)
//                           : Colors.transparent,
//                       border: isSelected
//                           ? Border.all(
//                               color: AppColors.black.withOpacity(0.1),
//                             )
//                           : null,
//                       borderRadius: BorderRadius.circular(10.r),
//                     ),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         Image.asset(
//                           item.iconPath,
//                           height: 50.h,
//                           width: 50.w,
//                         ),
//                         10.hb,
//                         Text(
//                           item.name,
//                           // overflow: TextOverflow.ellipsis,
//                           style: TextStyle(
//                             fontSize: 12.sp,
//                             color: AppColors.primaryColorTemp,
//                             fontWeight: FontWeight.w500,
//                           ),
//                           textAlign: TextAlign.center,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//
//   }
//
//   @override
//   double get maxExtent => 152.0;
//
//   @override
//   double get minExtent => 152.0;
//
//   @override
//   bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
//     return true;
//   }
//
//   SliverGeometry get geometry {
//     final double extent = maxExtent.clamp(0.0, maxExtent);
//     return SliverGeometry(
//       scrollExtent: extent,
//       paintExtent: extent,
//       layoutExtent: extent,
//       maxPaintExtent: extent,
//       hasVisualOverflow: false,
//     );
//   }
//
// }
