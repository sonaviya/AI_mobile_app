import 'package:flutter_riverpod/flutter_riverpod.dart';

final professionalContactCategoriesProvider = StateProvider<List<String>>(
  (ref) {
    return [
      'Lawyer',
      'Accountant',
      'Dentist',
      'Teacher',
      'Insurance Brokers',
    ];
  },
);

final selectedContactCategory = StateProvider<String>((ref) => 'Lawyer');
