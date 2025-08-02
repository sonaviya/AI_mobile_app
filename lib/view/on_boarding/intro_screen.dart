import 'package:flutter/material.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/custom_text_field/custom_text.dart';
import 'package:ir_mobile_app/component_library/utils/constants/size_config.dart';
import 'package:ir_mobile_app/view/on_boarding/login_screen.dart';
import '../../component_library/assets_names/images_names.dart';

class IntroScreen extends StatefulWidget {
  @override
  _IntroScreenState createState() => _IntroScreenState();
  static String route = "IntroScreen";
}

class _IntroScreenState extends State<IntroScreen> {
  PageController _pageController = PageController();
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Scaffold(
      body: Column(
        children: <Widget>[
          Flexible(
            child: PageView(
              controller: _pageController,
              onPageChanged: (int page) {
                setState(() {
                  currentPage = page;
                });
              },
              children: <Widget>[
                buildPage(
                  title: "Welcome to your new adventure in Quebec!",
                  description:
                      "Everything you need to get started is right here.",
                  imagePath: Images.introImageOnePNG,
                ),
                buildPage(
                  title: "Your personal guide to successful integration",
                  description: "Access key resources for a smooth transition.",
                  imagePath: Images.introImageTwoPNG,
                ),
                buildPage(
                  title: "Join the community",
                  description:
                      "Connect with other newcomers and local residents.",
                  imagePath: Images.introImageThreePNG,
                ),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(3, (index) => buildDot(index, context)),
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 30.sp),
            child: InkWell(
              onTap: () {
                Navigator.pushReplacementNamed(context, LoginScreen.route);
              },
              child: Container(
                width: 100.w,
                padding: EdgeInsets.symmetric(
                  horizontal: 8.w,
                  vertical: 4.h,
                ),
                decoration: BoxDecoration(
                    color: AppColors.themeColor,
                    borderRadius: BorderRadius.circular(30)),
                child: Center(
                  child: Text(
                    "Get Started",
                    style: TextStyle(color: AppColors.white),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget buildPage(
      {required String title,
      required String description,
      required String imagePath}) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Image.asset(imagePath),
          SizedBox(height: 20),
          CustomText(
            title: title,
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
            textColor: AppColors.introTextColor,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 16.sp),
          CustomText(
            title: title,
            fontSize: 13.sp,
            fontWeight: FontWeight.normal,
            textColor: AppColors.lightFadedTextColor,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget buildDot(int index, BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4.0),
      height: 8,
      width: currentPage == index ? 24 : 8,
      decoration: BoxDecoration(
        color: currentPage == index ? AppColors.themeColor : Colors.grey,
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}
