import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/providers/social_service_provider/social_service_provider.dart';
import 'package:ir_mobile_app/view/health_and_social_service/views/social_service/widgets/community_support_widget.dart';
import 'package:ir_mobile_app/view/health_and_social_service/views/social_service/widgets/food_bank_widget.dart';
import 'package:ir_mobile_app/view/health_and_social_service/views/social_service/widgets/legal_aid_widget.dart';
import 'package:ir_mobile_app/view/health_and_social_service/views/social_service/widgets/social_assistance_widget.dart';
import 'package:ir_mobile_app/view/health_and_social_service/views/social_service/widgets/support_quebec_widget.dart';
import 'package:ir_mobile_app/view/quebec_information/widgets/quebec_basic_tile.dart';
import '../../../../component_library/assets_names/images_names.dart';
import '../../../../component_library/custom_widgets/app_bar/app_bar_with_arrow_icon_new.dart';
class SocialServiceView extends ConsumerWidget {
  const SocialServiceView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final services = ref.watch(socialServicesProvider);
    return Container(
      color: AppColors.socialServiceBg,
      child: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 20.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppBarWithArrowIconNew(
                title: 'Social Services',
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
                  services.length,
                  (index) {
                    final service = services[index];
      
                    return Padding(
                      padding: EdgeInsets.only(bottom: 16.h),
                      child: QuebecBasicTile1(
                        description: service.description,
                        image: service.imagePath,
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
                              return showWidget(service.title);
                            },
                          );
                        },
                        title: service.title,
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
    if (title.toLowerCase().contains('social')) {
      return const SocialAssistanceWidget();
    }

    if (title.toLowerCase().contains('legal')) {
      return const LegalAidWidget();
    }

    if (title.toLowerCase().contains('support quebec')) {
      return const SupportQuebecWidget();
    }
    if (title.toLowerCase().contains('community')) {
      return const CommunitySupportWidget();
    }
    if (title.toLowerCase().contains('food')) {
      return const FoodBank();
    }

    return const SocialAssistanceWidget();
  }
}
