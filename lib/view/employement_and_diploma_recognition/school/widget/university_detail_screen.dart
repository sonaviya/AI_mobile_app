import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/custom_text_field/custom_text.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../../component_library/assets_names/images_names.dart';
import '../../../../component_library/colors/app_colors.dart';
import '../../../../component_library/custom_widgets/custom_expansion_tile/custom_expansion_tile.dart';

class UniversityDetailScreen extends ConsumerStatefulWidget {
  const UniversityDetailScreen(
      {super.key,
      this.name,
      this.location,
      this.type,
      this.foundedYear,
      this.detail,
      this.ranking,
      this.imagePath,
      this.engineeringPrograms});

  final String? imagePath;
  final String? name;
  final String? type;
  final String? location;
  final String? foundedYear;
  final String? detail;
  final String? ranking;
  final List<String>? engineeringPrograms;

  @override
  ConsumerState<UniversityDetailScreen> createState() =>
      _UniversityDetailScreenState();
}

class _UniversityDetailScreenState
    extends ConsumerState<UniversityDetailScreen> {
  final PageController _pageController = PageController();

  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    // final quebecInfoOption = ref.watch(quebecInfoOptionProvider);
    List imageList = [
      widget.imagePath!,
      widget.imagePath!,
      widget.imagePath!,
      widget.imagePath!,
      widget.imagePath!,
    ];
    return Scaffold(
      backgroundColor: AppColors.white,
      body: CustomScrollView(
          // physics: const NeverScrollableScrollPhysics(),
          slivers: [
            SliverAppBar(
              backgroundColor: AppColors.textLightBlackColor1,
              automaticallyImplyLeading: false,
              expandedHeight: 175.w,
              floating: false,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    Stack(
                      children: [
                        SizedBox(
                          height: 250.w,
                          child: PageView.builder(
                            controller: _pageController,
                            itemCount: imageList.length, // List of image URLs
                            onPageChanged: (index) {
                              setState(() {
                                currentPage = index;
                              });
                            },
                            itemBuilder: (context, index) {
                              return Container(
                                decoration: BoxDecoration(
                                  color: AppColors.primaryColor,
                                  image: DecorationImage(
                                    image: NetworkImage(imageList[index]),
                                    fit: BoxFit.fill,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        // Page Indicator
                        Positioned(
                          bottom: 30.h,
                          right: 0,
                          left: 0,
                          child: Center(
                            child: SmoothPageIndicator(
                              controller: _pageController,
                              count: imageList.length,
                              effect: WormEffect(
                                dotHeight: 8.h,
                                dotWidth: 8.w,
                                activeDotColor: const Color(0xFF0265CB),
                                dotColor: Colors.white54,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        50.hb,
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              InkWell(
                                onTap: () {
                                  Navigator.pop(context);
                                },
                                child: Image.asset(Images.blurBackImg,
                                    height: 42.h, width: 42.w),
                              ),
                              Row(
                                children: [
                                  Image.asset(Images.saveAddImg,
                                      height: 24.h, width: 24.w),
                                  20.wb,
                                  Icon(
                                    Icons.share,
                                    size: 24.w,
                                  ),
                                ],
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        height: 20.h,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(25.r),
                            topRight: Radius.circular(25.r),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Content Section
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 8.w),
              sliver: SliverList(
                  delegate: SliverChildListDelegate([
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        title: widget.name,
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w600,
                        textColor: AppColors.textLightBlackColor,
                      ),
                      16.hb,
                      _buildLocationRow(),
                      20.hb,
                      ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: 0,
                          maxHeight: MediaQuery.of(context).size.height * 1.50,
                        ),
                        child: DefaultTabController(
                          length: 3,
                          child: Column(
                            children: [
                              _buildTabBar(),
                              10.hb,
                              Expanded(
                                child: TabBarView(
                                  physics: const NeverScrollableScrollPhysics(),
                                  children: [
                                    _buildAbout(),
                                    _buildProgram(),
                                    _buildLoan(),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ])),
            )
          ]),
    );
  }

  Widget _buildLocationRow() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                title: 'Location',
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                textColor: AppColors.textLightBlackColor,
              ),
              6.hb,
              CustomText(
                title:
                    '2900 Bd Édouard-Montpetit, Montréal, QC H3T 1J4, Canada',
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                textColor: const Color(0xFF0095FF),
              ),
            ],
          ),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(12.r),
          child: Image.asset(
            Images.guideMapImg,
            height: 65.h,
            width: 100.w,
            fit: BoxFit.cover,
          ),
        ),
      ],
    );
  }

  Widget _buildTabBar() {
    return TabBar(
      labelColor: Colors.white,
      unselectedLabelColor: Colors.black,
      indicatorSize: TabBarIndicatorSize.tab,
      indicator: BoxDecoration(
        color: const Color(0xFF001E75),
        borderRadius: BorderRadius.circular(10),
      ),
      tabs: const [
        Tab(text: 'About'),
        Tab(text: 'Program'),
        Tab(text: 'Loans'),
      ],
    );
  }

  Widget _buildAbout() {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          20.hb,
          CustomText(
            title: 'About',
            fontWeight: FontWeight.w600,
            fontSize: 16.sp,
            textColor: AppColors.textLightBlackColor,
          ),
          CustomText(
            title:
                'The Université de Montréal was founded with the goal of offering higher education. Over the course of more than 135 years, it has become an institution serving society as a whole. Read on for a few milestones in our history.',
            fontWeight: FontWeight.w400,
            fontSize: 14.sp,
            textAlign: TextAlign.justify,
            textColor: AppColors.textLightBlackColor,
          ),
          20.hb,
          Row(
            children: [
              Image.asset(Images.timeCircleImg, height: 40.h, width: 40.w),
              8.wb,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    title: 'Founded',
                    fontWeight: FontWeight.w400,
                    fontSize: 14.sp,
                    textColor: const Color(0xFF8A8A8A),
                  ),
                  10.hb,
                  CustomText(
                    title: '1878',
                    fontWeight: FontWeight.w600,
                    fontSize: 14.sp,
                    textColor: AppColors.textLightBlackColor,
                  ),
                ],
              )
            ],
          ),
          20.hb,
          Row(
            children: [
              Image.asset(Images.linkCircleImg, height: 40.h, width: 40.w),
              8.wb,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    title: 'University Website',
                    fontWeight: FontWeight.w400,
                    fontSize: 14.sp,
                    textColor: const Color(0xFF8A8A8A),
                  ),
                  10.hb,
                  CustomText(
                    title: 'https://www.umontreal.ca/',
                    fontWeight: FontWeight.w600,
                    fontSize: 14.sp,
                    textColor: const Color(0xFF0095FF),
                  ),
                ],
              )
            ],
          ),
          20.hb,
          Row(
            children: [
              Image.asset(Images.rankingCircleImg, height: 40.h, width: 40.w),
              8.wb,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    title: 'QS World University Rankings 2025',
                    fontWeight: FontWeight.w400,
                    fontSize: 14.sp,
                    textColor: const Color(0xFF8A8A8A),
                  ),
                  10.hb,
                  CustomText(
                    title: '159',
                    fontWeight: FontWeight.w600,
                    fontSize: 14.sp,
                    textColor: AppColors.textLightBlackColor,
                  ),
                ],
              )
            ],
          ),
          20.hb,
          Row(
            children: [
              Image.asset(Images.canadaRankingImg, height: 40.h, width: 40.w),
              8.wb,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    title: 'Canada Ranking 2025',
                    fontWeight: FontWeight.w400,
                    fontSize: 14.sp,
                    textColor: const Color(0xFF8A8A8A),
                  ),
                  10.hb,
                  CustomText(
                    title: '4',
                    fontWeight: FontWeight.w600,
                    fontSize: 14.sp,
                    textColor: AppColors.textLightBlackColor,
                  ),
                ],
              )
            ],
          ),
          20.hb,
          Row(
            children: [
              Image.asset(Images.languageCircleImg, height: 40.h, width: 40.w),
              8.wb,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    title: 'Languages',
                    fontWeight: FontWeight.w400,
                    fontSize: 14.sp,
                    textColor: const Color(0xFF8A8A8A),
                  ),
                  10.hb,
                  Row(
                    children: [
                      Image.asset(Images.frenchSquareImg,
                          height: 20.h, width: 20.w),
                      6.wb,
                      CustomText(
                        title: 'French (Primarily)',
                        fontWeight: FontWeight.w600,
                        fontSize: 14.sp,
                        textColor: AppColors.textLightBlackColor,
                      ),
                      6.wb,
                      Image.asset(Images.frenchSquareImg,
                          height: 20.h, width: 20.w),
                      6.wb,
                      CustomText(
                        title: 'English',
                        fontWeight: FontWeight.w600,
                        fontSize: 14.sp,
                        textColor: AppColors.textLightBlackColor,
                      ),
                    ],
                  ),
                ],
              )
            ],
          ),
          20.hb,
          Row(
            children: [
              Image.asset(Images.enrollmentCircleImg,
                  height: 40.h, width: 40.w),
              8.wb,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    title: 'Enrollment',
                    fontWeight: FontWeight.w400,
                    fontSize: 14.sp,
                    textColor: const Color(0xFF8A8A8A),
                  ),
                  10.hb,
                  CustomText(
                    title: 'Over 67,000 Students',
                    fontWeight: FontWeight.w600,
                    fontSize: 14.sp,
                    textColor: AppColors.textLightBlackColor,
                  ),
                ],
              )
            ],
          ),
          14.hb,
          CustomText(
            title: 'Student life',
            fontWeight: FontWeight.w600,
            fontSize: 16.sp,
            textColor: const Color(0xFF000000),
          ),
          8.hb,
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: CustomText(
              title:
                  """Campus life: The university offers a vibrant campus life with numerous clubs, societies, and sports teams.

Housing: Université Laval provides on-campus housing options for students.

Student services: The university offers a wide range of student services, including academic support, career counseling, and health services.""",
              fontWeight: FontWeight.w400,
              fontSize: 14.sp,
              textColor: const Color(0xFF000000),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgram() {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          20.hb,
          CustomText(
            title: 'Program Study Available',
            fontWeight: FontWeight.w600,
            fontSize: 16.sp,
            textColor: AppColors.textLightBlackColor,
          ),
          12.hb,
          CustomExpandableTile(
            collapsedColor: const Color(0xFFF7F7F7),
            expandedColor: AppColors.textLightBlackColor1.withOpacity(0.1),
            title: "Arts and Humanities",
            programs: const [
              "Not Available Now",
            ],
          ),
          CustomExpandableTile(
            collapsedColor: const Color(0xFFF7F7F7),
            expandedColor: AppColors.textLightBlackColor1.withOpacity(0.1),
            title: "Sciences",
            programs: const [
              "Not Available Now",
            ],
          ),
          CustomExpandableTile(
            collapsedColor: const Color(0xFFF7F7F7),
            expandedColor: AppColors.textLightBlackColor1.withOpacity(0.1),
            title: "Engineering",
            programs: const [
              "1.Civil Engineering",
              "2.Electrical Engineering",
              "3.Mechanical Engineering",
              "4.Chemical Engineering",
              "5.Computer Engineering",
              "6.Software Engineering",
            ],
          ),
          CustomExpandableTile(
            collapsedColor: const Color(0xFFF7F7F7),
            expandedColor: AppColors.textLightBlackColor1.withOpacity(0.1),
            title: "Business",
            programs: const [
              "Not Available Now",
            ],
          ),
          CustomExpandableTile(
            collapsedColor: const Color(0xFFF7F7F7),
            expandedColor: AppColors.textLightBlackColor1.withOpacity(0.1),
            title: "Law",
            programs: const [
              "Not Available Now",
            ],
          ),
          CustomExpandableTile(
            collapsedColor: const Color(0xFFF7F7F7),
            expandedColor: AppColors.textLightBlackColor1.withOpacity(0.1),
            title: "Medicine",
            programs: const [
              "Not Available Now",
            ],
          ),
          CustomExpandableTile(
            collapsedColor: const Color(0xFFF7F7F7),
            expandedColor: AppColors.textLightBlackColor1.withOpacity(0.1),
            title: "Education",
            programs: const [
              "Not Available Now",
            ],
          ),
          CustomExpandableTile(
            collapsedColor: const Color(0xFFF7F7F7),
            expandedColor: AppColors.textLightBlackColor1.withOpacity(0.1),
            title: "Social Sciences",
            programs: const [
              "Not Available Now",
            ],
          ),
          CustomExpandableTile(
            collapsedColor: const Color(0xFFF7F7F7),
            expandedColor: AppColors.textLightBlackColor1.withOpacity(0.1),
            title: "Health Sciences",
            programs: const [
              "Not Available Now",
            ],
          ),
          20.hb,
          CustomText(
            title: 'Program Study Available',
            fontWeight: FontWeight.w600,
            fontSize: 16.sp,
            textColor: AppColors.textLightBlackColor,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              12.hb,
              CustomText(
                title: 'International exchange:',
                fontWeight: FontWeight.w600,
                fontSize: 14.sp,
                textColor: AppColors.textLightBlackColor,
              ),
              12.hb,
              CustomText(
                title:
                    'Université de Montréal has partnerships with over 500 universities worldwide, allowing students to study abroad.',
                fontWeight: FontWeight.w400,
                fontSize: 14.sp,
                textColor: AppColors.textLightBlackColor,
              ),
            ],
          ),
          20.hb,
          const Divider(
            color: Color(0xFFD9D9D9),
          ),
          20.hb,
          CustomText(
            title: 'Research',
            fontWeight: FontWeight.w600,
            fontSize: 16.sp,
            textColor: AppColors.textLightBlackColor,
          ),
          12.hb,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                title: '•  Research centers:',
                fontWeight: FontWeight.w600,
                fontSize: 14.sp,
                textColor: AppColors.textLightBlackColor,
              ),
              10.hb,
              CustomText(
                title:
                    'The university boasts numerous research centers and institutes, focusing on a variety of fields.',
                fontWeight: FontWeight.w400,
                fontSize: 14.sp,
                textColor: AppColors.textLightBlackColor,
              ),
              10.hb,
              CustomText(
                title: '•  Research excellence:',
                fontWeight: FontWeight.w600,
                fontSize: 14.sp,
                textColor: AppColors.textLightBlackColor,
              ),
              10.hb,
              CustomText(
                title:
                    'Université de Montréal recognized for its research excellence, particularly in areas such as medicine, engineering, and social sciences.',
                fontWeight: FontWeight.w400,
                fontSize: 14.sp,
                textColor: AppColors.textLightBlackColor,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLoan() {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          20.hb,
          CustomText(
            title: 'Student Financial Help Available',
            fontWeight: FontWeight.w600,
            fontSize: 16.sp,
            textColor: AppColors.textLightBlackColor,
          ),
          12.hb,
          CustomText(
            title: '• Scholarship',
            fontWeight: FontWeight.w400,
            fontSize: 14.sp,
            textColor: AppColors.textLightBlackColor,
          ),
          12.hb,
          CustomText(
            title: '• Government Loans',
            fontWeight: FontWeight.w400,
            fontSize: 14.sp,
            textColor: AppColors.textLightBlackColor,
          ),
        ],
      ),
    );
  }
}
