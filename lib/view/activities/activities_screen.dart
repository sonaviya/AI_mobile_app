
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/utils/enums/activities_option.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/providers/activities/activities_option_provider/activities_option_provider.dart';
import 'package:ir_mobile_app/view/activities/views/dashboard_view.dart';
import 'package:ir_mobile_app/view/activities/views/events_view.dart';
import 'package:ir_mobile_app/view/activities/views/favorites_view.dart';
import 'package:ir_mobile_app/view/activities/views/tickets_view.dart';
import '../../component_library/custom_widgets/custom_text_field/custom_text_form_field.dart';

class ActivitiesScreen extends ConsumerStatefulWidget {
  const ActivitiesScreen({super.key});

  static String route = "ActivitiesScreen";

  @override
  ConsumerState<ActivitiesScreen> createState() => _ActivitiesScreenState();
}

class _ActivitiesScreenState extends ConsumerState<ActivitiesScreen> {
  bool collapsed = false;

  @override
  Widget build(BuildContext context) {
    final option = ref.watch(activitiesOptionProvider);

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverAppBar(
              backgroundColor: AppColors.textLightBlackColor1,
              automaticallyImplyLeading: false,
              expandedHeight: 175.w,
              floating: false,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    Container(
                      height: 175.w,
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        // borderRadius: BorderRadius.circular(32.r),
                        image: DecorationImage(
                          image: AssetImage(Images.homeHeaderBg),
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Padding(
                        //   padding: EdgeInsets.symmetric(horizontal: 8.w),
                        //   child: Row(
                        //     crossAxisAlignment: CrossAxisAlignment.start,
                        //     children: [
                        //       const BackButtonWidget(),
                        //       70.wb,
                        //
                        //     ],
                        //   ),
                        // ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8.w),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const BackButtonWidget(),
                              Column(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'Quebec activities',
                                        style: TextStyle(
                                          fontSize: 16.sp,
                                          color: AppColors.white,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                  4.hb,
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'Discover Quebec information',
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          color: AppColors.white,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 24.h,
                                width: 24.w,
                              ),
                            ],
                          ),
                        ),
                        10.hb,
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 50.w),
                          child: SizedBox(
                            height: 36.h,
                            child: CustomTextFormField(
                              keyboardType: TextInputType.text,
                              fillColor: AppColors.white,
                              radius: 100.r,
                              prefixIcon: Center(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      '⌕  ',
                                      style: TextStyle(
                                        fontSize: 24,
                                        color: const Color(0xff090C22)
                                            .withOpacity(0.4),
                                      ),
                                    ),
                                    Text(
                                      'Search Quebec information',
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        color: const Color(0xff090C22)
                                            .withOpacity(0.6),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              validator: (v) {
                                return null;
                              },
                            ),
                          ),
                        ),
                        // 10.hb,
                      ],
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        height: 30.h,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(25.r),
                            topRight: Radius.circular(25.r),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // SliverToBoxAdapter(
            //   child: 16.hb,
            // ),
            SliverPersistentHeader(
              pinned: true,
              delegate: _OptionsHeader(
                option: option,
                ref: ref,
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              sliver: SliverList(
                delegate: SliverChildListDelegate(
                  [
                    if (option.isEvents) const EventsView(),
                    if (option.isTickets) const TicketsView(),
                    if (option.isFavorites) const FavoritesView(),
                    if (option.isDashboard) const DashboardView(),
                    16.hb,
                    MediaQuery.of(context).padding.bottom.hb,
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

class _OptionsHeader extends SliverPersistentHeaderDelegate {
  final ActivitiesOption option;
  final WidgetRef ref;

  _OptionsHeader({required this.option, required this.ref});

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: AppColors.white,
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 15.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(
          ActivitiesOption.values.length,
          (index) {
            final item = ActivitiesOption.values[index];
            final isSelected = option == item;

            return InkWell(
              borderRadius: BorderRadius.circular(25.r),
              onTap: () {
                ref.read(activitiesOptionProvider.notifier).state = item;
              },
              child: AnimatedContainer(
                padding: EdgeInsets.only(
                  left: 8.w,
                  right: 8.w,
                  top: 10.h
                ),
                duration: const Duration(milliseconds: 300),
                height: 100.h,
                width: 85.w,
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.black.withOpacity(0.05)
                      : Colors.transparent,
                  border: isSelected
                      ? Border.all(
                    color: AppColors.black.withOpacity(0.1),
                  )
                      : null,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Column(
                  children: [
                    Image.asset(
                      item.iconPath,
                      height: 50.r,
                      width: 50.r,
                    ),
                    6.hb,
                    Text(
                      item.name,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: isSelected
                            ? AppColors.textLightBlackColor
                            : AppColors.textLightBlackColor.withOpacity(0.6),
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  double get maxExtent => 130.h;

  @override
  double get minExtent => 130.h;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return true;
  }
}
