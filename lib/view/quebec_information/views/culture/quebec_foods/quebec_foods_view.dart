import 'dart:async';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/progress_indicator.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:shimmer/shimmer.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../../providers/quebec_information/culture/quebec_foods_list_provider/quebec_foods_list_provider.dart';
import '../../../../../providers/quebec_information/culture/quebec_traditions_list_provider/current_tradition_page_provider.dart';

class QuebecFoodsView extends ConsumerStatefulWidget {
  const QuebecFoodsView({super.key});

  static String route = "QuebecFoodsView";

  @override
  ConsumerState<QuebecFoodsView> createState() => _QuebecFoodsViewState();
}

class _QuebecFoodsViewState extends ConsumerState<QuebecFoodsView> {
  bool collapsed = false;

  @override
  Widget build(BuildContext context) {
    final foods = ref.watch(quebecFoodsListProvider);
    final currentPage = ref.watch(currentTraditionPageProvider);

    return Scaffold(
      backgroundColor: AppColors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 235.h,
            leadingWidth: 38.w,
            pinned: true,
            floating: false,
            backgroundColor:
                !collapsed ? AppColors.lightWhite : AppColors.primaryColor,
            leading: Padding(
              padding: EdgeInsets.only(left: 12.w),
              child: const BackButtonWidget(),
            ),
            flexibleSpace: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                var top = constraints.biggest.height;
                bool isCollapsed = top <= kToolbarHeight + 40;

                scheduleMicrotask(() {
                  setState(() {
                    collapsed = isCollapsed;
                  });
                });

                return FlexibleSpaceBar(
                  titlePadding: EdgeInsets.only(left: 16.w, bottom: 16.w),
                  centerTitle: isCollapsed,
                  title: AnimatedOpacity(
                    opacity: isCollapsed ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 300),
                    child: Text(
                      "Traditional Quebec’s Food",
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: AppColors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  background: Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      SizedBox(
                        height: 275.h,
                        child: foods.when(
                          data: (data) {
                            return PageView.builder(
                              itemCount: data.length,
                              onPageChanged: (index) {
                                ref
                                    .read(currentTraditionPageProvider.notifier)
                                    .state = index;
                              },
                              itemBuilder: (context, index) {
                                final page = data[index];
                                return ClipRRect(
                                  borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(24.r),
                                    bottomRight: Radius.circular(24.r),
                                  ),
                                  child: CachedNetworkImage(
                                    imageUrl:
                                        Uri.encodeFull(page.imagePath ?? ''),
                                    fit: BoxFit.fill,
                                    width: double.infinity,
                                    progressIndicatorBuilder:
                                        (context, url, progress) {
                                      return Shimmer.fromColors(
                                        baseColor: Colors.grey.shade100,
                                        highlightColor: Colors.grey.shade300,
                                        child: Container(
                                          height: 250.h,
                                          width: double.infinity,
                                          color: AppColors.darkGrey,
                                        ),
                                      );
                                    },
                                  ),
                                );
                              },
                            );
                          },
                          error: (error, stack) {
                            return Center(
                                child: Text('Error loading data $error'));
                          },
                          loading: () {
                            return Shimmer.fromColors(
                              baseColor: Colors.grey.shade100,
                              highlightColor: Colors.grey.shade300,
                              child: Container(
                                height: 250.h,
                                decoration: BoxDecoration(
                                  color: AppColors.darkGrey,
                                  borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(24.r),
                                    bottomRight: Radius.circular(24.r),
                                  ),
                                ),
                                width: double.infinity,
                              ),
                            );
                          },
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(bottom: 50.w),
                        child: Container(
                          height: 20.w,
                          decoration: BoxDecoration(
                            color:
                                AppColors.textLightBlackColor.withOpacity(0.10),
                            borderRadius:
                                BorderRadius.all(Radius.circular(24.r)),
                          ),
                          child: foods.when(
                            data: (data) {
                              return PageIndicator(
                                current: currentPage,
                                count: data.length,
                              );
                            },
                            error: (error, stack) => const SizedBox.shrink(),
                            loading: () => const SizedBox.shrink(),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 16.h,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  foods.when(
                      error: (error, stack) =>
                          Center(child: Text('Error loading data $error')),
                      loading: () => const SizedBox(),
                      data: (data) {
                        return Text(
                          "Traditional Quebec’s Food",
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textLightBlackColor,
                            letterSpacing: 0.2,
                          ),
                        );
                      }),
                  16.hb,
                  AnimatedSwitcher(
                    switchInCurve: Curves.easeIn,
                    switchOutCurve: Curves.easeOut,
                    duration: const Duration(milliseconds: 300),
                    transitionBuilder:
                        (Widget child, Animation<double> animation) {
                      return FadeTransition(opacity: animation, child: child);
                    },
                    child: Builder(
                      key: ValueKey<int>(currentPage),
                      builder: (context) {
                        return foods.when(
                          data: (data) {
                            final current = data[currentPage];

                            return Column(
                              children: List.generate(
                                data.length,
                                (index) {
                                  final food = data[index];

                                  return Padding(
                                    padding: EdgeInsets.only(bottom: 16.h),
                                    child: Container(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 8.w),
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(12.r),
                                        color: AppColors.white,
                                        border: Border.all(
                                          color:
                                              AppColors.black.withOpacity(0.1),
                                        ),
                                      ),
                                      child: ExpansionTile(
                                        iconColor: AppColors.textLightBlackColor
                                            .withOpacity(0.6),
                                        collapsedIconColor: AppColors
                                            .textLightBlackColor
                                            .withOpacity(0.6),
                                        tilePadding: EdgeInsets.zero,
                                        initiallyExpanded: current == food,
                                        minTileHeight: 0,
                                        onExpansionChanged: (v) {
                                          ref
                                              .read(currentTraditionPageProvider
                                                  .notifier)
                                              .state = index;
                                        },
                                        shape: const Border(),
                                        dense: true,
                                        visualDensity:
                                            VisualDensity.comfortable,
                                        title: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Container(
                                                  height: 50.r,
                                                  width: 50.r,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.r),
                                                    border: Border.all(
                                                      color: AppColors
                                                          .lightWhite
                                                          .withOpacity(0.3),
                                                    ),
                                                  ),
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            50.r),
                                                    child: CachedNetworkImage(
                                                      imageUrl: Uri.encodeFull(
                                                          food.imagePath ?? ''),
                                                      fit: BoxFit.cover,
                                                      progressIndicatorBuilder:
                                                          (context, url,
                                                              progress) {
                                                        return Shimmer
                                                            .fromColors(
                                                          baseColor: Colors
                                                              .grey.shade100,
                                                          highlightColor: Colors
                                                              .grey.shade300,
                                                          child: Container(
                                                            height: 82.h,
                                                            width: 105.w,
                                                            color: AppColors
                                                                .darkGrey,
                                                          ),
                                                        );
                                                      },
                                                    ),
                                                  ),
                                                ),
                                                8.wb,
                                                Text(
                                                  food.title!,
                                                  style: TextStyle(
                                                    fontSize: 12.sp,
                                                    fontWeight: FontWeight.w500,
                                                    color: AppColors
                                                        .textLightBlackColor,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        children: [
                                          24.hb,
                                          Html(
                                            data: food.description!,
                                            style: {
                                              "body": Style(
                                                fontSize: FontSize(12.sp),
                                                fontWeight: FontWeight.w300,
                                                color:
                                                    AppColors.primaryColorTemp,
                                                letterSpacing: 0.5,
                                                lineHeight:
                                                    const LineHeight(1.6),
                                              ),
                                            },
                                          ),
                                          12.hb,
                                          Align(
                                            alignment: Alignment.topLeft,
                                            child: AppFilledButton(
                                              textSize: 12.sp,
                                              onTap: () => _launchUrl(
                                                food.latitude
                                                        .toString()
                                                        .isNotEmpty
                                                    ? food.latitude.toString()
                                                    : "21.2403372",
                                                food.longitude
                                                        .toString()
                                                        .isNotEmpty
                                                    ? food.longitude.toString()
                                                    : "72.8869928",
                                              ),
                                              title: 'Direct me here',
                                            ),
                                          ),
                                          8.hb,
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                          error: (error, stack) =>
                              Center(child: Text('Error loading data $error')),
                          loading: () => Shimmer.fromColors(
                            baseColor: Colors.grey.shade100,
                            highlightColor: Colors.grey.shade300,
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: 10,
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding:  EdgeInsets.all(8.0.w),
                                  child: Row(
                                    children: [
                                      Container(
                                        height: 60.h,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: AppColors.darkGrey,
                                        ),
                                        width: 60.h,
                                      ),
                                      10.wb,
                                      Expanded(
                                        child: Container(
                                          height: 60.h,
                                          decoration: BoxDecoration(
                                            color: AppColors.darkGrey,
                                            borderRadius: BorderRadius.circular(10.r)
                                          ),
                                          width: double.infinity,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _launchUrl(String lat, String lng) async {
    final url =
        'https://www.google.com/maps/place/@$lat,$lng,15z/data=!4m6!3m5!1s0x3be04f4dcea15481:0x108f11e74ee6c825!8m2!3d21.2475295!4d72.8837534!16s%2Fg%2F11clyblcnc?entry=ttu&g_ep=EgoyMDI1MDExMC4wIKXMDSoASAFQAw%3D%3D';
    if (!await launchUrl(Uri.parse(url))) {
      debugPrint('Could not launch $url');
    }
  }
}
