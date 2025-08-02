import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/progress_indicator.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/vacancy/labor_market/statistics/widget/build_employement_statistics_list.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/vacancy/labor_market/statistics/widget/build_employement_statistics_video_player.dart';
import '../../../../../../component_library/assets_names/images_names.dart';
import '../../../../../../component_library/colors/app_colors.dart';

final currentStatisticsPageProvider = StateProvider<int>((ref) {
  return 0;
});

class BuildEmploymentStatistics extends ConsumerStatefulWidget {
  const BuildEmploymentStatistics({super.key});

  @override
  ConsumerState<BuildEmploymentStatistics> createState() =>
      _BuildEmploymentStatisticsState();
}

class _BuildEmploymentStatisticsState extends ConsumerState<BuildEmploymentStatistics> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const BuildEmployementStatisticsList(),
            20.hb,
            Text(
              "The Beauty of Quebec City",
              style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16.sp,
                  color: AppColors.textLightBlackColor),
            ),
            16.hb,
            const BuildEmploymentStatisticsVideoPlayer(),
            10.hb,
            Stack(
              children: [
                SizedBox(
                  height: 202.sp,
                  child: PageView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 5,
                    onPageChanged: (index) {
                      ref
                          .read(currentStatisticsPageProvider.notifier)
                          .state =
                          index;
                    },
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.only(left: 10.sp),
                        child: Image.asset(Images.statisticsPageViewImage),
                      );
                    },
                  ),
                ),
                Positioned(
                  bottom: 20.h,
                  right: 0,
                  left: 0,
                  child: Center(
                      child: PageIndicator(
                        count: 5,
                        current: ref.watch(currentStatisticsPageProvider),
                        blurryColor: AppColors.white.withOpacity(0.5),
                      )),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
