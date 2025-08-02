import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/enums/bottom_nav_item.dart';
import 'package:ir_mobile_app/providers/nav_item_provider/nav_item_provider.dart';
import 'package:ir_mobile_app/view/health_and_social_service/widget/health_and_social_service_nav_bar.dart';
import '../views/health_system/health_and_social_service_screen.dart';
import '../views/first_aid/first_aid_view.dart';
import '../views/health_resources/health_resources_view.dart';
import '../views/social_service/social_service_view.dart';

class HealthAndSocialServiceHomeScreen extends ConsumerStatefulWidget {
  const HealthAndSocialServiceHomeScreen({super.key});
  static String route = "HealthSystemHomeScreen";
  @override
  ConsumerState<HealthAndSocialServiceHomeScreen> createState() => _HealthSystemHomeScreenState();
}

class _HealthSystemHomeScreenState extends ConsumerState<HealthAndSocialServiceHomeScreen> {
  Widget view(HealthBottomNavItem item) {
    return switch (item) {
      HealthBottomNavItem.healthSystem => const HealthAndSocialServiceScreen(),
      HealthBottomNavItem.healthResources => const HealthResourcesView(),
      HealthBottomNavItem.firstAid =>  const FirstAidView(),
      HealthBottomNavItem.socialService =>  const SocialServiceView(),
    };
  }

  @override
  Widget build(BuildContext context) {
    final currentItem = ref.watch(HealthNavItemProvider);
    // SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    //     statusBarColor:AppColors.textLightBlackColor1
    // ));
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.lightWhite,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: view(currentItem),
            ),
            // 8.hb,
            const HealthAndSocialServiceCustomBottomNavBar(
              currentIndex: 0,
            ),
          ],
        ),
      ),
    );
  }
}
