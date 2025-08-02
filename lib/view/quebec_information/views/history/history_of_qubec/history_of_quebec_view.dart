import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/quebec_information/views/history/history_of_qubec/widgets/custom_expanstion_tile.dart';
import '../../../../../component_library/lists/app_lists.dart';
import '../../../../../models/quebec_information/history/history_entry_model/history_entry_model.dart';

class QuebecHistoryView extends ConsumerWidget {
  const QuebecHistoryView({super.key});

  static String route = "QuebecHistory";

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    List<HistoryEntry> historyList =
        AppLists.historyData.map((map) => HistoryEntry.fromMap(map)).toList();
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 25.hb,
              SizedBox(
                height: 60.h,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const BackButtonWidget(),
                    Text(
                      'History of Quebec',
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
                    )
                  ],
                ),
              ),
              20.hb,
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Stack(
                          clipBehavior: Clip.none,
                          alignment: Alignment.center,
                          children: [
                            Container(
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                              ),
                              width: 250.r,
                              height: 250.r,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(200.r),
                                child: Image.asset(
                                  Images.quebecInfoBgPng,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Positioned(
                              right: 24.w,
                              bottom: 12.h,
                              child: Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: AppColors.white,
                                    width: 3.w,
                                  ),
                                ),
                                width: 40.r,
                                height: 40.r,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(200.r),
                                  child: Image.asset(
                                    Images.quebecInfoBg3Png,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              right: -2.w,
                              bottom: 43.h,
                              child: Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: AppColors.white,
                                    width: 3.w,
                                  ),
                                ),
                                width: 60.r,
                                height: 60.r,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(200.r),
                                  child: Image.asset(
                                    Images.quebecInfoBg2Png,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              right: -28.w,
                              child: Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: AppColors.white,
                                    width: 3.w,
                                  ),
                                ),
                                width: 80.r,
                                height: 80.r,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(200.r),
                                  child: Image.asset(
                                    Images.quebecInfoBg1Png,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      24.hb,
                      Text(
                        'Quebec Journey Through Time',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.primaryColorTemp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      24.hb,
                      ...historyList.map((history) {
                        return Padding(
                          padding: EdgeInsets.symmetric(vertical: 10.h),
                          child: CustomExpanstionTile(
                            title: history.title,
                            description: history.description,
                            initiallyExpanded: history.title ==
                                'Quebec History', // You can control initial expansion as needed
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
