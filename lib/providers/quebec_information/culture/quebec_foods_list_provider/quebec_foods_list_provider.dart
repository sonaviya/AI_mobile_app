import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/api_model_classes/quebec_information/culture/food_model.dart';
import '../../../../api/api_services/quebec_information/quebec_information_services.dart';


final quebecFoodsListProvider = FutureProvider<List<FoodData>>(
      (ref) async {
    // Fetch foods from the API
    final foodModel = await QuebecInformationServices.getFoods();
    if (foodModel != null) {
      // Convert the fetched food data into a list of Content objects
      return foodModel.data!.map((food) => FoodData(
        title: food.title,
        description: food.description,
        imagePath: food.imagePath,
      )).toList();
    } else {
      // If no data, return an empty list
      return [];
    }
  },
);