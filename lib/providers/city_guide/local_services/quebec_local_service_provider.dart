import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/api_model_classes/city_guide_services_model.dart';
import '../../../api/api_services/city_guide/city_guide_services.dart';

final servicesProvider = StateNotifierProvider<ServicesNotifier, AsyncValue<CityGuideServiceModel?>>(
      (ref) => ServicesNotifier(),
);

class ServicesNotifier extends StateNotifier<AsyncValue<CityGuideServiceModel?>> {
  ServicesNotifier() : super(const AsyncValue.loading()) {
    fetchServices();
  }

  Future<void> fetchServices() async {
    try {
      final services = await CityGuideService.getCityGuideServices();
      if (services != null) {
        state = AsyncValue.data(services);
      } else {
        state = AsyncValue.error("Failed to load services", StackTrace.current);
      }
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }
}
