import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/models/clinic/clinic.dart';

final clinicsWithoutAppointmentProvider = Provider<List<ClinicModel>>((ref) {
  return [
    ClinicModel(
      title: 'Centre De Santé Collège Canada',
      address:
          '1231, rue Sainte-Catherine Ouest, bureau 330, Montréal (Québec) H3G 1P5',
      phone: '(514) 926-7100',
      distance: '1.6 km',
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS6lcEoOmmJ4Xl9y0Fb6oKNaYY133351HHtjw&s',
    ),
    ClinicModel(
      title: "Clinique D'urgence Saint-Denis",
      address: '8415, rue Saint-Denis, bureau 101 Montréal (Québec)  H2P 2H1',
      phone: '(514) 388-5723',
      distance: '1.6 km',
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRaqBXerKYXS7aB4-_xQiNWUAIGCFyGhEnDEw&s',
    ),
    ClinicModel(
      title: 'Clinique Médicale 1851 (GMF)',
      address:
          '1851, rue Sherbrooke Est, bureau 101 Montréal (Québec)  H2K 4L5',
      phone: '(514) 524-7564',
      distance: '2.3 km',
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQNuH_dPcV4i0EfC7iVlD6wszGmuvnv8UzGEQ&s',
    ),
    ClinicModel(
      title: 'Clinique Médicale 3000',
      address: '3000, rue Bélanger, est Montréal (Québec)  H1Y 1A9',
      phone: '(514) 376-7702',
      distance: '5.5 km',
      image: 'https://www.clinique3000.ca/ressources/images/535fe3cf056c.jpg',
    ),
  ];
});
