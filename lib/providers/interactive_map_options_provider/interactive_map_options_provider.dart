import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/models/place/place.dart';
import 'package:ir_mobile_app/models/review/review_model.dart';

final interactiveMapPlacesProvider = Provider<List<PlaceModel>>((ref) {
  return [
    PlaceModel(
      icon: Images.shoppingCenterIcon,
      images: [
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR3g9nRmz9p7mnJgVpWBP4nYrLA3rImpni9tA&s',
      ],
      type: 'Retail',
      name: 'Les Galeries de la Capitale',
      phone: '+1 418-627-5800',
      address: '5401 Bd des Galeries, Québec, QC G2K 1N4, Canada',
      rating: 4.2,
      time: 'Everyday  at 10:00 am–6.00 pm',
      keywords: ['supermarket', 'food & beverage', 'movie theatre'],
      reviews: [
        ReviewModel(
          id: 1,
          userImage: 'https://eu.ui-avatars.com/api/?name=H&size=250',
          username: 'Harvey S.',
          date: '27 July 2024',
          comments:
          'It is a good place, lots of parking and walking space. The prices are not that good in all stores, there are good deals in some others.',
          rating: 5,
          gallery: [
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTW2er8bA&s'
          ],
        ),
        // Add more reviews as needed...
      ],
    ),
    PlaceModel(
      icon: Images.hospitalIcon,
      images: [
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTW2er8bA&s',
      ],
      type: 'Hospital',
      name: 'CHU de Québec - Hôpital de l’Enfant-Jésus',
      phone: '+1 418-649-0252',
      address: '1401 18e Rue, Québec, QC G1J 1Z4, Canada',
      rating: 4.3,
      time: 'Open 24 hours',
      keywords: ['emergency', 'trauma center', 'medical services'],
      reviews: [
        ReviewModel(
          id: 1,
          userImage: 'https://eu.ui-avatars.com/api/?name=J&size=250',
          username: 'Harvey S.',
          date: '18 August 2024',
          comments:
          'It is a good place, lots of parking and walking space. The prices are not that good in all stores, there are good deals in some others. The only store (that I saw) that had outlet-like prices was the PUMA. If you are lucky, it is a 30-40 mins drive.',
          rating: 4.5,
          gallery: [
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR-xYJHAc&s'
          ],
        ),
        ReviewModel(
          id: 2,
          userImage: 'https://eu.ui-avatars.com/api/?name=S&size=250',
          username: 'Amanda R.',
          date: '12 July 2024',
          comments: "Family's were definitely thought of when executed in setting up.  Something for all ages.  Very clean, and many stores here.",
          rating: 4,
          gallery: [
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTvs8bBfg&s'
          ],
        ),
        ReviewModel(
          id: 3,
          userImage: 'https://eu.ui-avatars.com/api/?name=B&size=250',
          username: 'Charles S.',
          date: '2 June 2024',
          comments: 'Stores are open for public, mendatory wearing Mask & hand sanitizarion. Food courts are open with sitting areas. Nice and clean walking corridor between the stores. Free Parking lot. Also, I saw a little train for childs ride with parents along with the walkaway. Budget friendly & huge collections.',
          rating: 4,
          gallery: [
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTE4FRlp&s'
          ],
        ),
        // Add more reviews as needed...
      ],
    ),
    PlaceModel(
      icon: Images.schoolsIcon,
      images: [
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRXd3frp&s',
      ],
      type: 'School',
      name: 'École secondaire De Rochebelle',
      phone: '+1 418-654-3930',
      address: '1090 Av. de Rochebelle, Québec, QC G1V 4P8, Canada',
      rating: 4.1,
      time: 'Monday to Friday at 8:00 am–4:00 pm',
      keywords: ['secondary school', 'education', 'high school'],
      reviews: [
        ReviewModel(
          id: 1,
          userImage: 'https://eu.ui-avatars.com/api/?name=T&size=250',
          username: 'Tim K.',
          date: '10 May 2024',
          comments:
          'A good school with dedicated teachers and modern facilities.',
          rating: 4,
          gallery: [
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRmTWyUhg&s'
          ],
        ),
        // Add more reviews as needed...
      ],
    ),

    PlaceModel(
      icon: Images.seeMoreImg,
      images: [
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT8AsNbs&s',
      ],
      type: 'See More',
      name: 'Parc de la Plage-Jacques-Cartier',
      phone: '+1 418-641-6210',
      address: '3636 Chem. du Pavillon, Québec, QC G1Y 1W2, Canada',
      rating: 4.8,
      time: 'Everyday at 8:00 am–10:00 pm',
      keywords: ['nature', 'beach', 'walking trails'],
      reviews: [
        ReviewModel(
          id: 1,
          userImage: 'https://eu.ui-avatars.com/api/?name=R&size=250',
          username: 'Rachel B.',
          date: '20 August 2024',
          comments:
              'Beautiful park with amazing views and lots of walking trails.',
          rating: 5,
          gallery: [
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSvkLRp5&s'
          ],
        ),
        // Add more reviews as needed...
      ],
    ),
    // Add similar reviews for the remaining PlaceModels...
  ];
});


