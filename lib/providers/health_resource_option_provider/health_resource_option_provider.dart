import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/component_library/utils/enums/health_resource_option.dart';

final healthResourceOptionProvider = StateProvider<HealthResourceOption>((ref) {
  return HealthResourceOption.clinicWithoutAppointment;
});
