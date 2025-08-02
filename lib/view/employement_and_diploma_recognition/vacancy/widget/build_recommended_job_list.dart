import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../component_library/custom_widgets/bottom_sheet/jobs_offer_bottom_sheet.dart';
import '../../../dashboard/widgets/job_offer_card.dart';

class BuildRecommendedJobList extends StatelessWidget {
  const BuildRecommendedJobList({super.key});

  @override
  Widget build(BuildContext context) {
    return  SizedBox(
      height: 210.sp,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 5,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.only(left: 5.sp, right: 5.sp),
            child: InkWell(
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(20.r),
                      ),
                    ),
                    builder: (context) =>
                        JobDetailsBottomSheet(),
                  );
                },
                child: const JobOfferCard()),
          );
        },
      ),
    );
  }
}
