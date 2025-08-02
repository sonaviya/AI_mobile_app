import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/models/community_filter/community_filter.dart';


final communityFilterDataProvider = Provider<List<CommunityFilterModel>>((ref) {
  return [
    CommunityFilterModel(
      image: '',
      address: '6 Rue Iberville, Rivière-du-Loup, QC G5R 1G7, Canada',
      website: 'acefgp@videotron.ca',
      phone: [
        '418 867-8545',
        '1 866 762-0269',
      ],
      title: 'ACEF du Grand-Portage',
      distance: '0.5 km',
    ),
    CommunityFilterModel(
      image: '',
      address:
      '180 des Gouverneurs Street, suite 125 Rimouski (Quebec) G5L 8G1',
      website: '-',
      phone: [
        '418 722-7770',
        '1 855 345-7770',
      ],
      title: 'Bas-Saint-Laurent Community Justice Center',
      distance: '0.5 km',
    ),
    CommunityFilterModel(
      image: '',
      address: '320, Saint-Germain E, bureau 601, Rimouski, QC, G5L 1C2',
      website: 'ccjbslg@ccjbslg.qc.ca',
      phone: [
        '418-722-4422',
        '418-723-2434',
      ],
      title: 'Community Legal Centre of the Lower St. Lawrence Gaspé Region',
      distance: '0.5 km',
    ),
  ];
});
