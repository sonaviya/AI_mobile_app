import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/health_and_social_service/views/social_service/widgets/legal_aid_screen.dart';
import 'package:ir_mobile_app/view/health_and_social_service/views/health_system/widget/health_overview_widget.dart';
import 'package:ir_mobile_app/view/quebec_information/views/legal_aspect/free_legal_aid/widgets/search_legal_aid_widget.dart';

import '../../../widget/discription_number_widget.dart';

class LegalAidWidget extends StatefulWidget {
  const LegalAidWidget({
    super.key,
  });

  @override
  State<LegalAidWidget> createState() => _LegalAidWidgetState();
}

class _LegalAidWidgetState extends State<LegalAidWidget> {
  bool showLegalAids = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.r),
          topRight: Radius.circular(16.r),
        ),
      ),
      child: Padding(
        padding:  EdgeInsets.all(16.w),
        child: Column(
          children: [
            16.hb,
            Expanded(
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        size: 20.r,
                      ),
                    ),
                  ),
                  8.hb,
                  CircleAvatar(
                    backgroundColor: AppColors.yellow.withOpacity(0.1),
                    radius: 50.r,
                    child: Image.asset(
                      Images.legalAidPng,
                      fit: BoxFit.cover,
                    ),
                  ),
                  8.hb,
                  Text(
                    'Legal Aid',
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryColorTemp,
                    ),
                  ),
                  16.hb,
                  Container(
                    padding: EdgeInsets.all(15.r),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      color: AppColors.healthResourcesTextBg,
                    ),
                    child: Text(
                      'Legal aid provides essential support for legal matters, whether immigration, employment law or family rights.',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.primaryColorTemp.withOpacity(0.6),
                      ),
                      textAlign: TextAlign.start,
                    ),
                  ),
                  24.hb,
                  HealthOverviewTile(
                    description: '',
                    title: 'Purpose',
                    child: Text(
                      'Provides legal advice and assistance to low-income or disadvantaged individuals.',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color:
                        AppColors.primaryColorTemp.withOpacity(0.8),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  12.hb,
                  HealthOverviewTile(
                    description: '',
                    title: 'Services Offered',
                    customChild: Column(
                      children: [
                        DiscriptionNumberWidget(
                          imagePath: Images.oneBg,
                          title: 'Immigration Assistance',
                          description:
                          "Helps navigate immigration procedures, clarify legal status, and resolve problems related to staying in Quebec.",
                        ),
                        12.hb,
                        DiscriptionNumberWidget(
                          imagePath: Images.twoBg,
                          title: 'Employment Rights',
                          description:
                          "Offers advice on employment law matters, including contracts, terminations, and disputes with employers.",
                        ),
                        12.hb,
                        DiscriptionNumberWidget(
                          imagePath: Images.threeBg,
                          title: 'Family Rights',
                          description:
                          "Provides legal information on divorce, child custody, alimony, and other family issues.",
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: AppFilledButton(
                    height: 50.sp,

                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(
                        builder: (context) {
                          return const LegalAidScreen();
                        },
                      ));
                    },
                    radius: 100.r,
                    textSize: 12.sp,
                    title: 'Find Free Legal Aid Services',
                  ),
                ),
                MediaQuery.of(context).padding.bottom.hb,
              ],
            ),
            // if (!showLegalAids)
            //   Column(
            //     children: [
            //       32.hb,
            //       const Divider(),
            //       16.hb,
            //       Padding(
            //         padding: EdgeInsets.symmetric(horizontal: 16.w),
            //         child: showLegalAids
            //             ? const SearchLegalAidWidget()
            //             : AppFilledButton(
            //                 onTap: () {
            //                   setState(() {
            //                     showLegalAids = !showLegalAids;
            //                   });
            //                 },
            //                 radius: 50.r,
            //                 textSize: 12.sp,
            //                 height: 50.sp,
            //                 title: 'Find Free Legal Aid Services',
            //               ),
            //       ),
            //       12.hb,
            //       MediaQuery.of(context).padding.bottom.hb,
            //     ],
            //   ),
          ],
        ),
      ),
    );
  }
}
