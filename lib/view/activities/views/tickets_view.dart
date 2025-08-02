import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

import '../../../component_library/custom_widgets/app_bar/app_bar_with_arrow_icon_new.dart';
import '../../../component_library/custom_widgets/round_under_line_tab_indicator.dart';

class TicketsView extends StatefulWidget {
  static String route = "TicketsView";

  const TicketsView({super.key});

  @override
  State<TicketsView> createState() => _TicketsViewState();
}

class _TicketsViewState extends State<TicketsView> with SingleTickerProviderStateMixin{
  String selectedOption = 'Upcoming Tickets';
  TabController? _tabController;
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(length: 2,
      child: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 24.w, vertical: 14.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppBarWithArrowIconNew(
              title: 'Tickets',

            ),
            24.hb,
            20.hb,
            TabBar(
              controller: _tabController,
              labelColor: AppColors.textLightBlackColor1,
              unselectedLabelColor: Colors.grey,
              indicatorColor: AppColors.primaryColor,
              indicatorSize: TabBarIndicatorSize.label,
              indicator: RoundedUnderlineTabIndicator(
                color: AppColors.primaryColor, // Change to your color
                width: 60.w, // Adjust width as needed
                height: 6.h, // Adjust thickness
              ),
              labelStyle:
              TextStyle(fontWeight: FontWeight.w500, fontSize: 13.sp),
              tabs: const [
                Tab(
                  text: "Upcoming Ticket",
                ),
                Tab(text: "Past Ticket"),
              ],
            ),
            10.hb,
            Expanded(
              child: TabBarView(
                physics: const NeverScrollableScrollPhysics(),
                controller: _tabController,
                children: [
                  _upcomingTicket(),
                  _pastTicket(),
                ],
              ),
            ),
            // Container(
            //   width: 343.w,
            //   height: 37.h,
            //   decoration: BoxDecoration(
            //     color: const Color(0xFFF2F2F2),
            //     borderRadius: BorderRadius.circular(100.r),
            //   ),
            //   child: Row(
            //     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            //     children: [
            //       InkWell(
            //         borderRadius: BorderRadius.circular(100.r),
            //         onTap: () {
            //           setState(() {
            //             selectedOption = 'Upcoming Tickets';
            //           });
            //         },
            //         child: Container(
            //           width: 159.w,
            //           height: 29.h,
            //           alignment: Alignment.center,
            //           decoration: BoxDecoration(
            //             color: selectedOption == 'Upcoming Tickets'
            //                 ? AppColors.white
            //                 : const Color(0xFFF2F2F2),
            //             borderRadius: BorderRadius.circular(100.r),
            //           ),
            //           child: Text(
            //             'Upcoming Tickets',
            //             style: TextStyle(
            //               fontSize: 12.sp,
            //               fontWeight: FontWeight.w400,
            //               color: AppColors.textLightBlackColor,
            //             ),
            //             textAlign: TextAlign.center,
            //           ),
            //         ),
            //       ),
            //       InkWell(
            //         borderRadius: BorderRadius.circular(100.r),
            //         onTap: () {
            //           setState(() {
            //             selectedOption = 'Past Tickets';
            //           });
            //         },
            //         child: Container(
            //           width: 159.w,
            //           height: 29.h,
            //           alignment: Alignment.center,
            //           decoration: BoxDecoration(
            //             color: selectedOption == 'Past Tickets'
            //                 ? AppColors.white
            //                 : const Color(0xFFF2F2F2),
            //             borderRadius: BorderRadius.circular(100.r),
            //           ),
            //           child: Text(
            //             'Past Tickets',
            //             style: TextStyle(
            //               fontSize: 12.sp,
            //               fontWeight: FontWeight.w400,
            //               color: AppColors.textLightBlackColor.withOpacity(0.6),
            //             ),
            //             textAlign: TextAlign.center,
            //           ),
            //         ),
            //       ),
            //     ],
            //   ),
            // ),
            44.hb,

          ],
        ),
      ),
    );
  }
  Widget _upcomingTicket(){
    return  Center(
      child: Column(
        children: [
          20.hb,
          CircleAvatar(
            radius: 54.r,
            backgroundColor: AppColors.black.withOpacity(0.03),
            child: Image.asset(
              Images.tickets1Png,
              height: 40.r,
              width: 40.r,
            ),
          ),
          12.hb,
          Text(
            "Currently you don’t have any tickets. ",
            style: TextStyle(
              color: AppColors.jobNavTextColor,
              fontSize: 13.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          24.hb,
          AppFilledButton(height: 50.h,
            textSize: 14.sp,
            onTap: () {},
            title: 'Find New Events',
            width: 172.w  ,

          )
        ],
      ),
    );
  }
  Widget _pastTicket(){
    return Center(
      child: Column(
        children: [
          20.hb,
          CircleAvatar(
            radius: 54.r,
            backgroundColor: AppColors.black.withOpacity(0.03),
            child: Image.asset(
              Images.tickets1Png,
              height: 40.r,
              width: 40.r,
            ),
          ),
          12.hb,
          Text(
            "Currently you don’t have any tickets. ",
            style: TextStyle(
              color: AppColors.jobNavTextColor,
              fontSize: 13.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          24.hb,
          AppFilledButton(height: 50.h,
            textSize: 14.sp,
            onTap: () {},
            title: 'Find New Events',
            width: 172.w  ,

          )
        ],
      ),
    );
  }
}
