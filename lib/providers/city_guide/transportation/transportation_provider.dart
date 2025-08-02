import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../api/api_services/city_guide/city_guide_services.dart';
import '../../../api_model_classes/city_guide_transportation_model.dart';

final searchQueryTransportProvider = StateProvider<String>((ref) => "");
final selectedPriceRangeProvider = StateProvider<String?>((ref) => null);
final cityGuideTransportationListProvider =
    FutureProvider.family<List<CityGuideTransportationData>, int>(
  (ref, cityId) async {
    final selectedPrice = ref.watch(selectedPriceRangeProvider);
    final cityGuideTransportationList =
        await CityGuideService.getCityGuideTransportation(cityId);

    double minPrice = 0, maxPrice = double.infinity;

    switch (selectedPrice) {
      case 'Free':
        minPrice = 0;
        maxPrice = 0;
        break;
      case '\$0 - \$50':
        minPrice = 0;
        maxPrice = 50;
        break;
      case '\$50 - \$100':
        minPrice = 50;
        maxPrice = 100;
        break;
      case '\$100 - \$200':
        minPrice = 100;
        maxPrice = 200;
        break;
      case '\$200+':
        minPrice = 200;
        maxPrice = double.infinity;
        break;
      case 'Clear':
        break;
    }

    if (cityGuideTransportationList != null) {
      // Convert the fetched food data into a list of Content objects

      return cityGuideTransportationList.data!
          .map((cityGuideTransportation) => CityGuideTransportationData(
                title: cityGuideTransportation.title,
                description: cityGuideTransportation.description,
                imagePath: cityGuideTransportation.imagePath,
                city: cityGuideTransportation.city,
                contactNo: cityGuideTransportation.contactNo,
                createdAt: cityGuideTransportation.createdAt,
                fromPrice: cityGuideTransportation.fromPrice,
                id: cityGuideTransportation.id,
                location: cityGuideTransportation.location,
                price: cityGuideTransportation.price,
                toPrice: cityGuideTransportation.toPrice,
                type: cityGuideTransportation.type,
                updatedAt: cityGuideTransportation.updatedAt,
                websiteUrl: cityGuideTransportation.websiteUrl,
              ))
          .where((item) {
        double price = double.parse(item.toPrice.toString()) ?? 0;
        return price >= minPrice && price <= maxPrice;
      }).toList();
    } else {
      // If no data, return an empty list
      return [];
    }
  },
);
