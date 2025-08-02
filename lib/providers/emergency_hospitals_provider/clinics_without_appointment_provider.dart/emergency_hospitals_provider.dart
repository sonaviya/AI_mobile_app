import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/models/clinic/clinic.dart';

final emergencyHospitalsProvider = Provider<List<ClinicModel>>((ref) {
  return [
    ClinicModel(
      title: 'Centre de santé et de services sociaux du Granit',
      address: '3569 rue Laval, Lac-Mégantic, G6B 1A5 Estrie',
      phone: '(819) 583-0330',
      distance: '2.3 km',
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTEDCSs_qUGleAkHCFvOW80INeAnhDUT-iU2A&s',
    ),
    ClinicModel(
      title: "Centre hospitalier de l'Université de Montréal",
      address: '1000 rue Saint-Denis, Montréal, H2X 0A9 Montréal',
      phone: '(514) 890-8000',
      distance: '2.3 km',
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTkd-Pclz6013kO2if2aIKX76IZ9aOo_zFUPw&s',
    ),
  ];
});
