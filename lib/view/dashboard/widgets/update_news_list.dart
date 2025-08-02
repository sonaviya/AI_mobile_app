import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/dashboard/widgets/job_offer_card.dart';
import 'package:ir_mobile_app/view/dashboard/widgets/update_news_card.dart';
import 'package:ir_mobile_app/view/dashboard/widgets/update_news_dialog.dart';

import '../../../component_library/assets_names/images_names.dart';
import '../../../component_library/colors/app_colors.dart';
import '../../../component_library/custom_widgets/custom_text_field/custom_text.dart';

class UpdateNewsList extends StatelessWidget {
  const UpdateNewsList({super.key});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      options: CarouselOptions(
        height: 140.h,
        viewportFraction: 1,
      ),
      items: [1, 2, 3, 4, 5].map(
        (i) {
          return Builder(
            builder: (BuildContext context) {
              return InkWell(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return const UpdateNewsDialog();
                      },
                    );
                  },
                  child: const UpdateNewsCard());
            },
          );
        },
      ).toList(),
    );
  }
}
