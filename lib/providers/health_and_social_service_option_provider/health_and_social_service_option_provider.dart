import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/component_library/utils/enums/health_and_social_service_option.dart';

final healthAndSocialServiceOptionProvider =
    StateProvider<HealthAndSocialServiceOption>((ref) {
  return HealthAndSocialServiceOption.healthSystem;
});
