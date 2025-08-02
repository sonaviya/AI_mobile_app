import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:ir_mobile_app/api_model_classes/city_guide_services_model.dart';

import '../../../api_model_classes/city_guide_transportation_model.dart';
import '../../api_url.dart';
import '../../base_service.dart';
import '../../print_api_name_and_response.dart';

class CityGuideService {
  /// GET CITY GUIDE SERVICES
  static Future<CityGuideServiceModel?> getCityGuideServices() async {
    try {
      final response = await BaseService()
          .get(ApiUrl.cityGuideServices, isShowMessage: false);

      PrintAPINameAndResponse.printAPINameResponse(
        apiName: "Get City Guide Services ",
        apiUrl: ApiUrl.cityGuideServices,
        response: response,
      );

      if (response.statusCode == 200) {
        return CityGuideServiceModel.fromJson(response.data);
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

  static Future<CityGuideTransportationModel?> getCityGuideTransportation(
      int cityId) async {
    try {
      print("City id City id ----->$cityId");
      final response = await BaseService().post(ApiUrl.cityGuideTransportations,
          isShowMessage: false, data: {"city": cityId.toString()});

      PrintAPINameAndResponse.printAPINameResponse(
        apiName: "Get City Guide Transportation ",
        apiUrl: ApiUrl.cityGuideTransportations,
        response: response,
      );

      if (response.statusCode == 200) {
        return CityGuideTransportationModel.fromJson(response.data);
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
