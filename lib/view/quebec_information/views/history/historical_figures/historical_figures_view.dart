import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/progress_indicator.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import '../../../../../component_library/lists/app_lists.dart';


class HistoricalFiguresView extends ConsumerWidget {
  HistoricalFiguresView({super.key});

  static String route = "HistoricalFiguresView";
  final pageIndexProvider = StateProvider<int>((ref) => 0);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 60.h,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const BackButtonWidget(),
                    Text(
                      'Quebec Important Historical Figures',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.primaryColorTemp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SvgPicture.asset(
                      Images.shareSvg,
                      height: 16.h,
                      width: 16.h,
                    ),
                  ],
                ),
              ),
            ),
            20.hb,
            SizedBox(
              height: 200.h,
              child: PageView.builder(
                itemCount: AppLists.historicalFigures.length,
                onPageChanged: (value) {
                  ref.read(pageIndexProvider.notifier).state = value;
                },
                itemBuilder: (context, index) {
                  final figure = AppLists.historicalFigures[index];
                  return Column(
                    children: [
                      // Image section
                      Expanded(
                        child: Center(
                          child: Image.asset(
                            /* imageUrl:*/
                            figure.imageUrl,
                            // placeholder: (context, url) =>
                            //     const CircularProgressIndicator(),
                            // errorWidget: (context, url, error) =>
                            //     const Icon(Icons.error),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            12.hb,
            Consumer(builder: (context, ref, _) {
              return Center(
                child: PageIndicator(
                  current: ref.watch(pageIndexProvider),
                  count: AppLists.historicalFigures.length,
                ),
              );
            }),
            12.hb,
            // Detail section below the image section, updates based on PageView index
            Consumer(
              builder: (context, ref, _) {
                final currentIndex = ref.watch(pageIndexProvider);
                final figure = AppLists.historicalFigures[currentIndex];
                return Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0D1F51),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(24.r),
                        topRight: Radius.circular(24.r),
                      ),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          24.hb,
                          Text(
                            figure.name,
                            style: TextStyle(
                              fontSize: 18.sp,
                              color: AppColors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          16.hb,
                          Text(
                            'Born: ${figure.born}',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: AppColors.white,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.white,
                              decorationStyle: TextDecorationStyle.dashed,
                            ),
                          ),
                          10.hb,
                          Text(
                            'Died: ${figure.died}',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: AppColors.white,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.white,
                              decorationStyle: TextDecorationStyle.dashed,
                            ),
                          ),
                          22.hb,
                          RichText(
                            textDirection: TextDirection.ltr,
                            text: TextSpan(
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: AppColors.white,
                                fontWeight: FontWeight.w300,
                                letterSpacing: 0.5,
                                height: 1.5,
                              ),
                              children: [
                                TextSpan(
                                  text: '${figure.name}\n',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                TextSpan(
                                  text: figure.description,
                                ),
                              ],
                            ),
                          ),
                          20.hb,
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
