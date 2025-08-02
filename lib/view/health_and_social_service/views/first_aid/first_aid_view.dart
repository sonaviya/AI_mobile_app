import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/providers/first_aid_data_provider/first_aid_data_provider.dart';
import 'package:ir_mobile_app/view/health_and_social_service/views/first_aid/widgets/assesing_person_condition_widget.dart';
import 'package:ir_mobile_app/view/health_and_social_service/views/first_aid/widgets/emergency_procedure_widget.dart';
import 'package:ir_mobile_app/view/health_and_social_service/views/first_aid/widgets/responding_to_emergencies_widget.dart';
import 'package:ir_mobile_app/view/health_and_social_service/views/first_aid/widgets/safety_guide_widget.dart';
import 'package:ir_mobile_app/view/quebec_information/widgets/quebec_basic_tile.dart';
import '../../../../component_library/assets_names/images_names.dart';
import '../../../../component_library/custom_widgets/app_bar/app_bar_with_arrow_icon_new.dart';
import '../../../../component_library/custom_widgets/custom_text_field/custom_text.dart';

class FirstAidView extends ConsumerWidget {
  const FirstAidView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final firstAidList = ref.watch(firstAidDataProvider);

    return SingleChildScrollView(
      child: Container(
        color: AppColors.socialServiceBg,
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppBarWithArrowIconNew(
                title: 'First Aid',
              ),
              14.hb,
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
                    hintText: 'Search for services, places, or transport...',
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
              18.hb,
              Column(
                children: List.generate(
                  firstAidList.length,
                  (index) {
                    final firstAid = firstAidList[index];

                    return Padding(
                      padding: EdgeInsets.only(bottom: 16.h),
                      child: QuebecBasicTile1(
                        description: firstAid.description,
                        image: firstAid.imagePath,
                        onTap: () {
                          showModalBottomSheet(
                            context: context,
                            scrollControlDisabledMaxHeightRatio: 0.9,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(16.r),
                                topRight: Radius.circular(16.r),
                              ),
                            ),
                            builder: (context) {
                              return showWidget(firstAid.title);
                            },
                          );
                        },
                        title: firstAid.title,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget showWidget(String title) {
    if (title.toLowerCase().contains('safety')) {
      return const SafetyGuide();
    }

    if (title.toLowerCase().contains('condition')) {
      return const AssesingPersonConditionWidget();
    }

    if (title.toLowerCase().contains('procedure')) {
      return const EmergencyProcedureWidget();
    }
    if (title.toLowerCase().contains('responding')) {
      return const RespondingToEmergencies();
    }

    return const SafetyGuide();
  }
}
