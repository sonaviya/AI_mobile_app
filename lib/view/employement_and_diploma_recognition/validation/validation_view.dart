import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/validation/widget/build_validation_header.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/validation/widget/diploma_guide_detail_screen.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/validation/widget/usefull_resources_bottom_sheet.dart';

import '../../../component_library/assets_names/images_names.dart';
import '../../../component_library/colors/app_colors.dart';
import '../../../component_library/custom_widgets/custom_text_field/custom_text.dart';
import '../../../component_library/custom_widgets/image_components/image_display_widget.dart';
import '../saved/saved_screen.dart';
import '../saved/widget/build_saved_header.dart';

class ValidationView extends StatefulWidget {
  static const String route = "ValidationView";
  const ValidationView({super.key});

  @override
  State<ValidationView> createState() => _ValidationViewState();
}

class _ValidationViewState extends State<ValidationView>
    with SingleTickerProviderStateMixin {
  TabController? _tabController;
  final List<Map<String, String>> diplomaField = [
    {
      'title': 'Engineering',
      'imagePath': Images.engineerImg,
    },
    {
      'title': 'Medicine',
      'imagePath': Images.medicine,
    },
    {
      'title': 'Teaching',
      'imagePath': Images.teaching,
    },
    {
      'title': 'Law',
      'imagePath': Images.law,
    },
    {
      'title': 'Pharmacy',
      'imagePath': Images.pharmacy,
    },
    {
      'title': 'Dentistry',
      'imagePath': Images.dental,
    },
    {
      'title': 'Psychology',
      'imagePath': Images.physcology,
    },
    {
      'title': 'Veterinary Medicine',
      'imagePath': Images.veterny_medicine,
    },
    {
      'title': 'Accounting',
      'imagePath': Images.accounting,
    },
    {
      'title': 'Architecture',
      'imagePath': Images.architecture,
    },
    {
      'title': 'Business Administration',
      'imagePath': Images.buisness_administration,
    },
    {
      'title': 'Occupational Therapy',
      'imagePath': Images.occupational_teraphy,
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFEFFFF),
      body: SafeArea(
          child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            const BuildValidationHeader(),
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
                  text: "Diploma’s Guide",
                ),
                Tab(text: "Useful Resources"),
              ],
            ),
            10.hb,
            Expanded(
              child: TabBarView(
                physics: const NeverScrollableScrollPhysics(),
                controller: _tabController,
                children: [
                  _buildDiplomaGuide(),
                   UsefulResourcesScreen(),
                ],
              ),
            ),
          ],
        ),
      )),
    );
  }

  Widget _buildDiplomaGuide() {
    return Consumer(
      builder: (context, ref, child) {
        return Container(
          color: const Color(0xFFFEFFFF),
          child: Column(
            children: [
              Expanded(
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: ScreenUtil().screenWidth < 600 ? 3 : 4,
                    childAspectRatio: ScreenUtil().setWidth(0.8),
                    mainAxisSpacing: ScreenUtil().setHeight(8.4),
                    crossAxisSpacing: ScreenUtil().setWidth(7),
                  ),
                  shrinkWrap: true,
                  itemCount: diplomaField.length,
                  itemBuilder: (BuildContext context, int index) {
                    final item = diplomaField[index];

                    return InkWell(
                      onTap: () {
                        ref.read(selectedDiplomaProvider.notifier).state = index;
                        Navigator.pushNamed(context, DiplomaGuideDetailScreen.route);
                      },
                      child: _buildGridItemField(
                        index: index,
                        title: item['title']!,
                        imagePath: item['imagePath']!,
                        ref: ref,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildGridItemField(
      {String? title, String? imagePath, int? index, WidgetRef? ref}) {
    final selectedDiploma = ref!.watch(selectedDiplomaProvider);
    return Container(
      decoration: BoxDecoration(
        color: selectedDiploma == index
            ? AppColors.primaryColorTemp
            : AppColors.white,
        boxShadow: const [
          BoxShadow(
            blurRadius: 6,
            color: Color(0xFFecebeb),
          ),
        ],
        border: Border.all(
          color: AppColors.black.withOpacity(0.1),
        ),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Container(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(4.0),
              child: ImageDisplayWidget(
                imagePath: imagePath ?? "",
                type: "PNG",
                height: 56.h,
                width: 56.w,
                color: selectedDiploma == index
                    ? AppColors.white
                    : AppColors.textLightBlackColor1,
              ),
            ),
            8.hb,
            Center(
              child: CustomText(
                textAlign: TextAlign.center,
                title: title,
                fontSize: 12.sp,
                maxLines: 2,
                textColor: selectedDiploma == index
                    ? AppColors.white
                    : AppColors.textLightBlackColor1,
                fontWeight: FontWeight.w400, // Center the text
              ),
            ),
          ],
        ),
      ),
    );
  }
}

final selectedDiplomaProvider = StateProvider<int?>((ref) => 0);
