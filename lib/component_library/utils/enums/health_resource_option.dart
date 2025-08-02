import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';

enum HealthResourceOption {
  clinicWithoutAppointment,
  emergencies,
  mentalHealth;

  String get name {
    if (this == HealthResourceOption.clinicWithoutAppointment) {
      return "Walk in Clinic";
    } else if (this == HealthResourceOption.emergencies) {
      return "Emergencies";
    } else {
      return "Mental Health";
    }
  }

  String get imagePath {
    if (this == HealthResourceOption.clinicWithoutAppointment) {
      return Images.clinicPng;
    } else if (this == HealthResourceOption.emergencies) {
      return Images.emergencyPng;
    } else {
      return Images.mentalHealthPng;
    }
  }

  bool get isClinicAppointment =>
      this == HealthResourceOption.clinicWithoutAppointment;
  bool get isEmergencies => this == HealthResourceOption.emergencies;
  bool get isMentalHealth => this == HealthResourceOption.mentalHealth;
}
