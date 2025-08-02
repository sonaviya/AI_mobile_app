import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../component_library/custom_widgets/bottom_sheet/jobs_offer_bottom_sheet.dart';
import '../../../dashboard/widgets/job_offer_card.dart';

class BuildJobOffersList extends StatelessWidget {
  const BuildJobOffersList({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 202.sp,
      child: PageView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 5,
        itemBuilder: (context, index) {
          return InkWell(
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.white,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                  ),
                  builder: (context) => JobDetailsBottomSheet(),
                );
              },
              child: const JobOfferCard());
        },
      ),
    );
  }
}
