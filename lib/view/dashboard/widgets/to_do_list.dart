import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/view/dashboard/widgets/growth_poles_card.dart';
import 'package:ir_mobile_app/view/dashboard/widgets/job_offer_card.dart';
import 'package:ir_mobile_app/view/dashboard/widgets/to_do_card.dart';
import 'package:ir_mobile_app/view/dashboard/widgets/to_do_dialog.dart';
import 'package:ir_mobile_app/view/dashboard/widgets/update_news_card.dart';

class ToDoList extends StatelessWidget {
  const ToDoList({super.key});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      options: CarouselOptions(
        height: 150.h,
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
                        return const ToDoDialog();
                      },
                    );
                  },
                  child: const ToDoCard());
            },
          );
        },
      ).toList(),
    );
  }
}
