import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import '../../../../employement_and_diploma_recognition/saved/saved_screen.dart';

class SafetyGuide extends StatefulWidget {
  const SafetyGuide({
    super.key,
  });

  @override
  State<SafetyGuide> createState() => _SafetyGuideState();
}

class _SafetyGuideState extends State<SafetyGuide>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  String option = 'Warning Symbols';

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
                  onTap: Get.back,
                  child: Icon(
                    Icons.arrow_back_ios_new_rounded,
                    size: 20.r,
                  ),
                ),
              ),
              8.hb,
              CircleAvatar(
                radius: 64.r,
                backgroundColor: Colors.transparent,
                // Removes default background color
                child: ClipOval(
                  child: Image.asset(
                    Images.whmisOrangeBgPng,
                    height: 80.r,
                    width: 80.r,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              8.hb,
              Text(
                'WHMIS: A Safety Guide',
                style: TextStyle(
                  fontSize: 14.sp,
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
                  'WHMIS provides essential information about hazardous materials to protect workers. This helps prevent accidents and injuries.',
                  style: TextStyle(
                    fontSize: 12.sp,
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
                    text: "Warning Symbols",
                  ),
                  Tab(text: "Hazardous Materials"),
                ],
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 20.h),
                  child: TabBarView(
                      physics: const NeverScrollableScrollPhysics(),
                      controller: _tabController,
                      children: [
                        warningSymbol(),
                        hazardousMaterials(),
                      ]),
                ),
              ),
              20.hb,
            ],
          ),
        ),
      ),
    );
  }

  Widget warningSymbol() {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buidCard(
            title: 'Flame',
            description:
                'Indicates a flammable material that can easily catch fire.',
            image: Images.flamePng,
          ),
          _buidCard(
            title: 'Flame Over Circle',
            description: 'Indicate a flammable material.',
            image: Images.flameOverCirclePng,
          ),
          _buidCard(
            title: 'Gas Cylinder',
            description: 'Warn of the presence of compressed gases.',
            image: Images.gasCylinderPng,
          ),
          _buidCard(
            title: 'Corrosion',
            description: 'Warn of materials that can cause corrosion.',
            image: Images.corrosionPng,
          ),
          _buidCard(
            title: 'Exploding Bomb',
            description: 'Warn of explosive materials.',
            image: Images.explodingBombPng,
          ),
          _buidCard(
            title: 'Skull and crossbones',
            description: 'Warn of highly toxic materials.',
            image: Images.skullsAndCrossbonesPng,
          ),
          _buidCard(
            title: 'Health Hazards',
            description:
                'Warn of materials that can cause harm to human health.',
            image: Images.healthHazardPng,
          ),
          _buidCard(
            title: 'Exclamation Mark',
            description: 'Warn of potential irritants or mild health hazards.',
            image: Images.exclamationMarkPng,
          ),
          _buidCard(
            title: 'Biohazardous infectious materials',
            description:
                'Warn of materials that are contaminated with infectious microorganisms.',
            image: Images.infectiousMaterialsPng,
          ),
        ],
      ),
    );
  }

  Widget hazardousMaterials() {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buidCard(
            title: 'Gasoline',
            description:
                'A highly flammable liquid that can ignite easily and cause fires or explosions.',
            image: Images.gasolinePng,
          ),
          _buidCard(
            title: 'Gasoline',
            description:
                'A corrosive substance that can cause skin burns and damage to materials.',
            image: Images.gasolineBluePng,
          ),
          _buidCard(
            title: 'Paint Thinners',
            description:
                'Flammable liquids that can release harmful fumes when inhaled.',
            image: Images.paintThinnersPng,
          ),
          _buidCard(
            title: 'Insecticide',
            description:
                'Toxic substances used to control pests, which can be harmful if ingested or inhaled.',
            image: Images.insecticidePng,
          ),
          _buidCard(
            title: 'Acids and Bases',
            description:
                'Corrosive substances that can cause severe burns and damage to materials.',
            image: Images.acidPng,
          ),
        ],
      ),
    );
  }

  Widget _buidCard({
    required String image,
    required String title,
    required String description,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Container(
        padding: EdgeInsets.all(8.r),
        // decoration: BoxDecoration(
        //   border: Border.all(
        //     color: AppColors.black.withOpacity(0.1),
        //   ),
        //   borderRadius: BorderRadius.circular(12.r),
        // ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              image,
              height: 50.r,
              width: 50.r,
            ),
            16.wb,
            Column(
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
                8.hb,
                SizedBox(
                  width: 260.w,
                  child: Text(
                    description,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: AppColors.primaryColorTemp.withOpacity(0.6),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
