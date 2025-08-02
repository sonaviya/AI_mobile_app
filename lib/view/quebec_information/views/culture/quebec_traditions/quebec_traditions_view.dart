import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/progress_indicator.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../../providers/quebec_information/culture/quebec_traditions_list_provider/current_tradition_page_provider.dart';
import '../../../../../providers/quebec_information/culture/quebec_traditions_list_provider/quebec_traditions_list_provider.dart';

class QuebecTraditionsView extends ConsumerWidget {
  const QuebecTraditionsView({super.key});

  static String route = "QuebecTraditionsView";

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final traditions = ref.watch(quebecTraditionListProvider);
    final currentPage = ref.watch(currentTraditionPageProvider);

    return Scaffold(
      backgroundColor: AppColors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 250.h,
            backgroundColor: AppColors.lightWhite,
            leading: const SizedBox(),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  SizedBox(
                    height: 300.h,
                    child: PageView.builder(
                      itemCount: traditions.length,
                      onPageChanged: (index) {
                        ref.read(currentTraditionPageProvider.notifier).state =
                            index;
                      },
                      itemBuilder: (context, index) {
                        final page = traditions[index];
                        return ClipRRect(
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(24.r),
                            bottomRight: Radius.circular(24.r),
                          ),
                          child: CachedNetworkImage(
                            imageUrl: page.imagePaths[0],
                            fit: BoxFit.cover,
                            width: double.infinity,
                            progressIndicatorBuilder: (context, url, progress) {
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
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(bottom: 50.h),
                    child: PageIndicator(
                      current: currentPage,
                      count: traditions.length,
                    ),
                  ),
                  Positioned(
                    left: 8.w,
                    top: 10.h,
                    child: const SafeArea(child: BackButtonWidget()),
                  ),
                  Positioned(
                    right: 8.w,
                    top: 10.h,
                    child: SafeArea(
                      child: Align(
                        alignment: Alignment.topRight,
                        child: Row(
                          children: [
                            Container(
                              height: 28.h,
                              width: 28.w,
                              margin: EdgeInsets.only(right: 16.w),
                              padding: EdgeInsets.all(6.w),
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white,
                              ),
                              child: Center(
                                child: Icon(
                                  Icons.share,
                                  size: 12.w,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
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
              centerTitle: true,
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: AnimatedSwitcher(
                switchInCurve: Curves.easeIn,
                switchOutCurve: Curves.easeOut,
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (Widget child, Animation<double> animation) {
                  return FadeTransition(opacity: animation, child: child);
                },
                child: Builder(
                  key: ValueKey<int>(currentPage),
                  builder: (context) {
                    final page = traditions[currentPage];
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        16.hb,
                        Text(
                          page.title,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textLightBlackColor,
                          ),
                        ),
                        16.hb,

                        // Thumbnails
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: List.generate(
                              page.imagePaths.sublist(1).length, (index) {
                            return Container(
                              height: 82.w,
                              width: 82.w,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12.r),
                                border: Border.all(
                                  color: AppColors.lightWhite.withOpacity(0.3),
                                ),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(50.r),
                                child: CachedNetworkImage(
                                  imageUrl: page.imagePaths.sublist(1)[index],
                                  fit: BoxFit.cover,
                                  progressIndicatorBuilder:
                                      (context, url, progress) {
                                    return Shimmer.fromColors(
                                      baseColor: Colors.grey.shade100,
                                      highlightColor: Colors.grey.shade300,
                                      child: Container(
                                        height: 82.h,
                                        width: 105.w,
                                        color: AppColors.darkGrey,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            );
                          }),
                        ),
                        24.hb,

                        // Description
                        Container(
                          padding: EdgeInsets.all(8.r),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            color: AppColors.white,
                          ),
                          child: Text(
                            page.description,
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w300,
                              color: AppColors.textLightBlackColor,
                              letterSpacing: 0.5,
                              height: 1.6.h,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
