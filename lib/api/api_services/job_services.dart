import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:ir_mobile_app/api_model_classes/current_trends_model.dart';
import 'package:ir_mobile_app/api_model_classes/job_insight_model.dart';
import '../api_url.dart';
import '../base_service.dart';
import '../print_api_name_and_response.dart';

class JobServices {
  static Future<CurrentTrendsModel?> getCurrentTrends() async {
    try {
      final response =
      await BaseService().get(ApiUrl.currentTrendsApi, isShowMessage: false);

      PrintAPINameAndResponse.printAPINameResponse(
        apiName: "Current Trends",
        apiUrl: ApiUrl.currentTrendsApi,
        response: response,
      );

      if (response.statusCode == 200) {
        return CurrentTrendsModel.fromJson(response.data);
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

  static Future<JobInsightModel?> getJobSearchInsight() async {
    try {
      final response =
      await BaseService().get(ApiUrl.jobInsightApi, isShowMessage: false);

      PrintAPINameAndResponse.printAPINameResponse(
        apiName: "Job Insight",
        apiUrl: ApiUrl.jobInsightApi,
        response: response,
      );

      if (response.statusCode == 200) {
        return JobInsightModel.fromJson(response.data);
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