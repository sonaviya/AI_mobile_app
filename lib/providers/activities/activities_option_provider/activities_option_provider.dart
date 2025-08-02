import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/component_library/utils/enums/activities_option.dart';

final activitiesOptionProvider = StateProvider<ActivitiesOption>((ref) {
  return ActivitiesOption.events;
});
