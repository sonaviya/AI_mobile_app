import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../api/api_services/quebec_information/quebec_information_services.dart';
import '../../../../api_model_classes/quebec_information/legal/faq_model.dart';


final faqsProvider = FutureProvider<FAQModel?>((ref) async {
  return QuebecInformationServices.getFAQData();
});