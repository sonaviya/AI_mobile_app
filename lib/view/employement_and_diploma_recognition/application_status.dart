import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/custom_text_field/custom_text.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/image_components/image_display_widget.dart';
import 'package:ir_mobile_app/component_library/utils/constants/size_config.dart';
import 'package:ir_mobile_app/view/dashboard/widgets/job_offer_card.dart';
import '../../component_library/utils/constants/constants.dart';


class ApplicationStatusScreen extends ConsumerStatefulWidget {
  static const String route = "ApplicationStatusScreen";

  const ApplicationStatusScreen({super.key});

  @override
  ConsumerState<ApplicationStatusScreen> createState() =>
      _ApplicationStatusScreenState();
}

class _ApplicationStatusScreenState
    extends ConsumerState<ApplicationStatusScreen> {
  int _selectedIndex = 0; // To track the selected tab
  final PageController _pageController = PageController();

  void _onJobStatusTap(int index) {
    setState(() {
      _selectedIndex = index;
    });
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Padding(
        padding: EdgeInsets.all(pageSidePadding),
        child: SafeArea(
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: ImageDisplayWidget(
                          imagePath: Images.arrowLeftWithContainer,
                          type: "PNG",
                          height: 30.sp,
                          width: 30.sp,
                        ),
                      ),
                      SizedBox(
                        width: SizeConfig.screenWidth! / 4,
                      ),
                      CustomText(
                        title: 'Application',
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                        textColor:
                            AppColors.textLightBlackColor1.withOpacity(0.8),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10.sp,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _jobStatusContainer(
                        iconPath: Images.application_icon,
                        jobNumber: '7 Jobs',
                        title: 'Application',
                        index: 0,
                      ),
                      _jobStatusContainer(
                        iconPath: Images.short_list_icon,
                        jobNumber: '7 Jobs',
                        title: 'Shortlist',
                        index: 1,
                      ),
                      _jobStatusContainer(
                        iconPath: Images.reject_icon,
                        jobNumber: '7 Jobs',
                        title: 'Rejected',
                        index: 2,
                      ),
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: pageSidePadding),
                    child: CustomText(
                      title: 'My Application',
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      textColor:
                          AppColors.textLightBlackColor1.withOpacity(0.8),
                    ),
                  ),
                  Expanded(
                    child: PageView(
                      controller: _pageController,
                      onPageChanged: (index) {
                        setState(() {
                          _selectedIndex = index;
                        });
                      },
                      children: [
                        _buildJobList('Application Jobs', _selectedIndex),
                        _buildJobList('Shortlisted Jobs', _selectedIndex),
                        _buildJobList('Rejected Jobs', _selectedIndex),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _jobStatusContainer({
    String? iconPath,
    String? jobNumber,
    String? title,
    required int index,
  }) {
    bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => _onJobStatusTap(index),
      child: Container(
        height: 100.sp,
        width: 100.sp,
        decoration: BoxDecoration(
          color:
              isSelected ? AppColors.black.withOpacity(0.1) : AppColors.white,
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(5.0),
              child: ImageDisplayWidget(
                imagePath: iconPath ?? Images.appLogoNew,
                height: 20.sp,
                width: 20.sp,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(5.0),
              child: CustomText(
                title: jobNumber,
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                textColor: AppColors.textLightBlackColor1.withOpacity(0.8),
              ),
            ),
            CustomText(
              title: title,
              fontSize: 12.sp,
              fontWeight: FontWeight.normal,
              textColor: AppColors.textLightBlackColor1.withOpacity(0.8),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildJobList(String jobCategory, int index) {
    bool isTotalApplication = index == 0;
    bool isShortlistApplication = index == 1;
    bool isRejectedApplication = index == 2;
    return ListView.builder(
      itemCount: 5,
      itemBuilder: (context, index) {
        return Padding(
          padding:
              EdgeInsets.only(top: pageSidePadding, bottom: pageSidePadding),
          child: JobOfferCard(
            fromApplicationStatsScreen: true,
            totalApplication: isTotalApplication,
            shortlistApplication: isShortlistApplication,
            rejectApplication: isRejectedApplication,
            application: true,
          ),
        );
      },
    );
  }
}
