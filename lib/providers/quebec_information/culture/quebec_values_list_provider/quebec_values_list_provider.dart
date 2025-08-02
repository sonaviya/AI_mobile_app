import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/models/content/content.dart';

final quebecValuesListProvider = Provider<List<Content>>(
  (ref) {
    return [
      Content(
        title: 'Equality',
        description:
            "Quebec places great importance on equal rights for all individuals, regardless of their origin, gender, sexual orientation, religion, or social status.",
        imagePath: Images.equalityPng,
      ),
      Content(
        title: "Social Solidarity",
        description:
            "Solidarity and mutual support are fundamental values, reflected in a strong social protection system, universal access to healthcare and education, and a robust culture of volunteerism.",
        imagePath: Images.socialSolidarityPng,
      ),
      Content(
        title: "Social Justice",
        description:
            "Quebec advocates for a society where social justice is paramount, with ongoing efforts to reduce economic and social inequalities.",
        imagePath: Images.socialJusticePng,
      ),
      Content(
        title: "Secularism",
        description:
            "Quebec values the separation of church and state, ensuring that all beliefs are respected without interference in government affairs, which is reflected in its secular approach to public institutions.",
        imagePath: Images.secularismPng,
      ),
      Content(
        title: "Respect for Diversity",
        description:
            "The respect and acceptance of cultural, linguistic, and ethnic diversity are central to Quebec society, which values multiculturalism while preserving its Francophone identity.",
        imagePath: Images.respectForDiversityPng,
      ),
      Content(
        title: "The French Language",
        description:
            "Protecting and promoting the French language is a key value in Quebec, with strong language policies to ensure that French remains the province's primary language.",
        imagePath: Images.frenchLanguagePng,
      ),
      Content(
        title: "Respect for the environment",
        description:
            "Quebec has a deep respect for nature and the environment, manifested in progressive environmental policies and a strong commitment to the protection of natural resources.",
        imagePath: Images.respectForEnviromentPng,
      ),
      Content(
        title: "Democracy and civic participation",
        description:
            "Quebec values democracy and encourages civic participation in decision-making processes, whether through elections, public consultations, or social movements.",
        imagePath: Images.traditionsPng,
      ),
      Content(
        title: "Peace and Security",
        description:
            "Quebec prioritizes a peaceful society where the safety of all is ensured, with zero tolerance for violence and a strong respect for human rights.",
        imagePath: Images.peaceAndSecurityPng,
      ),
    ];
  },
);
