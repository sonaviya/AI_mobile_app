import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/models/content/content.dart';

final firstAidDataProvider = Provider<List<Content>>((ref) {
  return [
    Content(
      description:
          'WHMIS provides essential information about hazardous materials to protect workers. This helps prevent accidents and injuries.',
      imagePath: Images.safetyGuidePng,
      title: 'WHMIS: A Safety Guide',
    ),
    Content(
      description:
          "SAMPLE is a mnemonic used to assess a person's condition in an emergency. It helps ensure all important factors are considered.",
      imagePath: Images.personConditionPng,
      title: "Assessing a Person's Condition",
    ),
    Content(
      description:
          'These procedures are essential for emergency care. They help stabilize patients and prevent complications.',
      imagePath: Images.emergencyProcedurePng,
      title: 'Emergency Procedures',
    ),
    Content(
      description:
          'Following protocols ensures consistent and effective emergency care.',
      imagePath: Images.respondingToEmergenciesPng,
      title: 'Responding to Emergencies',
    ),
  ];
});
