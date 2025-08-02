import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';

enum HealthAndSocialServiceOption {
  healthSystem,
  healthResources,
  firstAid,
  socialService;

  String get name {
    if (this == HealthAndSocialServiceOption.healthSystem) {
      return "Health System";
    } else if (this == HealthAndSocialServiceOption.healthResources) {
      return "Health Resources";
    } else if (this == HealthAndSocialServiceOption.firstAid) {
      return "First Aid";
    } else {
      return "Social Services";
    }
  }

  String get iconPath {
    if (this == HealthAndSocialServiceOption.healthSystem) {
      return Images.healthSystemPng;
    } else if (this == HealthAndSocialServiceOption.healthResources) {
      return Images.healthResourcePng;
    } else if (this == HealthAndSocialServiceOption.firstAid) {
      return Images.firstAidPng;
    } else {
      return Images.socialServicePng;
    }
  }

  bool get isHealthSystem => this == HealthAndSocialServiceOption.healthSystem;
  bool get isHealthResources =>
      this == HealthAndSocialServiceOption.healthResources;
  bool get isFirstAid => this == HealthAndSocialServiceOption.firstAid;
  bool get isSocialService =>
      this == HealthAndSocialServiceOption.socialService;
}
