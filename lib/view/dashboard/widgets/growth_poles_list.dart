import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/view/dashboard/widgets/growth_poles_card.dart';
import 'package:ir_mobile_app/view/dashboard/widgets/job_offer_card.dart';
import 'package:ir_mobile_app/view/dashboard/widgets/update_news_card.dart';

class GrowthPolesList extends StatelessWidget {
  const GrowthPolesList({super.key});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      options: CarouselOptions(
        height: 220.h,
        viewportFraction: 1,
      ),
      items: [1, 2, 3, 4, 5].map(
            (i) {
          return Builder(
            builder: (BuildContext context) {
              return const GrowthPolesCard();
            },
          );
        },
      ).toList(),
    );
  }
}
