import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/school/widget/build_school_header.dart';
import 'package:ir_mobile_app/view/employement_and_diploma_recognition/school/widget/university_detail_screen.dart';
import '../../../component_library/assets_names/images_names.dart';
import '../../../component_library/colors/app_colors.dart';
import '../../../component_library/custom_widgets/custom_expansion_tile/custom_expansion_tile.dart';
import '../../../component_library/custom_widgets/custom_text_field/custom_text.dart';
import '../../../component_library/custom_widgets/image_components/image_display_widget.dart';
import '../../../providers/cities_provider/cities_provider.dart';
import '../../city_guide/views/points_of_service/widget/build_point_of_service_cities.dart';
import '../../on_boarding/widgets/custom_button.dart';
import 'widget/build_funds_card.dart';

// Riverpod provider for managing selected index
final selectedIndexProvider = StateProvider<int>((ref) => 0);

class SchoolView extends ConsumerStatefulWidget {
  static const String route = "SchoolView";

  const SchoolView({super.key});

  @override
  ConsumerState<SchoolView> createState() => _SchoolViewState();
}

class _SchoolViewState extends ConsumerState<SchoolView> {
  late final PageController pageController;

  @override
  void initState() {
    super.initState();
    final selectedIndex = ref.read(selectedIndexProvider);
    pageController = PageController(initialPage: selectedIndex);
  }

  @override
  Widget build(BuildContext context) {
    final selectedCity = ref.watch(selectSchoolCity);
    final selectedIndex = ref.watch(selectedIndexProvider);

    return Scaffold(
      body: SafeArea(
          child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            const BuildSchoolHeader(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  height: 20.h,
                  width: 20.h,
                ),
                BuildPointOfServiceCities(
                    isActivitiesEvents: false,
                    isActivitiesDashboard: false,
                  isStatistics: false,
                    isTrending: false,
                    isSchool: true,
                    selectedCity: selectedCity ?? 'Select city'),
                SizedBox(
                  height: 20.h,
                  width: 20.h,
                )
              ],
            ),
            GridView.count(
              crossAxisCount: ScreenUtil().screenWidth < 600 ? 3 : 4,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: ScreenUtil().setWidth(0.9),
              mainAxisSpacing: ScreenUtil().setHeight(8.4),
              crossAxisSpacing: ScreenUtil().setWidth(7),
              children: [
                _buildGridItem(ref,
                    title: 'Schools',
                    imagePath: Images.school,
                    color: const Color(0xFF407BFF),
                    index: 0),
                _buildGridItem(ref,
                    title: 'Funds',
                    imagePath: Images.aids,
                    color: const Color(0xFF407BFF),
                    index: 1),
                _buildGridItem(ref,
                    title: 'Advancement',
                    imagePath: Images.education1,
                    color: const Color(0xFF407BFF),
                    index: 2),
              ],
            ),
            Expanded(
              child: PageView(
                physics: const NeverScrollableScrollPhysics(),
                controller: pageController,
                onPageChanged: (index) =>
                    ref.read(selectedIndexProvider.notifier).state = index,
                children: [
                  _buildEducationalInstitutionsPage(),
                  buildFinancialAidPage(),
                  _buildAdvancementEducationPage(),
                ],
              ),
            ),
          ],
        ),
      )),
    );
  }

  Widget buildFinancialAidPage() {
    final List<Map<String, dynamic>> financialAidOptions = [
      {"title": "Undergraduate level", "availableFunds": 3},
      {"title": "Master's level", "availableFunds": 3},
      {"title": "Doctoral level", "availableFunds": 3},
      {"title": "Post-Doctoral and research", "availableFunds": 3},
    ];

    return Scaffold(
      backgroundColor: AppColors.lightWhite,
      body: ListView.builder(
        padding: EdgeInsets.all(5.w),
        itemCount: financialAidOptions.length,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              _showBottomSheet(context, financialAidOptions[index]["title"]);
            },
            child: BuildFundsCard(
              title: financialAidOptions[index]["title"],
              availableFunds: financialAidOptions[index]["availableFunds"],
            ),
          );
        },
      ),
    );
  }

  void _showBottomSheet(BuildContext context, String title) {
    List fundList = [
      "Kin Canada",
      "Mackenzie king",
    ];
    showModalBottomSheet(
      context: context,
      scrollControlDisabledMaxHeightRatio: 0.9,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(
                    Icons.arrow_back_ios_new_rounded,
                    size: 24.w,
                  ),
                  Center(
                    child: Text(
                      "3 Available Funds",
                      style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textLightBlackColor),
                    ),
                  ),
                  SizedBox(
                    height: 24.h,
                    width: 24.w,
                  )
                ],
              ),
              16.hb,
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: fundList.length,
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      _fundTile(fundList[index]),
                      14.hb,
                    ],
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _fundTile(String title) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(12.r)),
          boxShadow: [
            BoxShadow(
                blurRadius: 1,
                color: Colors.grey.withOpacity(0.3),
                offset: const Offset(
                  0,
                  2,
                ))
          ]),
      height: 80.h,
      child: Center(
        child: Card(
          elevation: 0,
          color: Colors.transparent,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
          child: ListTile(
            leading: Image.asset(
              Images.schoolIcon,
              height: 32.h,
              width: 32.w,
            ),
            title: Text(title,
                style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textLightBlackColor)),
            trailing: Icon(Icons.arrow_forward_ios, size: 16.w),
          ),
        ),
      ),
    );
  }

  final List<Map<String, String>> educationLevelList = [
    {
      'title': 'Elementary',
      'imagePath': Images.education_level,
    },
    {
      'title': 'Secondary',
      'imagePath': Images.education_level,
    },
    {
      'title': 'Colleges',
      'imagePath': Images.education_level,
    },
    {
      'title': 'Univeristy',
      'imagePath': Images.education_level,
    },
  ];
  final List<Map<String, String>> advancementList = [
    {
      'title': 'Platform',
      'imagePath': Images.education_level,
    },
    {
      'title': 'University',
      'imagePath': Images.education_level,
    },
    {
      'title': 'Community',
      'imagePath': Images.education_level,
    },
  ];
  final List<Map<String, dynamic>> universityList = [
    {
      'name': 'Université Laval',
      'type': 'Public University',
      'language': 'French Language',
      'location': 'Quebec City, Quebec',
      'imagePath': Images.imagePath,
      'founded': '1663',
      'detail':
          'Université Laval boasts a beautiful campus with modern facilities, green spaces, and a vibrant student life.',
      'worldRanking': '439',
      'engineeringPrograms': [
        'Civil Engineering',
        'Electrical Engineering',
        'Mechanical Engineering',
        'Chemical Engineering',
        'Computer Engineering',
        'Software Engineering'
      ],
    },
    {
      'name': 'Université du Québec en Outaouais (UQO)',
      'type': 'Private University',
      'language': 'French Language',
      'location': 'Gatineau, Quebec',
      'imagePath': Images.imagePath,
      'founded': '1971',
      'detail':
          'Université Laval boasts a beautiful campus with modern facilities, green spaces, and a vibrant student life.',
      'worldRanking': 'N/A',
      'engineeringPrograms': [
        'Electrical Engineering',
        'Mechanical Engineering'
      ],
    },
    {
      'name': 'Université du Québec à',
      'type': 'Private University',
      'language': 'French Language',
      'location': 'Quebec City, Quebec',
      'imagePath': Images.imagePath,
      'founded': '1968',
      'detail':
          'Université Laval boasts a beautiful campus with modern facilities, green spaces, and a vibrant student life.',
      'worldRanking': 'N/A',
      'engineeringPrograms': [
        'Computer Science',
        'Software Engineering',
      ],
    },
  ];
  final List<Map<String, dynamic>> platformList = [
    {
      'name': 'Coursera',
      'website': "https://www.coursera.org/",
      'detail':
          'Coursera offers a wide range of online courses in various fields, from information technology to health, and business. The courses are often designed by renowned universities and institutions.',
      'type': 'Public University',
      'language': 'French Language',
      'location': 'Quebec City, Quebec',
      'imagePath': Images.coursera,
      'founded': '1663',
      'worldRanking': '439',
      'engineeringPrograms': [
        'Civil Engineering',
        'Electrical Engineering',
        'Mechanical Engineering',
        'Chemical Engineering',
        'Computer Engineering',
        'Software Engineering'
      ],
    },
    {
      'name': 'Coursera',
      'website': "https://www.coursera.org/",
      'detail':
          'Coursera offers a wide range of online courses in various fields, from information technology to health, and business. The courses are often designed by renowned universities and institutions.',
      'type': 'Public University',
      'language': 'French Language',
      'location': 'Quebec City, Quebec',
      'imagePath': Images.coursera,
      'founded': '1663',
      'worldRanking': '439',
      'engineeringPrograms': [
        'Civil Engineering',
        'Electrical Engineering',
        'Mechanical Engineering',
        'Chemical Engineering',
        'Computer Engineering',
        'Software Engineering'
      ],
    },
    {
      'name': 'Coursera',
      'website': "https://www.coursera.org/",
      'detail':
          'Coursera offers a wide range of online courses in various fields, from information technology to health, and business. The courses are often designed by renowned universities and institutions.',
      'type': 'Public University',
      'language': 'French Language',
      'location': 'Quebec City, Quebec',
      'imagePath': Images.coursera,
      'founded': '1663',
      'worldRanking': '439',
      'engineeringPrograms': [
        'Civil Engineering',
        'Electrical Engineering',
        'Mechanical Engineering',
        'Chemical Engineering',
        'Computer Engineering',
        'Software Engineering'
      ],
    },
  ];

  Widget _buildEducationalInstitutionsPage() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            title: "Education Level",
            fontWeight: FontWeight.w600,
            textColor: AppColors.textLightBlackColor,
            fontSize: 18.sp,
          ),

          SizedBox(
            height: 100.sp,
            child: Center(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: educationLevelList.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (BuildContext context, int index) {
                  final item = educationLevelList[index];
                  return InkWell(
                    onTap: () {},
                    child: _buildGridItem1(
                      title: item['title']!,
                      imagePath: item['imagePath']!,
                      index: index,
                    ),
                  );
                },
              ),
            ),
          ),
          SizedBox(height: 10.sp),
          CustomText(
            title: "Universities in Quebec City",
            textColor: AppColors.textLightBlackColor.withOpacity(0.8),
            fontWeight: FontWeight.w600,
            fontSize: 14.sp,
          ),
          SizedBox(height: 10.sp),
          // Use ListView.builder to display university cards
          ListView.builder(
            itemCount: universityList.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (BuildContext context, int index) {
              final university = universityList[index];
              return universityCard(
                context,
                university['name']!,
                university['type']!,
                university['language']!,
                university['location']!,
                university['imagePath']!,
                university['founded']!,
                university['detail']!,
                university['worldRanking']!,
                university['engineeringPrograms'],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAdvancementEducationPage() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            title: "Continuing Education Platform",
            fontWeight: FontWeight.w600,
            textColor: AppColors.textLightBlackColor,
            fontSize: 18.sp,
          ),

          SizedBox(
            height: 100.sp,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: advancementList.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (BuildContext context, int index) {
                final item = advancementList[index];
                return InkWell(
                  onTap: () {},
                  child: _buildGridItem2(
                    title: item['title']!,
                    imagePath: item['imagePath']!,
                    index: index,
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 10.sp),
          CustomText(
            title: "5 Platforms Found",
            textColor: AppColors.textLightBlackColor.withOpacity(0.8),
            fontWeight: FontWeight.w600,
            fontSize: 14.sp,
          ),
          SizedBox(height: 10.sp),
          // Use ListView.builder to display university cards
          ListView.builder(
            itemCount: platformList.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (BuildContext context, int index) {
              final platform = platformList[index];
              return platformCard(
                context,
                platform['name']!,
                platform['type']!,
                platform['language']!,
                platform['location']!,
                platform['imagePath']!,
                platform['founded']!,
                platform['detail']!,
                platform['worldRanking']!,
                platform['engineeringPrograms'],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget universityCard(
      BuildContext context,
      String name,
      String type,
      String language,
      String location,
      String imagePath,
      String founded,
      String detail,
      String worldRanking,
      List<String> engineeringPrograms) {
    return Padding(
      padding: EdgeInsets.only(bottom: 15.h, top: 15.h),
      child: InkWell(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(
            builder: (context) {
              return UniversityDetailScreen(
                imagePath: imagePath,
                name: name,
                type: type,
                location: location,
                foundedYear: founded,
                detail: detail,
                ranking: worldRanking,
                engineeringPrograms: engineeringPrograms,
              );
            },
          ));
          // Show the bottom sheet with details of the university
          // showUniversityDetails(
          //   context,
          //   imagePath: imagePath,
          //   name: name,
          //   type: type,
          //   location: location,
          //   foundedYear: founded,
          //   detail: detail,
          //   ranking: worldRanking,
          //   engineeringPrograms: engineeringPrograms,
          // );
        },
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Image with rounded borders
            ClipRRect(
              borderRadius:
                  BorderRadius.circular(12.0), // Rounded borders for the image
              child: Image.network(
                imagePath, // The path of the image to display
                height: 120.sp, // Size similar to what you mentioned
                width: 120.sp,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: 12.sp),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16.sp,
                        color: AppColors.textLightBlackColor),
                  ),
                  SizedBox(height: 8.sp),
                  Text(
                    language,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF5F6368),
                      fontSize: 14.sp,
                    ),
                  ),
                  SizedBox(height: 8.sp),
                  Row(
                    children: [
                      Image.asset(
                        Images.liveLocationCircleIcon,
                        height: 28.h,
                        width: 28.w,
                      ),
                      5.wb,
                      Text(
                        'Montréal, QC',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: const Color(0xFF0265CB),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  // SizedBox(
                  //   width: 100.sp,
                  //   height: 40.sp,
                  //   child: CustomButton(
                  //     isLoading: false,
                  //     backgroundColors: AppColors.textLightBlackColor1,
                  //     text: 'View details',
                  //     textColor: AppColors.white,
                  //     borderColor: AppColors.textLightBlackColor1,
                  //     borderRadiusValue: 30,
                  //     onPressed: () {
                  //       // Show the bottom sheet with details of the university
                  //       showUniversityDetails(
                  //         context,
                  //         imagePath: imagePath,
                  //         name: name,
                  //         type: type,
                  //         location: location,
                  //         foundedYear: founded,
                  //         detail: detail,
                  //         ranking: worldRanking,
                  //         engineeringPrograms: engineeringPrograms,
                  //       );
                  //     },
                  //   ),
                  // ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget platformCard(
      BuildContext context,
      String name,
      String type,
      String language,
      String location,
      String imagePath,
      String founded,
      String detail,
      String worldRanking,
      List<String> engineeringPrograms) {
    return Padding(
      padding: EdgeInsets.only(bottom: 15.h, top: 15.h),
      child: InkWell(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(
            builder: (context) {
              return UniversityDetailScreen(
                imagePath: imagePath,
                name: name,
                type: type,
                location: location,
                foundedYear: founded,
                detail: detail,
                ranking: worldRanking,
                engineeringPrograms: engineeringPrograms,
              );
            },
          ));
          // Show the bottom sheet with details of the university
          // showUniversityDetails(
          //   context,
          //   imagePath: imagePath,
          //   name: name,
          //   type: type,
          //   location: location,
          //   foundedYear: founded,
          //   detail: detail,
          //   ranking: worldRanking,
          //   engineeringPrograms: engineeringPrograms,
          // );
        },
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image with rounded borders
            ClipRRect(
              borderRadius:
                  BorderRadius.circular(100.r), // Rounded borders for the image
              child: Image.asset(
                imagePath, // The path of the image to display
                height: 60.sp, // Size similar to what you mentioned
                width: 60.sp,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: 12.sp),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16.sp,
                        color: AppColors.textLightBlackColor),
                  ),
                  SizedBox(height: 8.sp),
                  Text(
                    detail,
                    textAlign: TextAlign.justify,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 3,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF5F6368),
                      fontSize: 14.sp,
                    ),
                  ),
                  SizedBox(height: 8.sp),
                  Row(
                    children: [
                      Image.asset(
                        Images.linkImg,
                        height: 28.h,
                        width: 28.w,
                      ),
                      5.wb,
                      Text(
                        'Website',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: const Color(0xFF0265CB),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  // SizedBox(
                  //   width: 100.sp,
                  //   height: 40.sp,
                  //   child: CustomButton(
                  //     isLoading: false,
                  //     backgroundColors: AppColors.textLightBlackColor1,
                  //     text: 'View details',
                  //     textColor: AppColors.white,
                  //     borderColor: AppColors.textLightBlackColor1,
                  //     borderRadiusValue: 30,
                  //     onPressed: () {
                  //       // Show the bottom sheet with details of the university
                  //       showUniversityDetails(
                  //         context,
                  //         imagePath: imagePath,
                  //         name: name,
                  //         type: type,
                  //         location: location,
                  //         foundedYear: founded,
                  //         detail: detail,
                  //         ranking: worldRanking,
                  //         engineeringPrograms: engineeringPrograms,
                  //       );
                  //     },
                  //   ),
                  // ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGridItem(WidgetRef ref,
      {required String title,
      required String imagePath,
      required Color color,
      required int index}) {
    final selectedIndex = ref.watch(selectedIndexProvider);
    return InkWell(
      onTap: () {
        ref.read(selectedIndexProvider.notifier).state = index;
        pageController.animateToPage(
          index,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      },
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 42.sp,
                width: 42.sp,
                decoration: BoxDecoration(
                  color: selectedIndex == index ? color : Colors.transparent,
                  shape: BoxShape.circle,
                ),
                child: Padding(
                  padding: EdgeInsets.all(7.0.w),
                  child: ImageDisplayWidget(
                    imagePath: imagePath,
                    type: "PNG",
                    height: 28.sp,
                    width: 28.sp,
                    color: selectedIndex == index
                        ? Colors.white
                        : const Color(0xFF5F6368),
                  ),
                ),
              ),
              8.hb,
              Flexible(
                child: CustomText(
                  title: title,
                  fontSize: 16.sp,
                  maxLines: 2,
                  fontWeight: selectedIndex == index
                      ? FontWeight.w500
                      : FontWeight.w400,
                  textAlign: TextAlign.center,
                  textColor: selectedIndex == index
                      ? const Color(0xFF407BFF)
                      : const Color(0xFF5F6368),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGridItem1(
      {String? title, String? imagePath, Color? color, int? index}) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              height: 50.sp,
              decoration: BoxDecoration(
                color: index == 3
                    ? AppColors.textLightBlackColor1
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Center(
                  child: CustomText(
                    title: title,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    textAlign: TextAlign.center,
                    textColor: index == 3
                        ? AppColors.white
                        : AppColors.textLightBlackColor.withOpacity(0.8),
                  ),
                ),
              ),
            ),
            index == 3
                ? SizedBox(
                    height: 24.h,
                    width: 50.w,
                  )
                : Positioned(
                    top: -12,
                    right: 0,
                    left: 0,
                    // bottom: 0,
                    child: Center(
                      child: Container(
                        height: 24.h,
                        width: 50.w,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFBD59),
                          borderRadius: BorderRadius.circular(30.r),
                          border: Border.all(
                              color: AppColors.extraLightFadedTextColor
                                  .withOpacity(0.1)),
                        ),
                        child: Center(
                          child: CustomText(
                            title: "Soon",
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            textAlign: TextAlign.center,
                            textColor: AppColors.black.withOpacity(0.8),
                          ),
                        ),
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }

  Widget _buildGridItem2(
      {String? title, String? imagePath, Color? color, int? index}) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              height: 50.sp,
              width: 110.w,
              decoration: BoxDecoration(
                color: index == 0
                    ? AppColors.textLightBlackColor1
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Center(
                  child: CustomText(
                    title: title,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    textAlign: TextAlign.center,
                    textColor: index == 0
                        ? AppColors.white
                        : AppColors.textLightBlackColor.withOpacity(0.8),
                  ),
                ),
              ),
            ),
            index == 0
                ? SizedBox(
                    height: 24.h,
                    width: 50.w,
                  )
                : Positioned(
                    top: -12,
                    right: 0,
                    left: 0,
                    // bottom: 0,
                    child: Center(
                      child: Container(
                        height: 24.h,
                        width: 50.w,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFBD59),
                          borderRadius: BorderRadius.circular(30.r),
                          border: Border.all(
                              color: AppColors.extraLightFadedTextColor
                                  .withOpacity(0.1)),
                        ),
                        child: Center(
                          child: CustomText(
                            title: "Soon",
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            textAlign: TextAlign.center,
                            textColor: AppColors.black.withOpacity(0.8),
                          ),
                        ),
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
