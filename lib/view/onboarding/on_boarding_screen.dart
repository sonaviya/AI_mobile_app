import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/shared_preferences/preference_key.dart';
import 'package:ir_mobile_app/view/on_boarding/login_screen.dart';
import '../../component_library/lists/app_lists.dart';
import '../../component_library/strings/app_strings.dart';
import '../../shared_preferences/preference_manager.dart';
import '../dashboard/dashboard_screen.dart';
import 'on_boarding.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  OnboardingScreenState createState() => OnboardingScreenState();
}

class OnboardingScreenState extends State<OnboardingScreen> {
  getPrefData() async {
    var data = await PreferencesManager.getLoginData(PreferenceKey.loginModel);
    if (data != null) {
      Navigator.pushReplacementNamed(context, DashboardScreen.route);
      // Navigator.pushReplacement(context, MaterialPageRoute(
      //   builder: (context) {
      //     return const Availableactivityplacedetailscreen();
      //   },
      // ));
    } else {
      Navigator.pushReplacementNamed(context, LoginScreen.route);
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    // getPrefData();
    super.initState();
  }
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            // flex: 9,
            child: PageView.builder(
              controller: _pageController,
              itemCount: AppLists.onboardingPages.length,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                final page = AppLists.onboardingPages[index];
                return OnboardingPage(
                  image: page.image,
                  title: page.title,
                  description: page.description,
                );
              },
            ),
          ),
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  AppLists.onboardingPages.length,
                  (index) => buildIndicator(index),
                ),
              ),
              SizedBox(height: 10.h),
              ElevatedButton(
                onPressed: () async {
                  if (_currentPage == AppLists.onboardingPages.length - 1) {
                    await PreferencesManager.setBool(PreferenceKey.isFirstTime, true);
                    Navigator.pushReplacement(context, MaterialPageRoute(
                      builder: (context) {
                        return const LoginScreen();
                      },
                    ));
                  } else {
                    _pageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF001E75),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  padding: EdgeInsets.symmetric(
                      horizontal: 40.0.w, vertical: 12.0.h),
                ),
                child: Text(
                  _currentPage == AppLists.onboardingPages.length - 1
                      ? AppStrings.getStartedBtn
                      : AppStrings.nextBtn,
                  style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.w400),
                ),
              ),
              SizedBox(height: 16.h),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildIndicator(int index) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: EdgeInsets.symmetric(horizontal: 2.w),
      height: 10.0,
      width: _currentPage == index ? 30.w : 10.w,
      decoration: BoxDecoration(
        color: _currentPage == index
            ? const Color(0xFF090C22)
            : const Color(0xFF090C22).withOpacity(0.3),
        borderRadius: BorderRadius.circular(5.0),
      ),
    );
  }
}

