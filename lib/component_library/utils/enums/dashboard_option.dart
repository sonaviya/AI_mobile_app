import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/view/activities/activities_screen.dart';
import 'package:ir_mobile_app/view/city_guide/city_guide_view.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/vacancy/job_vacancy_screen.dart';
import 'package:ir_mobile_app/view/health_and_social_service/views/health_system/health_and_social_service_screen.dart';
import 'package:ir_mobile_app/view/networking_and_community/networking_and_community_screen.dart';
import 'package:ir_mobile_app/view/quebec_information/quebec_information_screen.dart';
import 'package:ir_mobile_app/view/support/support_and_advice_main_page.dart';

import '../../../view/activities/views/widgets/activities_home_screen.dart';
import '../../../view/employement_and_diploma_recognition/job_home_screen.dart';
import '../../../view/health_and_social_service/widget/health_and_social_service_home_screen.dart';
import '../../../view/learning_french_language_ test/learning_french_language_test_screen.dart';

enum DashboardOption {
  quebecInfo,
  cityAndAccomodationGuide,
  learningFrenchAndLanguageTest,
  // professional,
  employmentAndDiploma,
  healthAndSocialService,
  activities,
  // networkingAndCommunity,
  supportAndAdvice;

  String get name {
    return switch (this) {
      quebecInfo => 'Quebec\nInformation',
      cityAndAccomodationGuide => 'City\nguide',
      learningFrenchAndLanguageTest => 'Learning\nFrench',
      // professional => 'Professional',
      // employmentAndDiploma => 'Employment\n& Diploma',
      employmentAndDiploma => 'Jobs',
      healthAndSocialService => 'Health\n& Social', //Service
      activities => 'Activities',
      // networkingAndCommunity => 'Community',
      supportAndAdvice => 'Support'
      // supportAndAdvice => 'Support\n& Advices'
    };
  }

  String get icon {
    return switch (this) {
      quebecInfo => Images.quebecInfo,
      cityAndAccomodationGuide => Images.cityAccomodationGuide,
      learningFrenchAndLanguageTest => Images.learningFrenchAndLanguageTest,
      // professional => Images.professionalImg,
      employmentAndDiploma => Images.employmentAndDiplomaRecognition,
      healthAndSocialService => Images.healthAndSocialScience,
      activities => Images.activities,
      // networkingAndCommunity => Images.networkCommunity,
      supportAndAdvice => Images.supportAndAdvice,
    };
  }

  String get route {
    return switch (this) {
      quebecInfo => QuebecInformationScreen.route,
      cityAndAccomodationGuide => CityGuideScreen.route,
      learningFrenchAndLanguageTest => LearningFrenchLanguageTestScreen.route,
      // professional => Images.professionalImg,
      employmentAndDiploma => JobHomeScreen.route,

      healthAndSocialService => HealthAndSocialServiceHomeScreen.route,
    activities =>ActivitiesHomeScreen.route,
     // activities => ActivitiesScreen.route,
      // networkingAndCommunity => NetworkingAndCommunityScreen.route,
      // networkingAndCommunity => Images.networkCommunity,
      supportAndAdvice => SupportAndAdviceMainPage.route,
    };
  }
}
