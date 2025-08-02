import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/enums/bottom_nav_item.dart';
import 'package:ir_mobile_app/providers/nav_item_provider/nav_item_provider.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/vacancy/job_vacancy_screen.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/saved/saved_screen.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/school/school_view.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/validation/validation_view.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/widgets/job_navbar.dart';

class JobHomeScreen extends ConsumerStatefulWidget {
  const JobHomeScreen({super.key});

  static String route = "JobHome";

  @override
  ConsumerState<JobHomeScreen> createState() => _JObHomeScreenState();
}

class _JObHomeScreenState extends ConsumerState<JobHomeScreen> {
  Widget view(JobBottomNavItem item) {
    return switch (item) {
      JobBottomNavItem.vacancy => const JobVacancyScreen(),
      JobBottomNavItem.school => const SchoolView(),
      JobBottomNavItem.validation => const ValidationView(),
      JobBottomNavItem.saved => const SavedScreen(),
    };
  }

  @override
  Widget build(BuildContext context) {
    final currentItem = ref.watch(jobNavItemProvider);
    return Scaffold(
      backgroundColor: AppColors.lightWhite,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: view(currentItem),
            ),
            const JobCustomBottomNavBar(
              currentIndex: 0,
            ),
          ],
        ),
      ),
    );
  }
}
