import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../api/api_url.dart';
import '../../../api/base_service.dart';
import '../../../api_model_classes/PlaceDetailModel.dart';

final placeDetailsProvider =
    FutureProvider.family<PlaceDetailModel?, String>((ref, placeId) async {
  return await fetchPlaceDetails(placeId, ApiUrl.googleApiKey);
});

Future<PlaceDetailModel?> fetchPlaceDetails(
    String placeId, String apiKey) async {
  try {
    final response = await BaseService().get(
      ApiUrl.placeDetailApi,
      queryParameters: {
        'placeid': placeId,
        'key': apiKey,
      },
    );
    if (response.statusCode == 200) {
      final data = response.data;
      if (data['status'] == 'OK') {
        return PlaceDetailModel.fromJson(data);
      } else {
        throw Exception('API Error: ${data['status']}');
      }
    } else {
      throw Exception('Failed to fetch place details');
    }
  } catch (e) {
    throw Exception('Error: $e');
  }
}
