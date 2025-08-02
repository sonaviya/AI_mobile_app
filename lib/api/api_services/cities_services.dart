import 'package:dio/dio.dart';
import 'package:ir_mobile_app/api_model_classes/quebec_city_model.dart';
import '../../api_model_classes/quebec_information/cities_model.dart';
import '../api_url.dart';
import '../base_service.dart';
import '../print_api_name_and_response.dart';

class CitiesService {
  /// GET CITIES
  static Future<CitiesModel?> getCities(String type) async {
    try {
      final response = await BaseService().get(ApiUrl.getCities,
          isShowMessage: false, queryParameters: {"type": type});

      PrintAPINameAndResponse.printAPINameResponse(
        apiName: "Get Cities ",
        apiUrl: ApiUrl.getCities,
        response: response,
      );

      if (response.statusCode == 200) {
        return CitiesModel.fromJson(response.data);
      } else {
        return null;
      }
    } on DioException catch (e) {
      return null;
    } catch (e) {
      return null;
    }
  }

  /// GET QUEBEC CITIES
  static Future<QuebecCitiesModel> fetchCities() async {
    Dio dio = Dio();

    try {
      var response = await dio.get(
        ApiUrl.countyStateCitiesUrl,
        queryParameters: {
          "country": "Canada",
          "state": "Quebec",
        },
        options: Options(headers: {"Content-Type": "application/json"}),
      );
      if (response.statusCode == 200) {
        return QuebecCitiesModel.fromJson(response.data);
      } else {
        throw Exception("Failed to load cities: ${response.statusMessage}");
      }
    } catch (e) {
      throw Exception("Error fetching cities: $e");
    }
  }

  /// GET CANADA CITIES
  static Future<CanadaCityModel> fetchCitiesAvailableActivities() async {
    Dio dio = Dio();
    try {
      var response = await dio.get(
        'https://countriesnow.space/api/v0.1/countries/cities/q',
        queryParameters: {"country": "canada"},
      );
      if (response.statusCode == 200) {
        return CanadaCityModel.fromJson(response.data);
      } else {
        throw Exception("Failed to load cities: ${response.statusMessage}");
      }
    } on DioException catch (e) {
      throw Exception(
          "Error fetching cities: ${e.response?.data ?? e.message}");
    } catch (e) {
      throw Exception("Unexpected error occurred: $e");
    }
  }
}
