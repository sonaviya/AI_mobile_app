import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/providers/activities/events_provider/events_provider.dart';
import '../../../component_library/assets_names/images_names.dart';
import '../../../component_library/custom_widgets/app_bar/app_bar_with_arrow_icon_new.dart';
import '../../../component_library/custom_widgets/app_filled_button.dart';
import '../../../component_library/custom_widgets/round_under_line_tab_indicator.dart';
import '../../../models/event/event_model.dart';

class FavoritesView extends StatefulWidget {
  static String route = "FavoritesView";

  const FavoritesView({super.key});

  @override
  State<FavoritesView> createState() => _FavoritesViewState();
}

class _FavoritesViewState extends State<FavoritesView> with SingleTickerProviderStateMixin{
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
                  text: "Events",
                ),
                Tab(text: "Organizer"),
              ],
            ),
            10.hb,
            Expanded(
              child: TabBarView(
                physics: const NeverScrollableScrollPhysics(),
                controller: _tabController,
                children: [
                  _eventsView(),
                  _organizationView(),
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
            //             selectedOption = 'Events';
            //           });
            //         },
            //         child: Container(
            //           width: 159.w,
            //           height: 29.h,
            //           alignment: Alignment.center,
            //           decoration: BoxDecoration(
            //             color: selectedOption == 'Events'
            //                 ? AppColors.white
            //                 : const Color(0xFFF2F2F2),
            //             borderRadius: BorderRadius.circular(100.r),
            //           ),
            //           child: Text(
            //             'Events',
            //             style: TextStyle(
            //               fontSize: 12.sp,
            //               fontWeight: FontWeight.w400,
            //               color: AppColors.textLightBlackColor.withOpacity(0.6),
            //             ),
            //             textAlign: TextAlign.center,
            //           ),
            //         ),
            //       ),
            //       InkWell(
            //         borderRadius: BorderRadius.circular(100.r),
            //         onTap: () {
            //           setState(() {
            //             selectedOption = 'Organizer';
            //           });
            //         },
            //         child: Container(
            //           width: 159.w,
            //           height: 29.h,
            //           alignment: Alignment.center,
            //           decoration: BoxDecoration(
            //             color: selectedOption == 'Organizer'
            //                 ? AppColors.white
            //                 : const Color(0xFFF2F2F2),
            //             borderRadius: BorderRadius.circular(100.r),
            //           ),
            //           child: Text(
            //             'Organizer',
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

            // selectedOption == "Events"
            //     ? Text(
            //         'Fri, 30 Aug 2024',
            //         style: TextStyle(
            //           fontSize: 12.sp,
            //           fontWeight: FontWeight.w400,
            //           color: AppColors.textLightBlackColor,
            //         ),
            //         textAlign: TextAlign.center,
            //       )
            //     : Container(),
            // 12.hb,
            // selectedOption == "Events"
            //     ? Consumer(
            //         builder: (context, ref, _) {
            //           final events = ref.watch(eventsProvider);
            //           return Column(
            //             children: List.generate(
            //               events.length,
            //               (index) {
            //                 return EventCard(
            //                   event: events[index],
            //                 );
            //               },
            //             ),
            //           );
            //         },
            //       )
            //     : Center(
            //         child: Column(
            //           children: [
            //             CircleAvatar(
            //               radius: 54.r,
            //               backgroundColor: AppColors.black.withOpacity(0.03),
            //               child: Image.asset(
            //                 Images.organizerPng,
            //                 height: 50.r,
            //                 width: 50.r,
            //               ),
            //             ),
            //             12.hb,
            //             Text(
            //               "Currently you don’t have any organizer follow.Follow some organizer first.",
            //               textAlign: TextAlign.center,
            //               style: TextStyle(
            //                 color: AppColors.textLightBlackColor.withOpacity(0.6),
            //                 fontSize: 12.sp,
            //               ),
            //             ),
            //             24.hb,
            //             AppFilledButton(
            //               onTap: () {},
            //               title: 'Find organizer',
            //               width: 172,
            //               textColor: AppColors.white,
            //             ),
            //             12.hb,
            //             Row(
            //               children: [
            //                 Text(
            //                   "Organizer to follow:",
            //                   style: TextStyle(
            //                     color: AppColors.textLightBlackColor,
            //                     fontWeight: FontWeight.w500,
            //                     fontSize: 12.sp,
            //                   ),
            //                 ),
            //                 Spacer(),
            //                 Text(
            //                   "View all",
            //                   style: TextStyle(
            //                     color:
            //                         AppColors.textLightBlackColor.withOpacity(0.6),
            //                     fontWeight: FontWeight.w400,
            //                     fontSize: 12.sp,
            //                   ),
            //                 )
            //               ],
            //             ),
            //             12.hb,
            //             Container(
            //               height: 110.h,
            //               child: ListView.builder(
            //                   scrollDirection: Axis.horizontal,
            //                   itemBuilder: (context, index) {
            //                     return Padding(
            //                       padding: const EdgeInsets.all(8.0),
            //                       child: Container(
            //                         padding: EdgeInsets.all(8.r),
            //                         decoration: BoxDecoration(
            //                           color: AppColors.white,
            //                           borderRadius: BorderRadius.circular(12.r),
            //                           border: Border.all(
            //                             color: AppColors.textLightBlackColor.withOpacity(0.1),
            //                             width: 1.w,
            //                           ),
            //                         ),
            //                         child: Column(
            //                           children: [
            //                             Row(
            //                               children: [
            //                                 Image.asset(
            //                                   Images.unPng,
            //                                   height: 40.r,
            //                                   width: 40.r,
            //                                 ),
            //                                 SizedBox(
            //                                   width: 12.w,
            //                                 ),
            //                                 Text(
            //                                   "United nations",
            //                                   style: TextStyle(
            //                                     color: AppColors.textLightBlackColor,
            //                                     fontWeight: FontWeight.w400,
            //                                     fontSize: 12.sp,
            //                                   ),
            //                                 ),
            //                               ],
            //                             ),
            //                             Spacer(),
            //                             Container(
            //                               decoration: BoxDecoration(
            //                                 color: AppColors.white,
            //                                 border: Border.all(
            //                                   color: AppColors.textLightBlackColor1,
            //                                   width: 1.w,
            //                                 ),
            //                                 borderRadius: BorderRadius.circular(30.r),
            //                               ),
            //                               child: Padding(
            //                                 padding: const EdgeInsets.symmetric(
            //                                     horizontal: 50.0, vertical: 5.0),
            //                                 child: Text(
            //                                   "Follow",
            //                                   style: TextStyle(
            //                                     color: AppColors.textLightBlackColor,
            //                                     fontWeight: FontWeight.w600,
            //                                     fontSize: 12.sp,
            //                                   ),
            //                                 ),
            //                               ),
            //                             ),
            //                           ],
            //                         ),
            //                       ),
            //                     );
            //                   }),
            //             )
            //           ],
            //         ),
            //       ),
          ],
        ),
      ),
    );
  }
  Widget _eventsView(){
    return   SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          20.hb,
          Text(
            'Fri, 30 Aug 2024',
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
              color: AppColors.textLightBlackColor,
            ),
            textAlign: TextAlign.center,
          ),
          14.hb,
          Consumer(
            builder: (context, ref, _) {
              final events = ref.watch(eventsProvider);
              return Column(
                children: List.generate(
                  events.length,
                      (index) {
                    return FavouritesCard(
                      event: events[index],
                    );
                  },
                ),
              );
            },
          )
        ],
      ),
    );
  }
  Widget _organizationView(){
    return  Expanded(
      child: SingleChildScrollView(
        child: Column(
          children: [
            CircleAvatar(
              radius: 54.r,
              backgroundColor: AppColors.black.withOpacity(0.03),
              child: Image.asset(
                Images.organizerPng,
                height: 50.r,
                width: 50.r,
              ),
            ),
            12.hb,
            Text(
              "Currently you don’t have any organizer follow. Follow some organizer first.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textLightBlackColor.withOpacity(0.6),
                fontSize: 13.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            24.hb,
            AppFilledButton(
              textSize: 14.sp,
              onTap: () {},
              title: 'Find organizer',
              width: 162.w,
              height: 50.h,
              textColor: AppColors.white,
            ),
            32.hb,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Organizer to follow:",
                  style: TextStyle(
                    color: AppColors.textLightBlackColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 18.sp,
                  ),
                ),
                Text(
                  "View all",
                  style: TextStyle(
                    color: AppColors.jobNavTextColor,
                    fontWeight: FontWeight.w500,
                    fontSize: 14.sp,
                  ),
                ),
              ],
            ),
            12.hb,
            ListView.builder(
              physics: const NeverScrollableScrollPhysics(), // Keeps it part of the scroll
              shrinkWrap: true, // Allows ListView to wrap content inside Column
              itemCount: 10, // Add your actual item count here
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 80.h,
                    padding: EdgeInsets.all(8.r),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(12.r),
                     
                    ),
                    child: Row(
                      children: [
                        Image.asset(
                          Images.unPng,
                          height: 40.r,
                          width: 40.r,
                        ),
                        SizedBox(width: 12.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "United Nations",
                              style: TextStyle(
                                color: AppColors.primaryColorTemp,
                                fontWeight: FontWeight.w600,
                                fontSize: 14.sp,
                              ),
                            ),
                            5.hb,
                            Container(
                              height: 35.h,
                              width: 80.w,
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                border: Border.all(
                                  color: AppColors.primaryColor,
                                  width: 1.w,
                                ),
                                borderRadius: BorderRadius.circular(30.r),
                              ),
                              child: Center(
                                child: Text(
                                  "Follow",
                                  style: TextStyle(
                                    color: AppColors.textLightBlackColor,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12.sp,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}


class FavouritesCard extends StatelessWidget {
  const FavouritesCard({required this.event, super.key});

  final EventModel event;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 155.h,
              width: 130.w,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10.r),
                child: Image.network(
                  event.image,
                  fit: BoxFit.fill,
                ),
              ),
            ),10.wb,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.name,
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: AppColors.textLightBlackColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  12.hb,
                  Row(
                    children: [
                      Image.asset(
                        Images.calenderBg,
                        height: 28.r,
                        width: 28.r,
                      ),
                      6.wb,
                      Expanded(
                        child: Text(
                          "${event.date} • ${event.time}",
                          style: TextStyle(
                            color: AppColors.jobNavTextColor,
                            fontWeight: FontWeight.w500,
                            fontSize: 14.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                  18.hb,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(
                        Images.jobDetailLocation,
                        height: 28.r,
                        width: 28.r,
                      ),
                      6.wb,
                      Expanded(
                        child: Text(
                          event.location,
                          style: TextStyle(
                            color: AppColors.jobNavTextColor,
                            fontWeight: FontWeight.w500,
                            fontSize: 14.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                  10.hb,

                  Text(
                    "\$${event.price}",
                    style: TextStyle(
                      color: AppColors.jobHoursText,
                      fontWeight: FontWeight.w600,
                      fontSize: 20.sp,
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
       
        18.hb,
      ],
    );
  }
}