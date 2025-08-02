import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/health_and_social_service/views/health_system/widget/health_overview_widget.dart';
import '../../../../models/expansion_tile_data/expansion_tile_data_model.dart';

class HealthSystemOverview extends ConsumerWidget {
  HealthSystemOverview({super.key});

  static String route = "HealthSystemDetails";
  final List<ExpansionTileData> expansionTileDataList = [
    ExpansionTileData(
      title: 'Quebec Health Care System',
      description:
          "Being healthy is important. Thanks to a multitude of clinics, hospitals and large university centers, Quebec residents benefit from diversified, high-quality care. Accessibility to services is enviable and residents benefit from the excellent coverage of a public and universal health insurance system.",
      titleBgColor: const Color(0xFF0D1F51),
      initiallyExpanded: true,
    ),
    ExpansionTileData(
      title:
          'Health insurance (RAMQ or private card): your key to accessing care',
      description:
          "To access health care in Quebec, it is essential to have health insurance. There is the RAMQ card, also called the “Sun card”, as well as private insurance for temporary residents. The RAMQ card, issued by the Régie de l’assurance santé du Québec (RAMQ), allows you to benefit from the majority of medical care free of charge.",
      titleBgColor: const Color(0xFF0D1F51),
    ),
    ExpansionTileData(
      title: 'How to get a health insurance card?',
      description: "",
      titleBgColor: const Color(0xFF0D1F51),
    ),
    ExpansionTileData(
      title: 'Family doctors: the first point of contact',
      description:
          "In Quebec, the family doctor, also called a general practitioner, is often your first contact for health care. This is a doctor who follows you throughout your life and coordinates your care, whether routine consultations or referrals to specialists.",
      titleBgColor: const Color(0xFF0D1F51),
    ),
    ExpansionTileData(
      title: 'Find a family doctor',
      description:
          """To find a family doctor, you can register at the RAMQ access desk. This service places you on a waiting list to be assigned to an available family doctor. The process may take time, especially if you do not have urgent medical needs. However, if you are pregnant or have a chronic illness, you may be prioritized.

It is also possible to ask a doctor you see, for example at a walk-in clinic, if he or she can become your family doctor.""",
      titleBgColor: const Color(0xFF0D1F51),
    ),
    ExpansionTileData(
      title: 'The health network: a well-structured system',
      description: "",
      titleBgColor: const Color(0xFF0D1F51),
    ),
    ExpansionTileData(
      title: 'Use public clinics wisely',
      description:
          "It is advisable to show up early in the morning to minimize waiting time, and to be well informed about the services offered by your local clinic. If a clinic cannot provide you with the care you need, staff will be able to direct you to the appropriate facility.",
      titleBgColor: const Color(0xFF0D1F51),
    ),
    ExpansionTileData(
      title: 'Public vs. private: the choice is yours',
      description:
          "In addition to public health facilities, which provide free care for all, you also have the option of using private health services. These services, although paid (\$150 per consultation on average), can offer you faster access or personalized care options. Choosing between public and private will depend on your specific health care needs and preferences.",
      titleBgColor: const Color(0xFF0D1F51),
    ),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: Image.asset(
              Images.healthOverview,
              width: MediaQuery.of(context).size.width, // Make it full width
              height: 280.h, // Keep height fixed
              fit: BoxFit.cover, // Use cover for better fitting
            ),
          ),
          Positioned(
            top: 50.h,
            right: 0.w,
            left: 0.w,
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Image.asset(
                      Images.whiteBack,
                      height: 25.sp,
                      width: 25.sp,
                    ),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Image.asset(
                        Images.save,
                        height: 40.sp,
                        width: 40.sp,
                      ),
                      8.wb,
                      Image.asset(
                        Images.share,
                        height: 40.sp,
                        width: 40.sp,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // White Content Container
          Positioned(
            top: 250.h,
            bottom: 0,
            right: 0,
            left: 0,
            child: Container(
              padding: EdgeInsets.all(20.r),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24.r),
                  topRight: Radius.circular(24.r),
                ),
              ),
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Quebec Health System Overview',
                        style: TextStyle(
                          fontSize: 20.sp,
                          color: AppColors.primaryColorTemp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      ListView.builder(
                        padding: EdgeInsets.symmetric(vertical: 15.h),
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: expansionTileDataList.length,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          final tileData = expansionTileDataList[index];
                          return Padding(
                            padding: EdgeInsets.only(bottom: 20.h),
                            child: HealthOverviewTile(
                              titleBgColor: tileData.titleBgColor,
                              title: tileData.title,
                              description: tileData.description,
                              initiallyExpanded: tileData.initiallyExpanded,
                              child: tileData.title ==
                                      'How to get a health insurance card?'
                                  ? Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Foreign students:",
                                          style: TextStyle(
                                            fontSize: 12.sp,
                                            color: AppColors.primaryColorTemp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        Text(
                                          "If your country has signed a social security agreement with Quebec (like France or Belgium), you can obtain the health insurance card upon your arrival. Otherwise, you will need to take out private insurance for the entire duration of your studies, often through your educational institution.\n",
                                          style: TextStyle(
                                            fontSize: 12.sp,
                                            color: AppColors.primaryColorTemp,
                                            fontWeight: FontWeight.w300,
                                          ),
                                        ),
                                        Text(
                                          "Temporary residents:",
                                          style: TextStyle(
                                            fontSize: 12.sp,
                                            color: AppColors.primaryColorTemp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        Text(
                                          "Eligibility for the health insurance card for temporary workers depends on the type of work permit and the length of your stay:",
                                          style: TextStyle(
                                            fontSize: 12.sp,
                                            color: AppColors.primaryColorTemp,
                                            fontWeight: FontWeight.w300,
                                          ),
                                        ),
                                        Row(
                                          children: [
                                            5.wb,
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        "• ",
                                                        style: TextStyle(
                                                          fontSize: 12.sp,
                                                          color: AppColors
                                                              .primaryColorTemp,
                                                          fontWeight:
                                                              FontWeight.w300,
                                                        ),
                                                      ),
                                                      Expanded(
                                                        child: Text(
                                                          "Temporary foreign workers (TET work permit): these workers must take out private insurance for the first three months of their stay. After this period, they become eligible for RAMQ. ",
                                                          style: TextStyle(
                                                            fontSize: 12.sp,
                                                            color: AppColors
                                                                .primaryColorTemp,
                                                            fontWeight:
                                                                FontWeight.w300,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        "• ",
                                                        style: TextStyle(
                                                          fontSize: 12.sp,
                                                          color: AppColors
                                                              .primaryColorTemp,
                                                          fontWeight:
                                                              FontWeight.w300,
                                                        ),
                                                      ),
                                                      Expanded(
                                                        child: Text(
                                                          "Workers with a work permit in the international mobility component (PMI - Post-study work permit): They are generally eligible for RAMQ upon arrival, provided that their work permit is valid for more than six months (RAMQ).\n",
                                                          style: TextStyle(
                                                            fontSize: 12.sp,
                                                            color: AppColors
                                                                .primaryColorTemp,
                                                            fontWeight:
                                                                FontWeight.w300,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        Text(
                                          "Permanent residents:",
                                          style: TextStyle(
                                            fontSize: 12.sp,
                                            color: AppColors.primaryColorTemp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        Text(
                                          "upon your arrival in Quebec as a permanent resident, you must apply for a health insurance card. You will be covered after a three-month waiting period.\n",
                                          style: TextStyle(
                                            fontSize: 12.sp,
                                            color: AppColors.primaryColorTemp,
                                            fontWeight: FontWeight.w300,
                                          ),
                                        ),
                                        Text(
                                          "Visitors:",
                                          style: TextStyle(
                                            fontSize: 12.sp,
                                            color: AppColors.primaryColorTemp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        Text(
                                          "Visitors to Quebec must provide private medical insurance, as they are not covered by the public plan.\n",
                                          style: TextStyle(
                                            fontSize: 12.sp,
                                            color: AppColors.primaryColorTemp,
                                            fontWeight: FontWeight.w300,
                                          ),
                                        ),
                                      ],
                                    )
                                  : tileData.title ==
                                          "The health network: a well-structured system"
                                      ? Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "The Quebec health network is organized into several types of establishments which work together to provide a complete health service:",
                                              style: TextStyle(
                                                fontSize: 12.sp,
                                                color:
                                                    AppColors.primaryColorTemp,
                                                fontWeight: FontWeight.w300,
                                              ),
                                            ),
                                            Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  "• ",
                                                  style: TextStyle(
                                                    fontSize: 12.sp,
                                                    color: AppColors
                                                        .primaryColorTemp,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                                Expanded(
                                                  child: RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text:
                                                              "Integrated health and social services centers (CISSS/CIUSSS): ",
                                                          style: TextStyle(
                                                            fontSize: 12.sp,
                                                            color: AppColors
                                                                .primaryColorTemp,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text:
                                                              "They bring together various health and social services, coordinating care in hospitals, CLSCs, and CHSLDs (accommodation and      long-term care centers).\n",
                                                          style: TextStyle(
                                                            fontSize: 12.sp,
                                                            color: AppColors
                                                                .primaryColorTemp,
                                                            fontWeight:
                                                                FontWeight.w300,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  "• ",
                                                  style: TextStyle(
                                                    fontSize: 12.sp,
                                                    color: AppColors
                                                        .primaryColorTemp,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                                Expanded(
                                                  child: RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text:
                                                              "Hospitals and university hospital centers (CHU): ",
                                                          style: TextStyle(
                                                            fontSize: 12.sp,
                                                            color: AppColors
                                                                .primaryColorTemp,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text:
                                                              "For specialized care and complex treatments, hospitals are best equipped. University hospitals, in particular, are centers of excellence where research and medical training activities also take place.\n",
                                                          style: TextStyle(
                                                            fontSize: 12.sp,
                                                            color: AppColors
                                                                .primaryColorTemp,
                                                            fontWeight:
                                                                FontWeight.w300,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  "• ",
                                                  style: TextStyle(
                                                    fontSize: 12.sp,
                                                    color: AppColors
                                                        .primaryColorTemp,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                                Expanded(
                                                  child: RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text:
                                                              "Community pharmacies:",
                                                          style: TextStyle(
                                                            fontSize: 12.sp,
                                                            color: AppColors
                                                                .primaryColorTemp,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text:
                                                              "Pharmacies in Quebec, like Jean Coutu or Pharmaprix, do not just distribute medications. They also offer immunization services, chronic disease management, and health advice.\n",
                                                          style: TextStyle(
                                                            fontSize: 12.sp,
                                                            color: AppColors
                                                                .primaryColorTemp,
                                                            fontWeight:
                                                                FontWeight.w300,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  "• ",
                                                  style: TextStyle(
                                                    fontSize: 12.sp,
                                                    color: AppColors
                                                        .primaryColorTemp,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                                Expanded(
                                                  child: RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text:
                                                              "Emergency Services: ",
                                                          style: TextStyle(
                                                            fontSize: 12.sp,
                                                            color: AppColors
                                                                .primaryColorTemp,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text:
                                                              "In the event of a medical emergency, you can go to hospital emergency services, where you will be treated immediately for serious situations.\n",
                                                          style: TextStyle(
                                                            fontSize: 12.sp,
                                                            color: AppColors
                                                                .primaryColorTemp,
                                                            fontWeight:
                                                                FontWeight.w300,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  "• ",
                                                  style: TextStyle(
                                                    fontSize: 12.sp,
                                                    color: AppColors
                                                        .primaryColorTemp,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                                Expanded(
                                                  child: RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text:
                                                              "Private clinics: ",
                                                          style: TextStyle(
                                                            fontSize: 12.sp,
                                                            color: AppColors
                                                                .primaryColorTemp,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text:
                                                              "private clinics in Quebec offer paid medical services with advantages such as faster access to care and more flexible schedules. They are often chosen for consultations without waiting times or for services not covered by the public system, such as health check-ups or specialized treatments.\n",
                                                          style: TextStyle(
                                                            fontSize: 12.sp,
                                                            color: AppColors
                                                                .primaryColorTemp,
                                                            fontWeight:
                                                                FontWeight.w300,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  "• ",
                                                  style: TextStyle(
                                                    fontSize: 12.sp,
                                                    color: AppColors
                                                        .primaryColorTemp,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                                Expanded(
                                                  child: RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text:
                                                              "Public and university clinics:",
                                                          style: TextStyle(
                                                            fontSize: 12.sp,
                                                            color: AppColors
                                                                .primaryColorTemp,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text:
                                                              "care accessible without an appointment: In every neighborhood of the province, you will find public clinics, including CLSCs (Local Community Service Centers), where you can obtain care without an appointment. In addition, several universities in Quebec, such as the University of Montreal, Sherbrooke and Laval University, have their own health clinics. These university clinics provide medical services to students, often through private insurance included in tuition. They are an excellent resource for students who need medical care while continuing their studies.\n",
                                                          style: TextStyle(
                                                            fontSize: 12.sp,
                                                            color: AppColors
                                                                .primaryColorTemp,
                                                            fontWeight:
                                                                FontWeight.w300,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        )
                                      : Text(
                                          tileData.description,
                                          style: TextStyle(
                                            fontSize: 12.sp,
                                            color: AppColors.primaryColorTemp,
                                            fontWeight: FontWeight.w300,
                                          ),
                                        ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),

      // body:
      // Column(
      //   children: [
      //     Container(
      //       height: 320.h,
      //       decoration: BoxDecoration(
      //           image: DecorationImage(
      //               image: AssetImage(Images.healthOverview,),)
      //       ),
      //     ),
      //     // Stack(
      //     //   children: [
      //     //     Image.asset(
      //     //       Images.healthOverview,
      //     //       height: 400.h,
      //     //     ),
      //     //     Positioned(
      //     //       top: 100.h,
      //     //       left: 20.w,
      //     //       child: InkWell(onTap: () {
      //     //         Navigator.pop(context);
      //     //       },
      //     //         child: Image.asset(
      //     //           Images.whiteBack,
      //     //           height: 25.h,
      //     //           width: 25.w,
      //     //         ),
      //     //       ),
      //     //     ),
      //     //     // Bookmark & Share Icons
      //     //     Positioned(
      //     //       top: 100,
      //     //       right: 20,
      //     //       child: Row(
      //     //         children: [
      //     //           Image.asset(
      //     //             Images.whiteSave,
      //     //             height: 40.sp,
      //     //             width: 40.sp,
      //     //           ),
      //     //           8.wb,
      //     //           Image.asset(
      //     //             Images.whiteShare,
      //     //             height: 40.sp,
      //     //             width: 40.sp,
      //     //           ),
      //     //         ],
      //     //       ),
      //     //     ),
      //     //
      //     //   ],
      //     // ),
      //     Expanded(
      //       child: SingleChildScrollView(
      //         child: Padding(
      //           padding: const EdgeInsets.symmetric(horizontal: 16.0),
      //           child: Column(
      //             crossAxisAlignment: CrossAxisAlignment.start,
      //             children: [
      //               Text(
      //                 'Quebec Health System Overview',
      //                 style: TextStyle(
      //                   fontSize: 20.sp,
      //                   color: AppColors.primaryColorTemp,
      //                   fontWeight: FontWeight.w600,
      //                 ),
      //               ),
      //               ListView.builder(
      //                 padding: EdgeInsets.symmetric(vertical: 15.h),
      //                 physics: const NeverScrollableScrollPhysics(),
      //                 itemCount: expansionTileDataList.length,
      //                 shrinkWrap: true,
      //                 itemBuilder: (context, index) {
      //                   final tileData = expansionTileDataList[index];
      //                   return Padding(
      //                     padding: EdgeInsets.only(bottom: 20.h),
      //                     child: CustomExpanstionTile(
      //                       titleBgColor: tileData.titleBgColor,
      //                       title: tileData.title,
      //                       description: tileData.description,
      //                       initiallyExpanded: tileData.initiallyExpanded,
      //                       child: tileData.title ==
      //                           'How to get a health insurance card?'
      //                           ? Column(
      //                         crossAxisAlignment:
      //                         CrossAxisAlignment.start,
      //                         children: [
      //                           Text(
      //                             "Foreign students:",
      //                             style: TextStyle(
      //                               fontSize: 12.sp,
      //                               color: AppColors.primaryColorTemp,
      //                               fontWeight: FontWeight.w500,
      //                             ),
      //                           ),
      //                           Text(
      //                             "If your country has signed a social security agreement with Quebec (like France or Belgium), you can obtain the health insurance card upon your arrival. Otherwise, you will need to take out private insurance for the entire duration of your studies, often through your educational institution.\n",
      //                             style: TextStyle(
      //                               fontSize: 12.sp,
      //                               color: AppColors.primaryColorTemp,
      //                               fontWeight: FontWeight.w300,
      //                             ),
      //                           ),
      //                           Text(
      //                             "Temporary residents:",
      //                             style: TextStyle(
      //                               fontSize: 12.sp,
      //                               color: AppColors.primaryColorTemp,
      //                               fontWeight: FontWeight.w500,
      //                             ),
      //                           ),
      //                           Text(
      //                             "Eligibility for the health insurance card for temporary workers depends on the type of work permit and the length of your stay:",
      //                             style: TextStyle(
      //                               fontSize: 12.sp,
      //                               color: AppColors.primaryColorTemp,
      //                               fontWeight: FontWeight.w300,
      //                             ),
      //                           ),
      //                           Row(
      //                             children: [
      //                               5.wb,
      //                               Expanded(
      //                                 child: Column(
      //                                   crossAxisAlignment:
      //                                   CrossAxisAlignment.start,
      //                                   children: [
      //                                     Row(
      //                                       crossAxisAlignment:
      //                                       CrossAxisAlignment
      //                                           .start,
      //                                       children: [
      //                                         Text(
      //                                           "• ",
      //                                           style: TextStyle(
      //                                             fontSize: 12.sp,
      //                                             color: AppColors
      //                                                 .primaryColorTemp,
      //                                             fontWeight:
      //                                             FontWeight.w300,
      //                                           ),
      //                                         ),
      //                                         Expanded(
      //                                           child: Text(
      //                                             "Temporary foreign workers (TET work permit): these workers must take out private insurance for the first three months of their stay. After this period, they become eligible for RAMQ. ",
      //                                             style: TextStyle(
      //                                               fontSize: 12.sp,
      //                                               color: AppColors
      //                                                   .primaryColorTemp,
      //                                               fontWeight:
      //                                               FontWeight.w300,
      //                                             ),
      //                                           ),
      //                                         ),
      //                                       ],
      //                                     ),
      //                                     Row(
      //                                       crossAxisAlignment:
      //                                       CrossAxisAlignment
      //                                           .start,
      //                                       children: [
      //                                         Text(
      //                                           "• ",
      //                                           style: TextStyle(
      //                                             fontSize: 12.sp,
      //                                             color: AppColors
      //                                                 .primaryColorTemp,
      //                                             fontWeight:
      //                                             FontWeight.w300,
      //                                           ),
      //                                         ),
      //                                         Expanded(
      //                                           child: Text(
      //                                             "Workers with a work permit in the international mobility component (PMI - Post-study work permit): They are generally eligible for RAMQ upon arrival, provided that their work permit is valid for more than six months (RAMQ).\n",
      //                                             style: TextStyle(
      //                                               fontSize: 12.sp,
      //                                               color: AppColors
      //                                                   .primaryColorTemp,
      //                                               fontWeight:
      //                                               FontWeight.w300,
      //                                             ),
      //                                           ),
      //                                         ),
      //                                       ],
      //                                     ),
      //                                   ],
      //                                 ),
      //                               ),
      //                             ],
      //                           ),
      //                           Text(
      //                             "Permanent residents:",
      //                             style: TextStyle(
      //                               fontSize: 12.sp,
      //                               color: AppColors.primaryColorTemp,
      //                               fontWeight: FontWeight.w500,
      //                             ),
      //                           ),
      //                           Text(
      //                             "upon your arrival in Quebec as a permanent resident, you must apply for a health insurance card. You will be covered after a three-month waiting period.\n",
      //                             style: TextStyle(
      //                               fontSize: 12.sp,
      //                               color: AppColors.primaryColorTemp,
      //                               fontWeight: FontWeight.w300,
      //                             ),
      //                           ),
      //                           Text(
      //                             "Visitors:",
      //                             style: TextStyle(
      //                               fontSize: 12.sp,
      //                               color: AppColors.primaryColorTemp,
      //                               fontWeight: FontWeight.w500,
      //                             ),
      //                           ),
      //                           Text(
      //                             "Visitors to Quebec must provide private medical insurance, as they are not covered by the public plan.\n",
      //                             style: TextStyle(
      //                               fontSize: 12.sp,
      //                               color: AppColors.primaryColorTemp,
      //                               fontWeight: FontWeight.w300,
      //                             ),
      //                           ),
      //                         ],
      //                       )
      //                           : tileData.title ==
      //                           "The health network: a well-structured system"
      //                           ? Column(
      //                         crossAxisAlignment:
      //                         CrossAxisAlignment.start,
      //                         children: [
      //                           Text(
      //                             "The Quebec health network is organized into several types of establishments which work together to provide a complete health service:",
      //                             style: TextStyle(
      //                               fontSize: 12.sp,
      //                               color:
      //                               AppColors.primaryColorTemp,
      //                               fontWeight: FontWeight.w300,
      //                             ),
      //                           ),
      //                           Row(
      //                             crossAxisAlignment:
      //                             CrossAxisAlignment.start,
      //                             children: [
      //                               Text(
      //                                 "• ",
      //                                 style: TextStyle(
      //                                   fontSize: 12.sp,
      //                                   color: AppColors
      //                                       .primaryColorTemp,
      //                                   fontWeight: FontWeight.w500,
      //                                 ),
      //                               ),
      //                               Expanded(
      //                                 child: RichText(
      //                                   text: TextSpan(
      //                                     children: [
      //                                       TextSpan(
      //                                         text:
      //                                         "Integrated health and social services centers (CISSS/CIUSSS): ",
      //                                         style: TextStyle(
      //                                           fontSize: 12.sp,
      //                                           color: AppColors
      //                                               .primaryColorTemp,
      //                                           fontWeight:
      //                                           FontWeight.w500,
      //                                         ),
      //                                       ),
      //                                       TextSpan(
      //                                         text:
      //                                         "They bring together various health and social services, coordinating care in hospitals, CLSCs, and CHSLDs (accommodation and      long-term care centers).\n",
      //                                         style: TextStyle(
      //                                           fontSize: 12.sp,
      //                                           color: AppColors
      //                                               .primaryColorTemp,
      //                                           fontWeight:
      //                                           FontWeight.w300,
      //                                         ),
      //                                       ),
      //                                     ],
      //                                   ),
      //                                 ),
      //                               ),
      //                             ],
      //                           ),
      //                           Row(
      //                             crossAxisAlignment:
      //                             CrossAxisAlignment.start,
      //                             children: [
      //                               Text(
      //                                 "• ",
      //                                 style: TextStyle(
      //                                   fontSize: 12.sp,
      //                                   color: AppColors
      //                                       .primaryColorTemp,
      //                                   fontWeight: FontWeight.w500,
      //                                 ),
      //                               ),
      //                               Expanded(
      //                                 child: RichText(
      //                                   text: TextSpan(
      //                                     children: [
      //                                       TextSpan(
      //                                         text:
      //                                         "Hospitals and university hospital centers (CHU): ",
      //                                         style: TextStyle(
      //                                           fontSize: 12.sp,
      //                                           color: AppColors
      //                                               .primaryColorTemp,
      //                                           fontWeight:
      //                                           FontWeight.w500,
      //                                         ),
      //                                       ),
      //                                       TextSpan(
      //                                         text:
      //                                         "For specialized care and complex treatments, hospitals are best equipped. University hospitals, in particular, are centers of excellence where research and medical training activities also take place.\n",
      //                                         style: TextStyle(
      //                                           fontSize: 12.sp,
      //                                           color: AppColors
      //                                               .primaryColorTemp,
      //                                           fontWeight:
      //                                           FontWeight.w300,
      //                                         ),
      //                                       ),
      //                                     ],
      //                                   ),
      //                                 ),
      //                               ),
      //                             ],
      //                           ),
      //                           Row(
      //                             crossAxisAlignment:
      //                             CrossAxisAlignment.start,
      //                             children: [
      //                               Text(
      //                                 "• ",
      //                                 style: TextStyle(
      //                                   fontSize: 12.sp,
      //                                   color: AppColors
      //                                       .primaryColorTemp,
      //                                   fontWeight: FontWeight.w500,
      //                                 ),
      //                               ),
      //                               Expanded(
      //                                 child: RichText(
      //                                   text: TextSpan(
      //                                     children: [
      //                                       TextSpan(
      //                                         text:
      //                                         "Community pharmacies:",
      //                                         style: TextStyle(
      //                                           fontSize: 12.sp,
      //                                           color: AppColors
      //                                               .primaryColorTemp,
      //                                           fontWeight:
      //                                           FontWeight.w500,
      //                                         ),
      //                                       ),
      //                                       TextSpan(
      //                                         text:
      //                                         "Pharmacies in Quebec, like Jean Coutu or Pharmaprix, do not just distribute medications. They also offer immunization services, chronic disease management, and health advice.\n",
      //                                         style: TextStyle(
      //                                           fontSize: 12.sp,
      //                                           color: AppColors
      //                                               .primaryColorTemp,
      //                                           fontWeight:
      //                                           FontWeight.w300,
      //                                         ),
      //                                       ),
      //                                     ],
      //                                   ),
      //                                 ),
      //                               ),
      //                             ],
      //                           ),
      //                           Row(
      //                             crossAxisAlignment:
      //                             CrossAxisAlignment.start,
      //                             children: [
      //                               Text(
      //                                 "• ",
      //                                 style: TextStyle(
      //                                   fontSize: 12.sp,
      //                                   color: AppColors
      //                                       .primaryColorTemp,
      //                                   fontWeight: FontWeight.w500,
      //                                 ),
      //                               ),
      //                               Expanded(
      //                                 child: RichText(
      //                                   text: TextSpan(
      //                                     children: [
      //                                       TextSpan(
      //                                         text:
      //                                         "Emergency Services: ",
      //                                         style: TextStyle(
      //                                           fontSize: 12.sp,
      //                                           color: AppColors
      //                                               .primaryColorTemp,
      //                                           fontWeight:
      //                                           FontWeight.w500,
      //                                         ),
      //                                       ),
      //                                       TextSpan(
      //                                         text:
      //                                         "In the event of a medical emergency, you can go to hospital emergency services, where you will be treated immediately for serious situations.\n",
      //                                         style: TextStyle(
      //                                           fontSize: 12.sp,
      //                                           color: AppColors
      //                                               .primaryColorTemp,
      //                                           fontWeight:
      //                                           FontWeight.w300,
      //                                         ),
      //                                       ),
      //                                     ],
      //                                   ),
      //                                 ),
      //                               ),
      //                             ],
      //                           ),
      //                           Row(
      //                             crossAxisAlignment:
      //                             CrossAxisAlignment.start,
      //                             children: [
      //                               Text(
      //                                 "• ",
      //                                 style: TextStyle(
      //                                   fontSize: 12.sp,
      //                                   color: AppColors
      //                                       .primaryColorTemp,
      //                                   fontWeight: FontWeight.w500,
      //                                 ),
      //                               ),
      //                               Expanded(
      //                                 child: RichText(
      //                                   text: TextSpan(
      //                                     children: [
      //                                       TextSpan(
      //                                         text:
      //                                         "Private clinics: ",
      //                                         style: TextStyle(
      //                                           fontSize: 12.sp,
      //                                           color: AppColors
      //                                               .primaryColorTemp,
      //                                           fontWeight:
      //                                           FontWeight.w500,
      //                                         ),
      //                                       ),
      //                                       TextSpan(
      //                                         text:
      //                                         "private clinics in Quebec offer paid medical services with advantages such as faster access to care and more flexible schedules. They are often chosen for consultations without waiting times or for services not covered by the public system, such as health check-ups or specialized treatments.\n",
      //                                         style: TextStyle(
      //                                           fontSize: 12.sp,
      //                                           color: AppColors
      //                                               .primaryColorTemp,
      //                                           fontWeight:
      //                                           FontWeight.w300,
      //                                         ),
      //                                       ),
      //                                     ],
      //                                   ),
      //                                 ),
      //                               ),
      //                             ],
      //                           ),
      //                           Row(
      //                             crossAxisAlignment:
      //                             CrossAxisAlignment.start,
      //                             children: [
      //                               Text(
      //                                 "• ",
      //                                 style: TextStyle(
      //                                   fontSize: 12.sp,
      //                                   color: AppColors
      //                                       .primaryColorTemp,
      //                                   fontWeight: FontWeight.w500,
      //                                 ),
      //                               ),
      //                               Expanded(
      //                                 child: RichText(
      //                                   text: TextSpan(
      //                                     children: [
      //                                       TextSpan(
      //                                         text:
      //                                         "Public and university clinics:",
      //                                         style: TextStyle(
      //                                           fontSize: 12.sp,
      //                                           color: AppColors
      //                                               .primaryColorTemp,
      //                                           fontWeight:
      //                                           FontWeight.w500,
      //                                         ),
      //                                       ),
      //                                       TextSpan(
      //                                         text:
      //                                         "care accessible without an appointment: In every neighborhood of the province, you will find public clinics, including CLSCs (Local Community Service Centers), where you can obtain care without an appointment. In addition, several universities in Quebec, such as the University of Montreal, Sherbrooke and Laval University, have their own health clinics. These university clinics provide medical services to students, often through private insurance included in tuition. They are an excellent resource for students who need medical care while continuing their studies.\n",
      //                                         style: TextStyle(
      //                                           fontSize: 12.sp,
      //                                           color: AppColors
      //                                               .primaryColorTemp,
      //                                           fontWeight:
      //                                           FontWeight.w300,
      //                                         ),
      //                                       ),
      //                                     ],
      //                                   ),
      //                                 ),
      //                               ),
      //                             ],
      //                           ),
      //                         ],
      //                       )
      //                           : Text(
      //                         tileData.description,
      //                         style: TextStyle(
      //                           fontSize: 12.sp,
      //                           color: AppColors.primaryColorTemp,
      //                           fontWeight: FontWeight.w300,
      //                         ),
      //                       ),
      //                     ),
      //                   );
      //                 },
      //               ),
      //             ],
      //           ),
      //         ),
      //       ),
      //     ),
      //   ],
      // ),
    );
  }
}
