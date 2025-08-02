import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:ir_mobile_app/api_model_classes/quebec_information/climate/climate_model.dart';
import 'package:ir_mobile_app/api_model_classes/quebec_information/legal/faq_model.dart';
import 'package:ir_mobile_app/api_model_classes/quebec_information/culture/food_model.dart';
import 'package:ir_mobile_app/api_model_classes/quebec_information/legal/legal_quiz_detail_model.dart';
import 'package:ir_mobile_app/api_model_classes/quebec_information/climate/packing_list_model.dart';
import 'package:ir_mobile_app/api_model_classes/quebec_information/climate/recommended_activities_model.dart';
import 'package:ir_mobile_app/api_model_classes/quebec_information/climate/seasonal_data_model.dart';
import 'package:ir_mobile_app/api_model_classes/quebec_information/legal/useful_link_model.dart';
import '../../../api_model_classes/quebec_information/culture/culture_quiz_detail_model.dart';
import '../../../api_model_classes/quebec_information/culture/culture_quiz_model.dart';
import '../../../api_model_classes/quebec_information/culture/culture_quiz_result_model.dart';
import '../../../api_model_classes/quebec_information/legal/legal_aspect_data_model.dart';
import '../../../api_model_classes/quebec_information/legal/legal_quiz_model.dart';
import '../../../api_model_classes/quebec_information/legal/navigation_model.dart';
import '../../api_url.dart';
import '../../base_service.dart';
import '../../print_api_name_and_response.dart';

class QuebecInformationServices {

  /// GET FOODS
  static Future<FoodModel?> getFoods() async {
    try {
      final response =
          await BaseService().get(ApiUrl.getFoods, isShowMessage: false);

      PrintAPINameAndResponse.printAPINameResponse(
        apiName: "Get Foods ",
        apiUrl: ApiUrl.getFoods,
        response: response,
      );

      if (response.statusCode == 200) {
        return FoodModel.fromJson(response.data);
      } else {
        return null;
      }
    } on DioException catch (e) {
      if (kDebugMode) {
        print("Error ---> $e");
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// GET LEGAL ASPECT
  static Future<LegalAspectDataModel?> getLegalAspect() async {
    try {
      final response =
          await BaseService().get(ApiUrl.getLegalAspects, isShowMessage: false);

      PrintAPINameAndResponse.printAPINameResponse(
        apiName: "Get Legal Aspects ",
        apiUrl: ApiUrl.getLegalAspects,
        response: response,
      );

      if (response.statusCode == 200) {
        return LegalAspectDataModel.fromJson(response.data);
      } else {
        return null;
      }
    } on DioException catch (e) {
      if (kDebugMode) {
        print("Error ---> $e");
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// GET NAVIGATION DATA
  static Future<NavigationDataModel?> getNavigationData() async {
    try {
      final response =
          await BaseService().get(ApiUrl.getNavigation, isShowMessage: false);

      PrintAPINameAndResponse.printAPINameResponse(
        apiName: "Get Navigation Data ",
        apiUrl: ApiUrl.getNavigation,
        response: response,
      );

      if (response.statusCode == 200) {
        return NavigationDataModel.fromJson(response.data);
      } else {
        return null;
      }
    } on DioException catch (e) {
      if (kDebugMode) {
        print("Error ---> $e");
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// GET FAQ DATA
  static Future<FAQModel?> getFAQData() async {
    try {
      final response =
          await BaseService().get(ApiUrl.getFaqs, isShowMessage: false);

      PrintAPINameAndResponse.printAPINameResponse(
        apiName: "Get FAQ Data ",
        apiUrl: ApiUrl.getFaqs,
        response: response,
      );

      if (response.statusCode == 200) {
        return FAQModel.fromJson(response.data);
      } else {
        return null;
      }
    } on DioException catch (e) {
      if (kDebugMode) {
        print("Error ---> $e");
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// GET USEFUL LINK DATA
  static Future<UsefulLinkModel?> getUsefulLinkData() async {
    try {
      final response =
          await BaseService().get(ApiUrl.getUsefulLinks, isShowMessage: false);

      PrintAPINameAndResponse.printAPINameResponse(
        apiName: "Get Useful Link Data ",
        apiUrl: ApiUrl.getUsefulLinks,
        response: response,
      );

      if (response.statusCode == 200) {
        return UsefulLinkModel.fromJson(response.data);
      } else {
        return null;
      }
    } on DioException catch (e) {
      if (kDebugMode) {
        print("Error ---> $e");
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// GET CLIMATE DATA
  static Future<ClimateModel?> getClimateData() async {
    try {
      final response =
          await BaseService().get(ApiUrl.getClimate, isShowMessage: false);

      PrintAPINameAndResponse.printAPINameResponse(
        apiName: "Get Climate Data ",
        apiUrl: ApiUrl.getClimate,
        response: response,
      );

      if (response.statusCode == 200) {
        return ClimateModel.fromJson(response.data);
      } else {
        return null;
      }
    } on DioException catch (e) {
      if (kDebugMode) {
        print("Error ---> $e");
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// GET SEASONAL DATA
  static Future<SeasonalDataModel?> getSeasonalData(int id) async {
    try {
      final response = await BaseService()
          .get(ApiUrl.getClimateSeasonal + id.toString(), isShowMessage: false);

      PrintAPINameAndResponse.printAPINameResponse(
        apiName: "Get Seasonal Data ",
        apiUrl: ApiUrl.getClimateSeasonal,
        response: response,
      );

      if (response.statusCode == 200) {
        return SeasonalDataModel.fromJson(response.data);
      } else {
        return null;
      }
    } on DioException catch (e) {
      if (kDebugMode) {
        print("Error ---> $e");
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// GET PACKING LIST DATA
  static Future<PackingListModel?> getPackingListData(int id) async {
    try {
      final response = await BaseService().get(
          ApiUrl.getClimatePackingList + id.toString(),
          isShowMessage: false);

      PrintAPINameAndResponse.printAPINameResponse(
        apiName: "Get Packing List Data ",
        apiUrl: ApiUrl.getClimatePackingList,
        response: response,
      );

      if (response.statusCode == 200) {
        return PackingListModel.fromJson(response.data);
      } else {
        return null;
      }
    } on DioException catch (e) {
      if (kDebugMode) {
        print("Error ---> $e");
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// GET RECOMMENDED ACTIVITIES DATA
  static Future<RecommendedActivitiesModel?> getRecommendedActivities(
      int id) async {
    try {
      final response = await BaseService().get(
          ApiUrl.getClimateRecommendedActivities + id.toString(),
          isShowMessage: false);

      PrintAPINameAndResponse.printAPINameResponse(
        apiName: "Get Recommended Activities ",
        apiUrl: ApiUrl.getClimateRecommendedActivities,
        response: response,
      );

      if (response.statusCode == 200) {
        return RecommendedActivitiesModel.fromJson(response.data);
      } else {
        return null;
      }
    } on DioException catch (e) {
      if (kDebugMode) {
        print("Error ---> $e");
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// GET CULTURE QUIZ
  static Future<CultureQuizModel?> getCultureQuiz() async {
    try {
      final response =
          await BaseService().get(ApiUrl.getCultureQuiz, isShowMessage: false);

      PrintAPINameAndResponse.printAPINameResponse(
        apiName: "Get Quiz Data ",
        apiUrl: ApiUrl.getCultureQuiz,
        response: response,
      );

      if (response.statusCode == 200) {
        return CultureQuizModel.fromJson(response.data);
      } else {
        return null;
      }
    } on DioException catch (e) {
      if (kDebugMode) {
        print("Error ---> $e");
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// GET CULTURE QUIZ DETAIL
  static Future<CultureQuizDetailModel?> getCultureDetailQuiz(int id) async {
    try {
      final response = await BaseService().get(
          ApiUrl.getCultureDetailQuiz + id.toString(),
          isShowMessage: false);

      PrintAPINameAndResponse.printAPINameResponse(
        apiName: "Get CultureQuiz Data ",
        apiUrl: ApiUrl.getCultureDetailQuiz,
        response: response,
      );

      if (response.statusCode == 200) {
        return CultureQuizDetailModel.fromJson(response.data);
      } else {
        return null;
      }
    } on DioException catch (e) {
      if (kDebugMode) {
        print("Error ---> $e");
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// SUBMIT CULTURE QUIZ ANSWER
  static Future<CultureQuizResultModel?> submitCultureQuizAns(String? quizId,
      String? totalQue, String? correctAns, bool? isLegal) async {
    try {
      final response = await BaseService().post(
          isLegal!
              ? "${ApiUrl.submitLegalQuizAns}$quizId?total_questions=$totalQue&correct_answers=$correctAns"
              : "${ApiUrl.submitCultureQuizAns}$quizId?total_questions=$totalQue&correct_answers=$correctAns",
          isShowMessage: false);

      PrintAPINameAndResponse.printAPINameResponse(
        apiName: isLegal ? "Get Legal Quiz Data " : "Get CultureQuiz Data ",
        apiUrl:
            isLegal ? ApiUrl.submitLegalQuizAns : ApiUrl.getCultureDetailQuiz,
        response: response,
      );

      if (response.statusCode == 200) {
        return CultureQuizResultModel.fromJson(response.data);
      } else {
        return null;
      }
    } on DioException catch (e) {
      if (kDebugMode) {
        print("Error ---> $e");
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// GET LEGAL QUIZ
  static Future<LegalQuizModel?> getLegalQuiz() async {
    try {
      final response =
          await BaseService().get(ApiUrl.getLegalQuiz, isShowMessage: false);

      PrintAPINameAndResponse.printAPINameResponse(
        apiName: "Get Legal Quiz Data ",
        apiUrl: ApiUrl.getLegalQuiz,
        response: response,
      );

      if (response.statusCode == 200) {
        return LegalQuizModel.fromJson(response.data);
      } else {
        return null;
      }
    } on DioException catch (e) {
      if (kDebugMode) {
        print("Error ---> $e");
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// GET LEGAL QUIZ DETAIL
  static Future<LegalQuizDetailModel?> getLegalDetailQuiz(int id) async {
    try {
      final response = await BaseService()
          .get(ApiUrl.getLegalDetailQuiz + id.toString(), isShowMessage: false);

      PrintAPINameAndResponse.printAPINameResponse(
        apiName: "Get LegalQuiz Data ",
        apiUrl: ApiUrl.getLegalDetailQuiz,
        response: response,
      );

      if (response.statusCode == 200) {
        return LegalQuizDetailModel.fromJson(response.data);
      } else {
        return null;
      }
    } on DioException catch (e) {
      if (kDebugMode) {
        print("Error ---> $e");
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}
