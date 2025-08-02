import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/models/content/content.dart';

final quebecFestivalsListProvider = Provider<List<Content>>(
  (ref) {
    return [
      Content(
        title: 'Quebec city summer festival',
        description:
            "One of the largest music festivals in Canada, the Festival d'été de Québec attracts world-renowned artists as well as local talents. For 11 days, the city of Quebec transforms into an open-air stage with concerts spanning all musical genres.",
        imagePath:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRsUYf2qtixgevr8j8xrf8yDdg7hz7czAQxQEAYLwdu9euiR1rn',
        date: 'July 4 - July 14, 2024',
      ),
      Content(
        title: 'Just for laughs (Montréal)',
        description:
            "The largest comedy festival in the world, Just for Laughs brings together top comedians for unforgettable performances. In addition to stand-up shows, the festival features galas, street performances, and much more. ",
        imagePath:
            'https://encrypted-tbn1.gstatic.com/images?q=tbn:ANd9GcROOCd5hsLap0uAifwI5ZvGUov2ZoSiNOfM7s3jMd0Q1nrM5IAU',
        date: 'July 17 - July 28, 2024',
      ),
      Content(
        title: 'Montreal international Jazz festival',
        description:
            "A must for jazz lovers, this festival features jazz, blues, and world music artists performing on more than 20 stages, including some free outdoor venues.",
        imagePath:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSz2Yz2VpOtccnJsQ7KpYPZjS3JhDCcP3mbjSsVb0cfSgyl39cPvltcSY4TO493bujcms0&usqp=CAU',
        date: 'June 27 - July 6, 2024',
      ),
      Content(
        title: 'Quebec winter Carnival',
        description:
            "The Quebec Winter Carnival is the largest winter carnival in the world. It offers a variety of winter activities such as parades, ice sculptures, canoe races on the Saint Lawrence River, and the famous Bonhomme Carnaval mascot.",
        imagePath:
            'https://encrypted-tbn3.gstatic.com/images?q=tbn:ANd9GcSZTtLahggDiIagerNxiWvxxOoxH83CfPHbs9XJfBwQgmUpqHOw',
        date: 'February 2 - February 11, 2024',
      ),
      Content(
        title: 'Mont-Tremblant fall colors festival',
        description:
            "Celebrating the beauty of autumn, this festival invites visitors to experience the colorful landscapes of Mont-Tremblant. Outdoor activities, concerts, and artisan markets are part of the festivities.",
        imagePath:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRgf8gMx-DUcAFqjoz3p6WDTfN5FLdK_1KutQ&s',
        date: 'September 28 - October 14, 2024',
      ),
      Content(
        title: 'Saint-Tite western festival',
        description:
            "One of the largest country and western festivals in North America, this festival attracts rodeo and country music enthusiasts. Visitors can watch professional rodeos, enjoy music performances, and soak in the unique atmosphere of the village of Saint-Tite.  ",
        imagePath:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQwulZxzwF73Z_ywWaq9ZnqhjUMoVmNJ4_Z1A3PrV13mZYuc7aXDox3nu8Offi3EbC0UDA&usqp=CAU',
        date: 'September 6 - September 15, 2024',
      ),
    ];
  },
);
