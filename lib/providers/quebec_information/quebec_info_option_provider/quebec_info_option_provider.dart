import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/component_library/utils/enums/quebec_info_option.dart';

final quebecInfoOptionProvider = StateProvider<QuebecInfoOption>((ref) {
  return QuebecInfoOption.history;
});
