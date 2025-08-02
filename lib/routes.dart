
import 'package:ir_mobile_app/view/activities/activities_screen.dart';
import 'package:ir_mobile_app/view/activities/buy_ticket_screen.dart';
import 'package:ir_mobile_app/view/activities/views/dashboard_view.dart';
import 'package:ir_mobile_app/view/activities/views/events_view.dart';
import 'package:ir_mobile_app/view/activities/views/favorites_view.dart';
import 'package:ir_mobile_app/view/activities/views/tickets_view.dart';
import 'package:ir_mobile_app/view/activities/views/widgets/activities_home_screen.dart';
import 'package:ir_mobile_app/view/activities/views/widgets/filters_widget.dart';
import 'package:ir_mobile_app/view/activities/views/widgets/find_location_widget.dart';
import 'package:ir_mobile_app/view/calendar/views/appointments_and_events.dart';
import 'package:ir_mobile_app/view/calendar/views/job_interviews_screen.dart';
import 'package:ir_mobile_app/view/calendar/views/legal_doc_list.dart';
import 'package:ir_mobile_app/view/calendar/views/todos_screen.dart';
import 'package:ir_mobile_app/view/city_guide/city_guide_view.dart';
import 'package:ir_mobile_app/view/city_guide/views/interactive_map/interactive_map_view.dart';
import 'package:ir_mobile_app/view/city_guide/views/local_services/local_services_view.dart';
import 'package:ir_mobile_app/view/city_guide/views/points_of_service/points_of_service_view.dart';
import 'package:ir_mobile_app/view/city_guide/views/points_of_service/widget/available_activity_place_detail_screen.dart';
import 'package:ir_mobile_app/view/city_guide/views/transportation_options/transportation_options_view.dart';
import 'package:ir_mobile_app/view/dashboard/dashboard_screen.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/application_status.dart';
// import 'package:ir_mobile_app/view/employement_and_diploma_recognition/education_institution_screen.dart';
// import 'package:ir_mobile_app/view/employement_and_diploma_recognition/vacancy/job_information_screen.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/job_home_screen.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/vacancy/job_specification_screen.dart';
// import 'package:ir_mobile_app/view/employement_and_diploma_recognition/jobs_offers_avalaible_screens.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/vacancy/labor_market/job_search_insight/job_insight_screen.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/vacancy/labor_market/job_search_insight/job_search%20_detail_screen.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/vacancy/labor_market/labor_market_home_screen.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/vacancy/labor_market/trending/trending_screen.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/saved/saved_screen.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/vacancy/widget/build_search_and_filter_on_screen.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/validation/validation_view.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/validation/widget/diploma_guide_detail_screen.dart';
// import 'package:ir_mobile_app/view/employement_and_diploma_recognition/validation_of_foriegn_diploma.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/vacancy/job_vacancy_screen.dart';
import 'package:ir_mobile_app/view/health_and_social_service/views/health_system/health_and_social_service_screen.dart';
import 'package:ir_mobile_app/view/health_and_social_service/views/health_system/health_insurance_guide_details.dart';
import 'package:ir_mobile_app/view/health_and_social_service/views/health_system/health_system_Overview.dart';
import 'package:ir_mobile_app/view/health_and_social_service/widget/health_and_social_service_home_screen.dart';
import 'package:ir_mobile_app/view/home/home_screen.dart';
import 'package:ir_mobile_app/view/learning_french_language_%20test/directory_translator/dictionary_translator_screen.dart';
import 'package:ir_mobile_app/view/learning_french_language_%20test/learn_french_language/chapter_1_2_screen.dart';
import 'package:ir_mobile_app/view/learning_french_language_%20test/learn_french_language/learn_french_language_screen.dart';
import 'package:ir_mobile_app/view/learning_french_language_%20test/learning_french_language_test_screen.dart';
import 'package:ir_mobile_app/view/learning_french_language_%20test/test_french_language/result_screen.dart';
import 'package:ir_mobile_app/view/learning_french_language_%20test/test_french_language/test_french_language_screen.dart';
import 'package:ir_mobile_app/view/networking_and_community/networking_and_community_screen.dart';
import 'package:ir_mobile_app/view/networking_and_community/professional_contact/contact_user_view.dart';
import 'package:ir_mobile_app/view/networking_and_community/user_profile/user_profile_view.dart';
import 'package:ir_mobile_app/view/notifications/notification_screen.dart';
import 'package:ir_mobile_app/view/on_boarding/create_account_screen.dart';
import 'package:ir_mobile_app/view/on_boarding/intro_screen.dart';
import 'package:ir_mobile_app/view/on_boarding/login_screen.dart';
import 'package:ir_mobile_app/view/profile/profile_screen.dart';
import 'package:ir_mobile_app/view/quebec_information/quebec_information_screen.dart';
import 'package:ir_mobile_app/view/quebec_information/views/climate/climate_details_view.dart';
import 'package:ir_mobile_app/view/quebec_information/views/culture/quebec_festivals/quebec_festivals_view.dart';
import 'package:ir_mobile_app/view/quebec_information/views/culture/quebec_foods/quebec_foods_view.dart';
import 'package:ir_mobile_app/view/quebec_information/views/culture/quebec_language/quebec_language_view.dart';
import 'package:ir_mobile_app/view/quebec_information/views/culture/quebec_traditions/quebec_traditions_view.dart';
import 'package:ir_mobile_app/view/quebec_information/views/culture/quebec_values/quebec_values_view.dart';
import 'package:ir_mobile_app/view/quebec_information/views/culture/quiz/quebec_culture_quiz.dart';
import 'package:ir_mobile_app/view/quebec_information/views/culture/quiz/quebec_culture_quiz_intro.dart';
import 'package:ir_mobile_app/view/quebec_information/views/culture/quiz/quebec_culture_quiz_questions_page.dart';
import 'package:ir_mobile_app/view/quebec_information/views/history/historical_events/historical_events_view.dart';
import 'package:ir_mobile_app/view/quebec_information/views/history/historical_figures/historical_figures_view.dart';
import 'package:ir_mobile_app/view/quebec_information/views/history/history_of_qubec/history_of_quebec_view.dart';
import 'package:ir_mobile_app/view/quebec_information/views/legal_aspect/faqs/faqs_view.dart';
import 'package:ir_mobile_app/view/quebec_information/views/legal_aspect/free_legal_aid/free_legal_aid_view.dart';
import 'package:ir_mobile_app/view/quebec_information/views/legal_aspect/key_to_navigating_quebec/key_to_navigating_quebec.dart';
import 'package:ir_mobile_app/view/quebec_information/views/legal_aspect/quiz/legal_aspect_quiz.dart';
import 'package:ir_mobile_app/view/quebec_information/views/legal_aspect/quiz/legal_aspect_quiz_intro.dart';
import 'package:ir_mobile_app/view/quebec_information/views/legal_aspect/quiz/legal_aspect_quiz_questions_page.dart';
import 'package:ir_mobile_app/view/quebec_information/views/legal_aspect/useful_links/useful_links_view.dart';
import 'package:ir_mobile_app/view/support/contact_tipline.dart';
import 'package:ir_mobile_app/view/support/support_and_advice_main_page.dart';

getRoutes() {
  return {
    IntroScreen.route: (context) => IntroScreen(),
    HomeScreen.route: (context) => const HomeScreen(),
    JobHomeScreen.route: (context) => const JobHomeScreen(),
    CreateAccountScreen.route: (context) => const CreateAccountScreen(),
    LoginScreen.route: (context) => const LoginScreen(),
    DashboardScreen.route: (context) => const DashboardScreen(),
    QuebecInformationScreen.route: (context) => const QuebecInformationScreen(),
    QuebecHistoryView.route: (context) => const QuebecHistoryView(),
    HistoricalEventsView.route: (context) => const HistoricalEventsView(),
    HistoricalFiguresView.route: (context) => HistoricalFiguresView(),
    QuebecValuesView.route: (context) => const QuebecValuesView(),
    QuebecTraditionsView.route: (context) => const QuebecTraditionsView(),
    QuebecLanguageView.route: (context) => const QuebecLanguageView(),
    QuebecFestivalsView.route: (context) => const QuebecFestivalsView(),
    QuebecFoodsView.route: (context) => const QuebecFoodsView(),
    ClimateDetailsView.route: (context) => const ClimateDetailsView(),
    ProfileScreen.route: (context) => const ProfileScreen(),
    NotificationScreen.route: (context) => const NotificationScreen(),

    /// [Quebec Quiz]
    QuebecCultureQuiz.route: (context) => const QuebecCultureQuiz(),
    QuebecCultureQuizIntro.route: (context) => const QuebecCultureQuizIntro(),
    QuebecCultureQuizQuestionsPage.route: (context) =>
        const QuebecCultureQuizQuestionsPage(),

    /// [Important Legal Aspects]
    KeyToNavigatingQuebec.route: (context) => const KeyToNavigatingQuebec(),
    FaqsView.route: (context) => const FaqsView(),
    UsefulLinksView.route: (context) => const UsefulLinksView(),
    FreeLegalAidView.route: (context) => const FreeLegalAidView(),
    LegalAspectQuiz.route: (context) => const LegalAspectQuiz(),
    LegalAspectQuizIntro.route: (context) => const LegalAspectQuizIntro(),
    LegalAspectQuizQuestionsPage.route: (context) =>
        const LegalAspectQuizQuestionsPage(),
    CityGuideScreen.route: (context) => const CityGuideScreen(),
    InteractiveMapView.route: (context) => const InteractiveMapView(),
    QuebecLocalServicesView.route: (context) => const QuebecLocalServicesView(),
    QuebecPointsOfInterestView.route: (context) => const QuebecPointsOfInterestView(),
    TransportationOptionsView.route: (context) => TransportationOptionsView(),
    // ServiceDetailsView.route: (context) => const ServiceDetailsView(),
    AvailableActivityPlaceDetailScreen.route: (context) =>
        const AvailableActivityPlaceDetailScreen(),
    HealthAndSocialServiceScreen.route: (context) =>
        const HealthAndSocialServiceScreen(),
    LearnFrenchLanguageScreen.route: (context) =>
        const LearnFrenchLanguageScreen(),
    HealthAndSocialServiceHomeScreen.route: (context) =>
    const HealthAndSocialServiceHomeScreen(),
    LearningFrenchLanguageTestScreen.route: (context) =>
        const LearningFrenchLanguageTestScreen(),
    ResultScreen.route: (context) => const ResultScreen(),
    DictionaryTranslatorScreen.route: (context) =>
        const DictionaryTranslatorScreen(),
    TestFrenchLanguageScreen.route: (context) =>
        const TestFrenchLanguageScreen(),
    Chapter12Screen.route: (context) => const Chapter12Screen(),
    HealthSystemOverview.route: (context) => HealthSystemOverview(),
    HealthInsuranceGuideDetailsView.route: (context) =>
        const HealthInsuranceGuideDetailsView(),
    JobVacancyScreen.route: (context) => const JobVacancyScreen(),
    TrendingScreen.route: (context) => const TrendingScreen(),
    // JobOffersAvalaibleScreens.route: (context) =>
    //     const JobOffersAvalaibleScreens(),
    JobSearchDetailScreen.route: (context) =>
        const JobSearchDetailScreen(),
    ApplicationStatusScreen.route: (context) => const ApplicationStatusScreen(),
    JobSearchInsightScreen.route: (context) =>  const JobSearchInsightScreen(),

    BuildSearchAndFilterOnScreen.route: (context) =>  BuildSearchAndFilterOnScreen(),
    JobSpecificationScreen.route: (context) => const JobSpecificationScreen(),
    // JobInformationScreen.route: (context) => const JobInformationScreen(),
    LaborMarketHomeScreen.route: (context) => const LaborMarketHomeScreen(),
    ValidationView.route: (context) => const ValidationView(),
    DiplomaGuideDetailScreen.route: (context) => const DiplomaGuideDetailScreen(),
    // ValidationOfForiegnDiplomaScreen.route: (context) =>
    //     const ValidationOfForiegnDiplomaScreen(),
    // EducationalInstitutesScreen.route: (context) =>
    //     const EducationalInstitutesScreen(),
    NetworkingAndCommunityScreen.route: (context) =>
        const NetworkingAndCommunityScreen(),
    UserProfileScreen.route: (context) => const UserProfileScreen(),
    ContactUserView.route: (context) => const ContactUserView(),

    ///[support and advice]
    SupportAndAdviceMainPage.route: (context) =>
        const SupportAndAdviceMainPage(),
    ContactTipLineScreen.route: (context) => const ContactTipLineScreen(),

    ActivitiesScreen.route: (context) => const ActivitiesScreen(),
    AppointmentsAndEvents.route: (context) => const AppointmentsAndEvents(),
    LegalDocExpiryList.route: (context) => const LegalDocExpiryList(),
    TodosListView.route: (context) => const TodosListView(),
    JobInterviewsView.route: (context) => const JobInterviewsView(),
    SavedScreen.route: (context) => const SavedScreen(),


    ///Activity
    ActivitiesHomeScreen.route: (context) => const ActivitiesHomeScreen(),
    DashboardView.route: (context) => const DashboardView(),
    EventsView.route: (context) => const EventsView(),
    FavoritesView.route: (context) => const FavoritesView(),
    TicketsView.route: (context) => const TicketsView(),
    TicketsView.route: (context) => const TicketsView(),
    FiltersWidget.route: (context) => const FiltersWidget(),
    FindLocationWidget.route: (context) => const FindLocationWidget(),


    BuyTicketScreen.route: (context) => const BuyTicketScreen(),
  };
}
