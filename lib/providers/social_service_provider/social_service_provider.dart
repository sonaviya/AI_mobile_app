import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/models/content/content.dart';

final socialServicesProvider = Provider<List<Content>>((ref) {
  return [
    Content(
      description:
          "If you are going through difficult financial times, Quebec's social assistance program can help you cover your essential needs.",
      imagePath: Images.socialAssistancePng,
      title: 'Social Assistance',
    ),
    Content(
      description:
          'Legal aid provides essential support for legal matters, whether immigration, employment law or family rights.',
      imagePath: Images.legalAidPng,
      title: 'Legal Aid',
    ),
    Content(
      description:
          'Accompagnement Québec is a free and personalized service designed to facilitate the integration of immigrants.',
      imagePath: Images.supportQuebecPng,
      title: 'Support Quebec',
    ),
    Content(
      description:
          'Around a hundred partner community organizations offer support services to help newcomers integrate into Quebec.',
      imagePath: Images.communitySupportServicePng,
      title: 'Community Support Services Available',
    ),
    Content(
      description:
          'Food banks are there to provide emergency food assistance to those who need it.',
      imagePath: Images.foodBankPng,
      title: 'Food Bank',
    ),
  ];
});
