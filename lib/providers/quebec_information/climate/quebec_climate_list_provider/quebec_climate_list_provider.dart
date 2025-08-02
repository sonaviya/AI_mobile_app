import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/api/api_services/quebec_information/quebec_information_services.dart';
import 'package:ir_mobile_app/api_model_classes/quebec_information/climate/climate_model.dart';


final quebecClimateListProvider = FutureProvider<ClimateModel?>((ref) async {
  return QuebecInformationServices.getClimateData();
});