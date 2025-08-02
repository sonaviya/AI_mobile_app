import 'dart:ui';

import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';

enum QuebecInfoOption {
  history,
  culture,
  climate,
  legalAspects;

  String get name {
    if (this == QuebecInfoOption.history) {
      return "History";
    } else if (this == QuebecInfoOption.culture) {
      return "Culture";
    } else if (this == QuebecInfoOption.climate) {
      return "Climate";
    } else {
      return "Legal";
    }
  }

  String get inactiveIconPath {
    if (this == QuebecInfoOption.history) {
      return Images.historyOfQuebecInactivePng;
    } else if (this == QuebecInfoOption.culture) {
      return Images.quebecCultureInactivePng;
    } else if (this == QuebecInfoOption.climate) {
      return Images.quebecClimateInactivePng;
    } else {
      return Images.legalAspectInactivePng;
    }
  }

  Color get inactivebg {
    if (this == QuebecInfoOption.history) {
      return AppColors.navyBlue1.withOpacity(0.21);
    } else if (this == QuebecInfoOption.culture) {
      return AppColors.green1.withOpacity(0.21);
    } else if (this == QuebecInfoOption.climate) {
      return AppColors.darkRed1.withOpacity(0.20);
    } else {
      return AppColors.yellow2.withOpacity(0.23);
    }
  }

  String get activeIconPath {
    if (this == QuebecInfoOption.history) {
      return Images.quebecInfo;
    } else if (this == QuebecInfoOption.culture) {
      return Images.quebecCultureActivePng;
    } else if (this == QuebecInfoOption.climate) {
      return Images.quebecCultureActivePng;
    } else {
      return Images.legalAspectActivePng;
    }
  }

  bool get isHistory => this == QuebecInfoOption.history;
  bool get isCulture => this == QuebecInfoOption.culture;
  bool get isClimate => this == QuebecInfoOption.climate;
  bool get isLegalAspect => this == QuebecInfoOption.legalAspects;
}
