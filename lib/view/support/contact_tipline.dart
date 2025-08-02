import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_bar/app_bar_with_arrow_icon_new.dart';
import 'package:ir_mobile_app/component_library/utils/constants/size_config.dart';
import 'package:ir_mobile_app/view/support/widgets/custom_bottom_sheet_container.dart';
import 'package:ir_mobile_app/view/support/widgets/stay_anonymous_tab.dart';
import 'package:ir_mobile_app/view/support/widgets/with_my_name_tab.dart';
import '../../component_library/custom_widgets/round_under_line_tab_indicator.dart';
import '../../component_library/utils/constants/constants.dart';

class ContactTipLineScreen extends ConsumerStatefulWidget {
  static const String route = "ContactTipLineScreen";

  const ContactTipLineScreen({super.key});
  @override
  ConsumerState<ContactTipLineScreen> createState() =>
      _ContactTipLineScreenState();
}

class _ContactTipLineScreenState
    extends ConsumerState<ContactTipLineScreen>  with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose(); // Dispose controller to prevent memory leaks
    super.dispose();
  }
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
                AppBarWithArrowIconNew(
                  title: 'Contact TipLine',
                  onBackButtonPressed: () {
                    Navigator.pop(context);
                  },
                ),
                SizedBox(height: 10.sp,),
                Container(
                  height: SizeConfig.screenHeight,
                  color: AppColors.white,
                  child: DefaultTabController(
                    length: 2,
                    child: Container(
                      color: AppColors.white,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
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
                                text: 'Stay Anonymous',
                              ),
                              Tab(text: 'With My Name',),
                            ],
                          ),
                          Expanded(
                            child: TabBarView(
                              controller: _tabController,
                              children: [
                                const StayAnonymousTab(),
                                WithMyNameTab(),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomSheet: CustomBottomSheet(
        height: 70.h,
        buttonText: "Submit",
        onPressed: () {},
        backgroundColor: Colors.white,
        borderColor: AppColors.backGroundDarkWhite,
        buttonBackgroundColor: AppColors.primaryColor,
        borderRadius: 30.r,
      ),

    );
  }

}
