import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../api/api_services/quebec_information/quebec_information_services.dart';
import '../../../../api_model_classes/quebec_information/legal/legal_aspect_data_model.dart';


// final importantLegalAspectsListProvider = Provider<List<Content>>(
//   (ref) {
//     return [
//       Content(
//         title: 'Key to Navigating Quebec',
//         description:
//             'Discover in depth information about legal aspect of living and working in Quebec.',
//         imagePath: Images.keyToNavigatingPng,
//         routePath: KeyToNavigatingQuebec.route,
//       ),
//       Content(
//         title: 'FAQ',
//         description:
//             'Address common legal questions and concerns faced by Quebec’s newcomers.',
//         imagePath: Images.faqPng,
//         routePath: FaqsView.route,
//       ),
//       Content(
//         title: 'Useful Links',
//         description: 'Discover the important useful resources.',
//         imagePath: Images.usefulLinkPng,
//         routePath: UsefulLinksView.route,
//       ),
//       Content(
//         title: 'Free Legal Aid',
//         description: 'Discover free legal assistance centers',
//         imagePath: Images.freeLegalAidPng,
//         routePath: FreeLegalAidView.route,
//       ),
//       Content(
//         title: 'Quiz',
//         description: 'Do you know legal aspect in Quebec?',
//         imagePath: Images.quizPng,
//         routePath: LegalAspectQuiz.route,
//       ),
//     ];
//   },
// );

final importantLegalAspectsListProvider = FutureProvider<List<LegalAspectData>>(
  (ref) async {
    final legalAspectDataModel =
        await QuebecInformationServices.getLegalAspect();
    if (legalAspectDataModel != null) {
      // Convert the fetched food data into a list of Content objects
      return legalAspectDataModel.data!
          .map((legalAspect) => LegalAspectData(
                title: legalAspect.title,
                description: legalAspect.description,
                imagePath: legalAspect.imagePath,
                routePath: legalAspect.routePath,
              ))
          .toList();
    } else {
      // If no data, return an empty list
      return [];
    }
  },
);
