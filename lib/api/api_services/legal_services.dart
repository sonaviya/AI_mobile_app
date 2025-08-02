import 'package:dio/dio.dart';
import 'package:ir_mobile_app/api_model_classes/quebec_information/legal/free_legal_aid_model.dart';
import '../api_url.dart';
import '../base_service.dart';
import '../print_api_name_and_response.dart';

class LegalServices {
  /// GET FREE LEGAL AID DATA
  static Future<FreeLegalAidModel?> getFreeLegalAidData(String cityId) async {
    try {
      final response = await BaseService().get(ApiUrl.getLegalAid,
          isShowMessage: false, queryParameters: {"city": cityId});

      PrintAPINameAndResponse.printAPINameResponse(
        apiName: "Get Legal Aid ",
        apiUrl: ApiUrl.getLegalAid,
        response: response,
      );

      if (response.statusCode == 200) {
        return FreeLegalAidModel.fromJson(response.data);
      } else {
        return null;
      }
    } on DioException catch (e) {
      return null;
    } catch (e) {
      return null;
    }
  }
}