class ApiUrl {
  const ApiUrl._();

  static String baseUrl =
      'https://phplaravel-1337530-4902194.cloudwaysapps.com';

  static String midUrl = '/api/';
  static String weatherApiKey = '835a0530c72238a2795c21cde59817da';
  static String weatherWebUrl = 'https://openweathermap.org/city/';
  static String openWeatherIconUrl = 'https://openweathermap.org/img/wn/';
  static String googleApiKey = "AIzaSyBG_u4Esz5WxxwTRtJF47yxR2wOxuDATUo";
  static String googleMapImageUrl =
      "https://maps.googleapis.com/maps/api/place/photo?maxwidth=400&photoreference=";
  static String placeDetailApi =
      "https://maps.googleapis.com/maps/api/place/details/json";
  static String placesApi =
      "https://maps.googleapis.com/maps/api/place/textsearch/json";
  static String placesNearByApi =
      "https://maps.googleapis.com/maps/api/place/nearbysearch/json";
  static String countryCitiesUrl =
      'https://countriesnow.space/api/v0.1/countries/state/cities/q';
  static String countyStateCitiesUrl =
      'https://countriesnow.space/api/v0.1/countries/state/cities/q';

  static createEndPointAPIUrl(String endPoint) => midUrl + endPoint;

  /// -------------------------  Auth -------------------------///

  static String get registerApi => createEndPointAPIUrl('register');

  static String get loginApi => createEndPointAPIUrl('login');

  static String get logoutApi => createEndPointAPIUrl('logout');

  static String get verifyOtpApi => createEndPointAPIUrl('verify-otp');

  static String get getCities => createEndPointAPIUrl('quebec/cities');

  static String get getLegalAid =>
      createEndPointAPIUrl('quebec/legal-aspects/legal-aids');

  static String get getFoods => createEndPointAPIUrl('quebec/foods');

  static String get getLegalAspects =>
      createEndPointAPIUrl('quebec/legal-aspects');

  static String get getNavigation =>
      createEndPointAPIUrl('quebec/legal-aspects/navigations');

  static String get getFaqs =>
      createEndPointAPIUrl('quebec/legal-aspects/faqs');

  static String get getUsefulLinks =>
      createEndPointAPIUrl('quebec/legal-aspects/useful-links');

  static String get getClimate => createEndPointAPIUrl('quebec/climates');

  static String get getClimateSeasonal =>
      createEndPointAPIUrl('quebec/climates/seasonal/');

  static String get getClimatePackingList =>
      createEndPointAPIUrl('quebec/climates/packing-list/');

  static String get getClimateRecommendedActivities =>
      createEndPointAPIUrl('quebec/climates/recommended-activities/');

  static String get getCultureQuiz =>
      createEndPointAPIUrl('quebec/culture/quiz');

  static String get getLegalQuiz =>
      createEndPointAPIUrl('quebec/legal-aspects/quiz');

  static String get getCultureDetailQuiz =>
      createEndPointAPIUrl('quebec/culture/quiz/details/');

  static String get getLegalDetailQuiz =>
      createEndPointAPIUrl('quebec/legal-aspects/questions/');

  static String get submitCultureQuizAns =>
      createEndPointAPIUrl('quebec/culture/quiz/store/result/');

  static String get submitLegalQuizAns =>
      createEndPointAPIUrl('quebec/legal-aspects/store/result/');

  static String get cityGuideServices =>
      createEndPointAPIUrl('quebec/city-guide/services');

  static String get cityGuideTransportations =>
      createEndPointAPIUrl('quebec/city-guide/transportations');

  static String get currentTrendsApi =>
      createEndPointAPIUrl('quebec/employee/currentTrends');

  static String get jobInsightApi =>
      createEndPointAPIUrl('quebec/employee/jobSearchAdvice');
}
