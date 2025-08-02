import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/models/content/content.dart';
import 'package:ir_mobile_app/view/quebec_information/views/culture/quebec_festivals/quebec_festivals_view.dart';
import 'package:ir_mobile_app/view/quebec_information/views/culture/quebec_foods/quebec_foods_view.dart';
import 'package:ir_mobile_app/view/quebec_information/views/culture/quebec_language/quebec_language_view.dart';
import 'package:ir_mobile_app/view/quebec_information/views/culture/quebec_traditions/quebec_traditions_view.dart';
import 'package:ir_mobile_app/view/quebec_information/views/culture/quebec_values/quebec_values_view.dart';
import 'package:ir_mobile_app/view/quebec_information/views/culture/quiz/quebec_culture_quiz.dart';

final quebecCultureListProvider = Provider<List<Content>>(
  (ref) {
    return [
      Content(
        title: 'Quebec Values',
        description:
            "Learn about the principles and beliefs that define Quebec's unique identity.",
        imagePath: Images.quebecValuesPng,
        routePath: QuebecValuesView.route,
      ),
      Content(
        title: 'Quebec Traditions',
        description: "Explore the vibrant traditions and heritage of Quebec's.",
        imagePath: Images.traditionsTPng,
        routePath: QuebecTraditionsView.route,
      ),
      Content(
        title: 'Quebec Language',
        description: "Discover what language ​​people in Quebec speak.",
        imagePath: Images.quebecLanguagePng,
        routePath: QuebecLanguageView.route,
      ),
      Content(
        title: 'Quebec Festival',
        description: "Discover Quebec's Vibrant Festivals.",
        imagePath: Images.festivalPng,
        routePath: QuebecFestivalsView.route,
      ),
      Content(
        title: 'Quebec Food',
        description:
            "Uncover the traditional dishes that embody the essence of Quebec's cuisine.",
        imagePath: Images.quebecFoodPng,
        routePath: QuebecFoodsView.route,
      ),
      Content(
        title: 'Quiz',
        description: "Do you know Quebec's culture and values?",
        imagePath: Images.quizPng,
        routePath: QuebecCultureQuiz.route,
      ),
    ];
  },
);
