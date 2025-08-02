import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/lists/app_lists.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/custom_text_field/custom_text.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/image_components/image_display_widget.dart';
import 'package:ir_mobile_app/view/on_boarding/widgets/custom_button.dart';
import 'package:ir_mobile_app/view/support/contact_tipline.dart';
import 'package:ir_mobile_app/view/support/widgets/reach_out_assistant_item.dart';
import '../../component_library/custom_widgets/app_bar/app_bar_with_arrow_icon_new.dart';
import '../../component_library/utils/constants/constants.dart';

class SupportAndAdviceMainPage extends ConsumerStatefulWidget {
  static const String route = "SupportAndAdviceMainPage";

  const SupportAndAdviceMainPage({super.key});
  @override
  ConsumerState<SupportAndAdviceMainPage> createState() =>
      _SupportAndAdviceMainPageState();
}

class _SupportAndAdviceMainPageState
    extends ConsumerState<SupportAndAdviceMainPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Padding(
        padding: EdgeInsets.all(pageSidePadding),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Existing UI Components
                const AppBarWithArrowIconNew(
                  title: 'Support And Advice',
                ),
                Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: pageSidePadding * 2),
                  child: ImageDisplayWidget(
                      imagePath: Images.support_main_page_icon),
                ),
                CustomText(
                  title: "You’re Not Alone, We Are Here To Help You",
                  textColor: AppColors.textLightBlackColor1,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
                SizedBox(height: 20.sp),
                CustomButton(
                  isLoading: false,
                  height: 50.h,
                  onPressed: () {
                    Navigator.pushNamed(context, ContactTipLineScreen.route);

                  },
                  width: 160.sp,
                  borderRadiusValue: 100,
                  text: 'Contact Us',

                  backgroundColors: const Color(0xFF001E75),
                ),
                SizedBox(height: 10.sp),
                Container(
                  height: 170.sp,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: const Color(0xFFF7F7F7),
                    border: Border.all(
                      color: AppColors.black.withOpacity(0.03),
                    ),
                  ),
                  padding: EdgeInsets.all(10.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        title:
                            "Your workplace is being inspected for your protection",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        textColor: AppColors.textLightBlackColor,
                      ),
                      SizedBox(height: 10.sp),
                      Expanded(
                        child: CustomText(
                          title:
                              "Reporting abuse at work is an act of courage. We understand how difficult it can be, but we're here to support you every step of the way. Your anonymity will be respected, and your safety is our priority.",
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                          textColor: const Color(0xFF5F6368),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10.sp),
                // CustomExpandableTile(
                //   title: "Tipline Number",
                //   expandedColor: AppColors.textLightBlackColor1.withOpacity(0.1),
                //   collapsedColor: AppColors.textLightBlackColor1.withOpacity(0.1),
                //   addCustomChild: true,
                //   customChild: _buildCustomTileContent("1-866-602-9448"),
                // ),
                const HealthOverviewTile(
                  title: "Tipline Number", description: "1-866-602-9448",
                ),
                // CustomExpandableTile(
                //   title: "Time Availability",
                //   expandedColor: AppColors.textLightBlackColor1.withOpacity(0.1),
                //   collapsedColor: AppColors.textLightBlackColor1.withOpacity(0.1),
                //   addCustomChild: true,
                //   customChild: _buildCustomTileContent(
                //       ""),
                // ),
                SizedBox(height: 20.sp),
                const HealthOverviewTile(
                  title: "Time Availability", description: "6:30am to 8pm EST (You can also leave a message after hours and an agent will get back to you)",
                ),
                //  CustomExpandableTile(
                //   title: "Language Support",
                //   expandedColor: AppColors.textLightBlackColor1.withOpacity(0.1),
                //   collapsedColor: AppColors.textLightBlackColor1.withOpacity(0.1),
                //   addCustomChild: true,
                //   customChild: _buildCustomTileContent("200 Languages"),
                // ),
                SizedBox(height: 20.sp),
                const HealthOverviewTile(
                  title: "Language Support", description: "200 Languages",
                ),
                SizedBox(height: 20.sp),
                CustomText(
                  title: "When to reach out for assistance as a foreign worker",
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  textColor: AppColors.textLightBlackColor,
                ),
                SizedBox(height: 20.sp),
                // Use Column instead of ListView.builder
                Column(
                  children: AppLists.reachOutAssistantItems.map((item) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: ReachoutAssistantItem(
                        imagePath: item['imagePath']!,
                        title: item['title']!,
                        description: item['description']!,
                      ),
                    );
                  }).toList(),
                ),
                // SizedBox(
                //   height: 10.sp,
                // ),
                //
                // Row(
                //   crossAxisAlignment: CrossAxisAlignment.start,
                //   mainAxisAlignment: MainAxisAlignment.start,
                //   children: [
                //     CustomText(
                //       title: 'Advices',
                //       textColor: AppColors.textLightBlackColor,
                //       fontSize: 14.sp,
                //       fontWeight: FontWeight.w500,
                //     ),
                //   ],
                // ),
                // SizedBox(
                //   height: 10.sp,
                // ),
                // SizedBox(
                //   height: 150.sp,
                //   child: ListView.builder(
                //       itemCount: 5,
                //       shrinkWrap: true,
                //       scrollDirection: Axis.horizontal,
                //       itemBuilder: (context, index) {
                //         return Padding(
                //           padding: const EdgeInsets.all(8.0),
                //           child: Container(
                //             width: SizeConfig.screenWidth,
                //             padding: EdgeInsets.all(16),
                //             decoration: BoxDecoration(
                //               color: AppColors.black.withOpacity(0.03),
                //               borderRadius: BorderRadius.circular(16),
                //             ),
                //             child: Stack(
                //               children: [
                //                 Column(
                //                   crossAxisAlignment: CrossAxisAlignment.start,
                //                   children: [
                //                     Text(
                //                       'The keys to getting respect at work: tips and strategies',
                //                       style: TextStyle(
                //                         fontSize: 15,
                //                         fontWeight: FontWeight.w500,
                //                         color: AppColors.textLightBlackColor,
                //                       ),
                //                     ),
                //                     SizedBox(height: 8),
                //                     Text(
                //                       'Adopt an assertive attitude to establish your authority while remaining respectful.',
                //                       style: TextStyle(
                //                         fontSize: 12,
                //                         fontWeight: FontWeight.w400,
                //                         color:AppColors.textLightBlackColor,
                //                       ),
                //                     ),
                //                   ],
                //                 ),
                //                 Positioned(
                //                   bottom: 0,
                //                   right: 0,
                //                   child: Opacity(
                //                     opacity: 0.9,
                //                     child: Image.asset(
                //                       Images.advice_container_icon,
                //                       width: 80,
                //                       height: 80,
                //                     ),
                //                   ),
                //                 ),
                //               ],
                //             ),
                //           ),
                //         );
                //       }),
                // )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
class HealthOverviewTile extends StatefulWidget {
  const HealthOverviewTile({
    required this.description,
    required this.title,
    this.initiallyExpanded = false,
    this.titleBgColor,
    this.titleTextColor,
    this.child,
    this.customChild,
    super.key,
  });

  final String title;
  final String description;
  final bool initiallyExpanded;
  final Color? titleBgColor;
  final Color? titleTextColor;
  final Widget? child;
  final Widget? customChild;

  @override
  State<HealthOverviewTile> createState() => _HealthOverviewTileState();
}

class _HealthOverviewTileState extends State<HealthOverviewTile> {
  bool isExpanded = false;

  @override
  void initState() {
    super.initState();
    isExpanded = widget.initiallyExpanded;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ExpansionTile(
          minTileHeight: 55.h,
          trailing: CircleAvatar(

            backgroundColor: AppColors.white.withOpacity(0.1),
            radius: 15.r,
            child: Icon(
              isExpanded ? Icons.keyboard_arrow_down : Icons.keyboard_arrow_up,
              color: widget.titleTextColor ?? AppColors.white,
              size: 25.r,
            ),
          ),
          initiallyExpanded: widget.initiallyExpanded,
          tilePadding: EdgeInsets.symmetric(horizontal: 8.w),
          backgroundColor: widget.titleBgColor ?? AppColors.primaryColor,
          collapsedBackgroundColor:
          widget.titleBgColor ?? AppColors.primaryColor,
          collapsedShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100.r),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100.r),
          ),
          collapsedIconColor: widget.titleTextColor ?? AppColors.white,
          iconColor: widget.titleTextColor ?? AppColors.white,
          title: Padding(
            padding:  EdgeInsets.all(8.r),
            child: Text(
              widget.title,
              style: TextStyle(
                fontSize: 14.sp,
                color: widget.titleTextColor ?? AppColors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          onExpansionChanged: (value) {
            setState(() {
              isExpanded = value;
            });
          },
        ),
        if (isExpanded) 12.hb,
        if (isExpanded)
          widget.customChild ??
              Container(
                padding: EdgeInsets.all(8.r),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.backGroundFadedColor,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: widget.child ??
                    Text(
                      widget.description,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppColors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
              )
      ],
    );
  }
}