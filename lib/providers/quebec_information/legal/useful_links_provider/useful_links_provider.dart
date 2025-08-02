import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/api_model_classes/quebec_information/legal/useful_link_model.dart';


import '../../../../api/api_services/quebec_information/quebec_information_services.dart';


final usefulLinksProvider = FutureProvider<UsefulLinkModel?>((ref) async {
  return QuebecInformationServices.getUsefulLinkData();
});