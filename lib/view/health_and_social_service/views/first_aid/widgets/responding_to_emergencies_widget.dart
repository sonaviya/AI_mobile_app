import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/health_and_social_service/views/health_system/widget/health_overview_widget.dart';
import '../../../../employement_and_diploma_recognition/saved/saved_screen.dart';

class RespondingToEmergencies extends StatefulWidget {
  const RespondingToEmergencies({
    super.key,
  });

  @override
  State<RespondingToEmergencies> createState() =>
      _RespondingToEmergenciesState();
}

class _RespondingToEmergenciesState extends State<RespondingToEmergencies>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String option = 'Safety First';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16.r),
            topRight: Radius.circular(16.r),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            children: [
              16.hb,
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
                backgroundColor: Colors.transparent,
                radius: 64.r,
                child: Image.asset(
                  Images.respondingToEmergenciesPng,
                  height: 80.r,
                  width: 80.r,
                ),
              ),
              8.hb,
              Text(
                'Responding To Emergencies',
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
                  'Following protocols ensures consistent and effective emergency care.',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.primaryColorTemp.withOpacity(0.6),
                  ),
                  textAlign: TextAlign.start,
                ),
              ),
              24.hb,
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
                    text: "Safety First",
                  ),
                  Tab(text: "Other Considerations"),
                ],
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 20.h),
                  child: TabBarView(
                      physics: const NeverScrollableScrollPhysics(),
                      controller: _tabController,
                      children: [
                        _safetyFirst(),
                        _otherConsiderations(),
                      ]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCard({
    required String title,
    required String description,
  }) {
    return Container(
      padding: EdgeInsets.all(8.r),
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.backGroundWhite,
        borderRadius: BorderRadius.circular(8.r),
        // border: Border.all(
        //   color: AppColors.primaryColorTemp.withOpacity(0.1),
        // ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryColorTemp,
            ),
          ),
          10.hb,
          Text(
            description,
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColors.primaryColorTemp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  Widget _safetyFirst() {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          children: [
            HealthOverviewTile(
              description: '',
              title: 'Safety First',
              customChild: Column(
                children: [
                  _buildCard(
                    title: 'Secure the Scene',
                    description:
                        "If the person doesn't wake up after 2-3 minutes, administer a second dose if available.",
                  ),
                  12.hb,
                  _buildCard(
                    title: 'Assess Consciousness',
                    description:
                        "Check if the person is conscious by talking or gently shaking them.",
                  ),
                  12.hb,
                  _buildCard(
                    title: 'Call for Help',
                    description: "Dial 911 or your local emergency number.",
                  ),
                  12.hb,
                  _buildCard(
                    title: 'Open the Airway',
                    description:
                        "Tilt the head back slightly to clear the airway.",
                  ),
                  12.hb,
                  _buildCard(
                    title: 'Breathing',
                    description: "Check if the person is breathing normally.",
                  ),
                  12.hb,
                  _buildCard(
                    title: 'Circulation',
                    description: "Check for a pulse.",
                  ),
                  12.hb,
                  _buildCard(
                    title: 'Problem Control',
                    description:
                        "Address any issues with the ABCs (Airway, Breathing, Circulation).",
                  ),
                  12.hb,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _otherConsiderations() {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          children: [
            HealthOverviewTile(
              description: '',
              title: 'Additonal Considerations',
              customChild: Column(
                children: [
                  _buildCard(
                    title: 'SAMPLE',
                    description:
                        "Use the SAMPLE mnemonic to gather more information (Signs, Allergies, Medications, Past Medical History, Last Meal, Events Preceding the Emergency).",
                  ),
                  12.hb,
                  _buildCard(
                    title: 'Technical Procedures',
                    description:
                        "Be prepared to perform procedures like naloxone administration, immobilization, oxygen therapy, or using an AED.",
                  ),
                  12.hb,
                  _buildCard(
                    title: 'Clinical Risk Assessment',
                    description:
                        "Continuously assess the person's condition for any changes.",
                  ),
                  12.hb,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
