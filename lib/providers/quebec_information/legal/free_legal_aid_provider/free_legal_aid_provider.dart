import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/api/api_services/legal_services.dart';
import '../../../../api_model_classes/quebec_information/legal/free_legal_aid_model.dart';


final freeLegalAidProvider =
    FutureProvider.family<List<FreeLegalAidData>, String>((ref, cityId) async {
  return await fetchLegalAids(cityId: cityId);
});

Future<List<FreeLegalAidData>> fetchLegalAids({String? cityId}) async {
  final response = await LegalServices.getFreeLegalAidData(cityId!);

  if (response != null && response.data != null) {
    return response.data!; // Response.data is already a List<CitiesModelData>.
  } else {
    throw Exception('Failed to load legal aids');
  }
}
