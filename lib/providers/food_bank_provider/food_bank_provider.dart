import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/models/clinic/clinic.dart';
import 'package:ir_mobile_app/models/food_bank/food_bank_model.dart';

final foodBankProvider = Provider<List<FoodBankModel>>((ref) {
  return [
    FoodBankModel(
      title: 'Centre De Santé Collège Canada',
      address:
      '1231, rue Sainte-Catherine Ouest, bureau 330, Montréal (Québec) H3G 1P5',
      phone: '(514) 926-7100',
      distance: '1.6 km',
      image:
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS6lcEoOmmJ4Xl9y0Fb6oKNaYY133351HHtjw&s',
    ),
  ];
});
