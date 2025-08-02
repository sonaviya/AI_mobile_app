import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/models/event/event_model.dart';
import 'package:ir_mobile_app/providers/activities/events_provider/events_provider.dart';
import 'package:ir_mobile_app/providers/cities_provider/cities_provider.dart';
import 'package:ir_mobile_app/view/activities/buy_ticket_screen.dart';
import 'package:ir_mobile_app/view/activities/views/widgets/filters_widget.dart';
import 'package:ir_mobile_app/view/activities/views/widgets/find_location_widget.dart';
import '../../../component_library/custom_widgets/app_bar/app_bar_with_arrow_icon_new.dart';
import '../../../component_library/custom_widgets/custom_text_field/custom_text.dart';
import '../../city_guide/views/points_of_service/widget/build_point_of_service_cities.dart';

class EventsView extends ConsumerStatefulWidget {
  static String route = "EventsView";

  const EventsView({super.key});

  @override
  ConsumerState<EventsView> createState() => _EventsViewState();
}

class _EventsViewState extends ConsumerState<EventsView> {
  bool isAgora = false;

  @override
  Widget build(BuildContext context) {
    final selectedCity = ref.watch(selectCityActivitiesEventsCity);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppBarWithArrowIconNew(
              title: 'Quebec’s Events',
            ),
            10.hb,
            BuildPointOfServiceCities(
                isActivitiesEvents: true,
                isActivitiesDashboard: false,
                isStatistics: false,
                isTrending: false,
                isSchool: false,
                selectedCity: selectedCity ?? 'Select city'),
            8.hb,
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     // Expanded(
            //     //   child: SizedBox(
            //     //     height: 48.h,
            //     //     child: TextFormField(
            //     //       decoration: InputDecoration(
            //     //         border: OutlineInputBorder(
            //     //           borderRadius: BorderRadius.circular(100.r),
            //     //           borderSide: BorderSide(
            //     //             color: AppColors.jobSearchTextColor,
            //     //             width: 1,
            //     //           ),
            //     //         ),
            //     //         focusedBorder: OutlineInputBorder(
            //     //           borderRadius: BorderRadius.circular(100.r),
            //     //           borderSide: BorderSide(
            //     //             color: AppColors.jobSearchTextColor,
            //     //             width: 1,
            //     //           ),
            //     //         ),
            //     //         hintText: 'What service you are looking for?',
            //     //         hintStyle: TextStyle(
            //     //           fontSize: 14.sp,
            //     //           fontWeight: FontWeight.w400,
            //     //           color: AppColors.black,
            //     //         ),
            //     //         prefixIcon: Padding(
            //     //           padding: EdgeInsets.all(13.w),
            //     //           child: Container(
            //     //             height: 16.h,
            //     //             width: 16.w,
            //     //             decoration: BoxDecoration(
            //     //               image: DecorationImage(
            //     //                 image: AssetImage(
            //     //                   Images.searchPng,
            //     //                 ),
            //     //                 fit: BoxFit.contain,
            //     //               ),
            //     //             ),
            //     //           ),
            //     //         ),
            //     //       ),
            //     //     ),
            //     //   ),
            //     // ),
            //   Container(
            //   height: 50.sp,
            //   decoration: BoxDecoration(
            //       color: AppColors.white,
            //       borderRadius: BorderRadius.circular(30.r),
            //       border: Border.all(color: const Color(0xFFC8C8C9))),
            //   child: InkWell(
            //     onTap: () {
            //       showModalBottomSheet(
            //         context: context,
            //         scrollControlDisabledMaxHeightRatio: 0.9,
            //         shape: RoundedRectangleBorder(
            //           borderRadius: BorderRadius.only(
            //             topLeft: Radius.circular(16.r),
            //             topRight: Radius.circular(16.r),
            //           ),
            //         ),
            //         builder: (context) {
            //           return const FindLocationWidget();
            //         },
            //       );
            //     },
            //     child: Row(
            //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //       children: [
            //         Expanded(
            //           child: Row(
            //             children: [
            //               Padding(
            //                 padding: EdgeInsets.all(14.w),
            //                 child: Image.asset(
            //                   Images.searchIconImg,
            //                 ),
            //               ),
            //               CustomText(
            //                 title: 'Search job here...',
            //                 fontSize: 16.sp,
            //                 textColor: AppColors.textLightBlackColor.withOpacity(0.6),
            //                 fontWeight: FontWeight.w400,
            //               ),
            //             ],
            //           ),
            //         ),
            //         InkWell(
            //           onTap: () {
            //             showModalBottomSheet(
            //                 context: context,
            //                 isScrollControlled: true,
            //                 shape: RoundedRectangleBorder(
            //                   borderRadius:
            //                   BorderRadius.vertical(top: Radius.circular(20.r)),
            //                 ),
            //                 builder: (context) {
            //                   return const FindLocationWidget();
            //                 });
            //           },
            //           child: SizedBox(
            //             height: 50.sp,
            //             width: 50.sp,
            //             child: Padding(
            //               padding: EdgeInsets.all(12.w),
            //               child: Image.asset(
            //                 Images.filter,
            //                 height: 20.h,
            //                 width: 20.w,
            //               ),
            //             ),
            //           ),
            //         ),
            //       ],
            //     ),
            //   ),
            // ),
            //     12.wb,
            //     InkWell(onTap: (){
            //       showModalBottomSheet(
            //         context: context,
            //         scrollControlDisabledMaxHeightRatio: 0.96,
            //         shape: RoundedRectangleBorder(
            //           borderRadius: BorderRadius.only(
            //             topLeft: Radius.circular(16.r),
            //             topRight: Radius.circular(16.r),
            //           ),
            //         ),
            //         builder: (context) {
            //           return const FiltersWidget();
            //         },
            //       );
            //
            //
            //     },
            //       child: Image.asset(
            //         Images.filterCircle,
            //         height: 50.h,
            //         width: 50.h,
            //       ),
            //     ),
            //   ],
            // ),
            // InkWell(
            //
            //   child: Padding(
            //     padding: const EdgeInsets.all(2.0),
            //     child: Row(
            //       children: [
            //         Text(
            //           selectedCity != null
            //               ? selectedCity.name!
            //               : "Select City",
            //           style: TextStyle(
            //             fontSize: 18.sp,
            //             fontWeight: FontWeight.w700,
            //             color: AppColors.textLightBlackColor,
            //           ),
            //         ),
            //         4.wb,
            //         Icon(
            //           Icons.keyboard_arrow_down,
            //           size: 28.r,
            //         )
            //       ],
            //     ),
            //   ),
            // ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Container(
                  height: 50.sp,
                  decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(30.r),
                      border: Border.all(color: const Color(0xFFC8C8C9))),
                  child: InkWell(
                    onTap: () {
                      showModalBottomSheet(
                
                        context: context,
                        isScrollControlled: true,  // Allows full-screen height
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(20.r),
                            topRight: Radius.circular(20.r),
                          ),
                        ),
                        builder: (context) {
                          return Container(
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(20.r),
                                topRight: Radius.circular(20.r),
                              ),),
                            height: MediaQuery.of(context).size.height - 100.h, // Full height minus 100px
                            child: const FindLocationWidget(),
                          );
                        },
                      );
                    },
                    child: Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.all(14.w),
                          child: Image.asset(
                            Images.searchIconImg,
                          ),
                        ),
                        CustomText(
                          title: 'What service you are looking for?',
                          fontSize: 14.sp,
                          textColor: AppColors.textLightBlackColor.withOpacity(0.6),
                          fontWeight: FontWeight.w400,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
        9.wb,
        InkWell(
          onTap: () {
            showModalBottomSheet(
              context: context,
              scrollControlDisabledMaxHeightRatio: 0.96,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16.r),
                  topRight: Radius.circular(16.r),
                ),
              ),
              builder: (context) {
                return const FiltersWidget();
              },
            );
          },
          child: Image.asset(
            Images.filterCircle,
            height: 50.h,
            width: 50.h,
          ),
        ),


            ],
          ),
            20.hb,
            // Row(
            //   // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     InkWell(
            //       borderRadius: BorderRadius.circular(100.r),
            //       onTap: () {
            //         showModalBottomSheet(
            //           context: context,
            //           scrollControlDisabledMaxHeightRatio: 0.96,
            //           shape: RoundedRectangleBorder(
            //             borderRadius: BorderRadius.only(
            //               topLeft: Radius.circular(16.r),
            //               topRight: Radius.circular(16.r),
            //             ),
            //           ),
            //           builder: (context) {
            //             return const FiltersWidget();
            //           },
            //         );
            //       },
            //       child: Container(
            //         height: 36.h,
            //         decoration: BoxDecoration(
            //           color: AppColors.black.withOpacity(0.1),
            //           borderRadius: BorderRadius.circular(100.r),
            //         ),
            //         padding: EdgeInsets.symmetric(
            //           horizontal: 12.w,
            //           vertical: 8.h,
            //         ),
            //         child: Row(
            //           children: [
            //             Image.asset(
            //               Images.filtersIcon,
            //               height: 24.r,
            //               width: 24.r,
            //             ),
            //             2.5.wb,
            //             Text(
            //               "Filter",
            //               style: TextStyle(
            //                 color: AppColors.textLightBlackColor.withOpacity(0.8),
            //                 fontSize: 12.sp,
            //               ),
            //             ),
            //             16.wb,
            //             Icon(
            //               Icons.keyboard_arrow_down,
            //               color: AppColors.textLightBlackColor.withOpacity(0.5),
            //               size: 24.r,
            //             )
            //           ],
            //         ),
            //       ),
            //     ),
            //     10.wb,
            //     // InkWell(
            //     //   borderRadius: BorderRadius.circular(100.r),
            //     //   onTap: () {
            //     //     showModalBottomSheet(
            //     //       context: context,
            //     //       scrollControlDisabledMaxHeightRatio: 0.96,
            //     //       shape: RoundedRectangleBorder(
            //     //         borderRadius: BorderRadius.only(
            //     //           topLeft: Radius.circular(16.r),
            //     //           topRight: Radius.circular(16.r),
            //     //         ),
            //     //       ),
            //     //       builder: (context) {
            //     //         return const FiltersWidget();
            //     //       },
            //     //     );
            //     //   },
            //     //   child: Container(
            //     //     height: 36.h,
            //     //     decoration: BoxDecoration(
            //     //       color: AppColors.lightWhite,
            //     //       borderRadius: BorderRadius.circular(100.r),
            //     //     ),
            //     //     padding: EdgeInsets.symmetric(
            //     //       horizontal: 12.w,
            //     //       vertical:4.h,
            //     //     ),
            //     //     child: Row(
            //     //       children: [
            //     //         Image.asset(
            //     //           Images.calendarPng,
            //     //           height: 24.r,
            //     //           width: 24.r,
            //     //         ),
            //     //         2.5.wb,
            //     //         Text(
            //     //           "Filter",
            //     //           style: TextStyle(
            //     //             color: AppColors.textLightBlackColor.withOpacity(0.8),
            //     //             fontSize: 12.sp,
            //     //           ),
            //     //         ),
            //     //         16.wb,
            //     //         Icon(
            //     //           Icons.keyboard_arrow_down,
            //     //           color: AppColors.textLightBlackColor.withOpacity(0.5),
            //     //           size: 24.r,
            //     //         )
            //     //       ],
            //     //     ),
            //     //   ),
            //     // ),
            //     InkWell(
            //       borderRadius: BorderRadius.circular(100.r),
            //       onTap: () {
            //         setState(() {
            //           isAgora = !isAgora;
            //         });
            //       },
            //       child: Container(
            //         height: 36.h,
            //         padding: EdgeInsets.symmetric(
            //           horizontal: 30.w,
            //           vertical: 8.h,
            //         ),
            //         decoration: BoxDecoration(
            //           color: isAgora
            //               ? Color(0xFF0D1F51)
            //               : AppColors.black.withOpacity(0.1),
            //           borderRadius: BorderRadius.circular(100.r),
            //         ),
            //         child: Center(
            //           child: Text(
            //             "Agora",
            //             style: TextStyle(
            //               color: isAgora
            //                   ? Colors.white
            //                   : AppColors.textLightBlackColor.withOpacity(0.8),
            //               fontWeight: FontWeight.w400,
            //               fontSize: 12.sp,
            //             ),
            //           ),
            //         ),
            //       ),
            //     ),
            //   ],
            // ),
            Column(
              children: [
                Text(
                  "5 Available Activities Found",
                  style: TextStyle(
                    color: AppColors.textLightBlackColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 18.sp,
                  ),
                ),
              ],
            ),
            16.hb,
            if (isAgora)
              Consumer(
                builder: (context, ref, _) {
                  final events = ref.watch(eventsProvider);

                  return const Column(children: [
                    AgoraCard(),
                  ]);
                },
              )
            else
              Consumer(
                builder: (context, ref, _) {
                  final events = ref.watch(eventsProvider);

                  return Column(
                    children: List.generate(
                      events.length,
                      (index) {
                        return InkWell(
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              BuyTicketScreen.route,
                            );
                          },
                          child: EventCard(
                            event: events[index],
                          ),
                        );
                      },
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

class EventCard extends StatelessWidget {
  const EventCard({required this.event, super.key});

  final EventModel event;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            SizedBox(
              height: 140.h,
              width: double.infinity,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10.r),
                child: Image.network(
                  event.image,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Positioned(
                top: 12.h,
                right: 12.w,
                child: Image.asset(
                  Images.saveBg,
                  height: 25,
                  width: 25,
                ))
          ],
        ),
        15.hb,
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                event.name,
                style: TextStyle(
                  fontSize: 16.sp,
                  color: AppColors.textLightBlackColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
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
        18.hb,
        Row(
          children: [
            Image.asset(
              Images.twoPersonBg,
              height: 28.r,
              width: 28.r,
            ),
            6.wb,
            Text(
              '${event.followers} Creators Followers',
              style: TextStyle(
                color: AppColors.jobNavTextColor,
                fontWeight: FontWeight.w500,
                fontSize: 14.sp,
              ),
            ),
          ],
        ),
        18.hb,
        // InkWell(
        //   onTap: () {
        //     event.isFavorite = !event.isFavorite;
        //   },
        //   child: Image.asset(
        //     event.isFavorite ? Images.heartEnabledPng : Images.heartDisabledPng,
        //     height: 20.r,
        //     width: 20.r,
        //     // color: AppColors.textLightBlackColor.withOpacity(0.6),
        //   ),
        // )
      ],
    );
  }
}

class AgoraCard extends StatelessWidget {
  const AgoraCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColors.primaryColor.withOpacity(0.1),
        ),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        children: [
          SizedBox(
            height: 280.h,
            width: 319.w,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12.r),
              child: Image.network(
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSVX-WQ1cYDpvNcUdoQPZxYdCkU9XC1vNi1B5TJ4gSPewEruScfsdn794rRFh0YT8FGBAk&usqp=CAU',
                fit: BoxFit.cover,
              ),
            ),
          ),
          14.hb,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: 250.w,
                child: Text(
                  'Association of Haitians in Montreal - Cultural Festival 2024',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.textLightBlackColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Image.asset(
                Images.heartDisabledPng,
                height: 20.r,
                width: 20.r,
                color: AppColors.textLightBlackColor.withOpacity(0.6),
              )
            ],
          ),
          12.hb,
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 10.w,
                  vertical: 4.h,
                ),
                decoration: BoxDecoration(
                  color: AppColors.textLightBlackColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(100.r),
                ),
                child: Text(
                  "\$3.5",
                  style: TextStyle(
                    color: AppColors.textLightBlackColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 12.sp,
                  ),
                ),
              ),
              6.wb,
              Text(
                " Sunday, August 25, 2024 • 2:00 PM EDT",
                style: TextStyle(
                  color: AppColors.orange,
                  fontWeight: FontWeight.w400,
                  fontSize: 12.sp,
                ),
              ),
            ],
          ),
          18.hb,
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                Images.locationIcon,
                height: 16.r,
                width: 16.r,
                color: AppColors.darkGrey1.withOpacity(0.6),
              ),
              6.wb,
              Expanded(
                child: Text(
                  '1000 rue Saint-Denis, Montréal, H2X 0A9 Montréal',
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textLightBlackColor.withOpacity(0.6),
                  ),
                ),
              ),
            ],
          ),
          18.hb,
          Row(
            children: [
              Image.asset(
                Images.activityFollowersPng,
                height: 16.r,
                width: 16.r,
                color: AppColors.darkGrey1.withOpacity(0.6),
              ),
              6.wb,
              Text(
                'Hosted by Association of Haitians in Montreal',
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textLightBlackColor.withOpacity(0.6),
                ),
              ),
            ],
          ),
          18.hb,
          Row(
            children: [
              Image.asset(
                Images.usersPng,
                height: 16.r,
                width: 16.r,
                color: AppColors.darkGrey1.withOpacity(0.6),
              ),
              6.wb,
              Text(
                '350 members Estimated Attendees',
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textLightBlackColor.withOpacity(0.6),
                ),
              ),
            ],
          ),
          18.hb,
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                Images.clipboard,
                height: 16.r,
                width: 16.r,
                color: AppColors.darkGrey1.withOpacity(0.6),
              ),
              6.wb,
              SizedBox(
                width: 290.w,
                child: Text(
                  'Join us in celebrating Haitian culture at our annual festival featuring live music, traditional food stalls, and activities for the whole family!',
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textLightBlackColor.withOpacity(0.6),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
