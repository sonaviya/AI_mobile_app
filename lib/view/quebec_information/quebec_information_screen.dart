import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/utils/enums/quebec_info_option.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/quebec_information/views/climate/quebec_climate.dart';
import 'package:ir_mobile_app/view/quebec_information/views/culture/quebec_culture.dart';
import 'package:ir_mobile_app/view/quebec_information/views/history/quebec_history.dart';
import 'package:ir_mobile_app/view/quebec_information/views/legal_aspect/legal_aspect_view.dart';
import '../../component_library/custom_widgets/custom_text_field/custom_text_form_field.dart';
import '../../providers/cities_provider/cities_provider.dart';
import '../../providers/quebec_information/quebec_info_option_provider/quebec_info_option_provider.dart';

class QuebecInformationScreen extends ConsumerStatefulWidget {
  const QuebecInformationScreen({super.key});

  static String route = "QuebecInformationScreen";

  @override
  ConsumerState<QuebecInformationScreen> createState() =>
      _QuebecInformationScreenState();
}

class _QuebecInformationScreenState
    extends ConsumerState<QuebecInformationScreen> {
  @override
  Widget build(BuildContext context) {
    final quebecInfoOption = ref.watch(quebecInfoOptionProvider);
    return Scaffold(
      backgroundColor: AppColors.white,
      body: CustomScrollView(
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
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.w),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const BackButtonWidget(),
                            70.wb,
                            Center(
                              child: Column(
                                children: [
                                  Text(
                                    'Quebec information',
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      color: AppColors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  4.hb,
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
          SliverPersistentHeader(
            pinned: true,
            delegate: _FixedIconsHeader(
              child: Consumer(
                builder: (context, ref, _) {
                  final quebecInfoOption = ref.watch(quebecInfoOptionProvider);
                  return Container(
                    color: AppColors.white,
                    height: 100.w,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: List.generate(
                        QuebecInfoOption.values.length,
                        (index) {
                          final item = QuebecInfoOption.values[index];
                          final isSelected = quebecInfoOption == item;
                          return InkWell(
                            borderRadius: BorderRadius.circular(25.r),
                            onTap: () {
                              ref.read(selectedCityProvider.notifier).state =
                                  null;
                              ref
                                  .read(selectedWeatherCityProvider.notifier)
                                  .state = null;
                              ref
                                  .read(quebecInfoOptionProvider.notifier)
                                  .state = item;
                            },
                            child: Padding(
                              padding: EdgeInsets.all(4.r),
                              child: Container(
                                padding: EdgeInsets.only(
                                  left: 10.w,
                                  right: 10.w,
                                ),
                                // duration: const Duration(milliseconds: 300),
                                height: 100.h,
                                width: 75.w,
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppColors.black.withOpacity(0.05)
                                      : Colors.transparent,
                                  border: isSelected
                                      ? Border.all(
                                          color:
                                              AppColors.black.withOpacity(0.1),
                                        )
                                      : null,
                                  borderRadius: BorderRadius.circular(10.r),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      height: 50.w,
                                      width: 50.w,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: isSelected
                                            ? item.inactivebg
                                            : Colors.transparent,
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(5.r),
                                        child: Image.asset(
                                          item.inactiveIconPath,
                                          height: 20.r,
                                          width: 20.r,
                                        ),
                                      ),
                                    ),
                                    6.hb,
                                    SizedBox(
                                      width: 76.w,
                                      child: Text(
                                        item.name,
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          color: isSelected
                                              ? AppColors.primaryColorTemp
                                              : AppColors.primaryColorTemp
                                                  .withOpacity(0.6),
                                          fontWeight: FontWeight.w500,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: 10.hb,
          ),
          // Content Section
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            sliver: SliverList(
              delegate: SliverChildListDelegate(
                [
                  if (quebecInfoOption.isHistory) const QuebecHistory(),
                  if (quebecInfoOption.isCulture) const QuebecCulture(),
                  if (quebecInfoOption.isClimate) const QuebecClimate(),
                  if (quebecInfoOption.isLegalAspect)
                    const ImportantLegalAspects(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FixedIconsHeader extends SliverPersistentHeaderDelegate {
  final Widget child;

  _FixedIconsHeader({required this.child});

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return child;
  }

  @override
  double get maxExtent => 100.w;

  @override
  double get minExtent => 100.w;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }
}
