import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import '../../../component_library/assets_names/images_names.dart';
import '../../../models/learning_french/chapter_model.dart';
import '../../../models/learning_french/lesson_model.dart';
import '../../../models/learning_french/level_model.dart';
import '../widget/new_back_button_widget.dart';
import 'chapter_1_screen.dart';

final selectedTileProvider = StateProvider<String>((ref) => "Beginner A1");

class LearnFrenchLanguageScreen extends ConsumerStatefulWidget {
  const LearnFrenchLanguageScreen({super.key});

  static String route = "LearnFrenchLanguageScreen";

  @override
  ConsumerState<LearnFrenchLanguageScreen> createState() =>
      _LearnFrenchLanguageScreenState();
}

// Sample data
final levels = [
  Level(
    title: "Beginner A1",
    chapters: [
      Chapter(
        title: "Chapter 1",
        lessons: [
          Lesson(title: "Bonjour!", completed: true),
          Lesson(title: "Salut!"),
          Lesson(title: "Comment ça va?"),
          Lesson(title: "Au revoir!"),
          Lesson(title: "Merci!"),
        ],
      ),
      Chapter(
        title: "Chapter 2",
        lessons: [
          Lesson(title: "Je m'appelle"),
          Lesson(title: "Enchanté"),
          Lesson(title: "Où habites-tu?"),
          Lesson(title: "Quel âge as-tu?"),
          Lesson(title: "À bientôt!"),
        ],
      ),
    ],
  ),
  Level(
    title: "Elementary A2",
    chapters: [
      Chapter(
        title: "Intermediate 1",
        lessons: [
          Lesson(title: "Les nombres"),
          Lesson(title: "Les jours de la semaine"),
          Lesson(title: "Les mois de l'année"),
          Lesson(title: "L'heure"),
          Lesson(title: "Les saisons"),
        ],
      ),
    ],
  ),
  Level(
    title: "Intermediate B1",
    chapters: [
      Chapter(
        title: "Chapter 1",
        lessons: [
          Lesson(title: "Les nombres"),
          Lesson(title: "Les jours de la semaine"),
          Lesson(title: "Les mois de l'année"),
          Lesson(title: "L'heure"),
          Lesson(title: "Les saisons"),
        ],
      ),
    ],
  ),
  Level(
    title: "Upper Intermediate B2",
    chapters: [
      Chapter(
        title: "Chapter 1",
        lessons: [
          Lesson(title: "Les nombres"),
          Lesson(title: "Les jours de la semaine"),
          Lesson(title: "Les mois de l'année"),
          Lesson(title: "L'heure"),
          Lesson(title: "Les saisons"),
        ],
      ),
    ],
  ),
];

class _LearnFrenchLanguageScreenState
    extends ConsumerState<LearnFrenchLanguageScreen> {
  @override
  Widget build(BuildContext context) {
    final selectedTile = ref.watch(selectedTileProvider);

    final currentLevel = levels.firstWhere(
      (level) => level.title == selectedTile,
      orElse: () => levels.first,
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // App Bar
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              color: const Color(0xFF132866),
              height: 60.h,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const NewBackButtonWidget(),
                  Row(
                    children: [
                      Icon(
                        Icons.star_rounded,
                        size: 24.w,
                        color: const Color(0xFFFFC107),
                      ),
                      Text(
                        "40",
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    height: 30.h,
                    width: 30.w,

                  )

                ],
              ),
            ),
            InkWell(
              onTap: () => showBottomSheet(context),
              child: Container(
                color: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.w),
                child: Row(
                  children: [
                    Image.asset(
                      Images.tower,
                      height: 16.h,
                      width: 16.w,
                    ),6.wb,
                    Text(
                      "Learning Level: ",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        color: AppColors.jobNavTextColor,
                        fontSize: 14.sp,
                      ),
                    ),
                    Text(
                       selectedTile,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                    Icon(
                      Icons.arrow_drop_down,
                      size: 30.w,
                      color: const Color(0xFF5F6368),
                    ),
                  ],
                ),
              ),
            ),
            8.hb,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: const CustomSlider(percentage: 10),
            ),
            SizedBox(height: 16.h),
            Container(
                margin: EdgeInsets.symmetric(horizontal: 15.w),
                height: 100.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFF132866),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Stack(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 16.w, vertical: 20.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Section 1",
                            style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.lightBlackColor1),
                          ),
                          18.hb,
                          Text(
                            "Say Hello",
                            style: TextStyle(
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.white),
                          )
                        ],
                      ),
                    ),
                    Positioned(
                        bottom: 0,
                        right: 0,
                        child: Image.asset(
                          Images.bgGirlImg,
                          height: 100.h,
                          width: 150.w,
                          fit: BoxFit.fill,
                        ))
                  ],
                )),
            10.hb,
            // Chapters and Lessons
            Expanded(
              child: ListView.builder(
                itemCount: currentLevel.chapters.length,
                itemBuilder: (context, chapterIndex) {
                  final chapter = currentLevel.chapters[chapterIndex];
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              chapter.title,
                              style: TextStyle(
                                fontSize: 24.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.primaryColorTemp.withOpacity(0.8),
                              ),
                            ),
                            Text(
                              "${chapter.lessons.length}/8 ",
                              style: TextStyle(
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.black,
                              ),
                            ),

                          ],
                        ),
                        2.hb,

                        SizedBox(height: 10.h),
                        // Lessons List
                        ListView.builder(
                          itemCount: chapter.lessons.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, lessonIndex) {
                            final lesson = chapter.lessons[lessonIndex];
                            return LessonItem(
                              image: Images.sampleImg,
                              title: lesson.title,
                              completed: lesson.completed,
                              lastIndex:
                                  chapter.lessons.length - 1 == lessonIndex,
                            );
                          },
                        ),
                        SizedBox(height: 20.h),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showBottomSheet(BuildContext context) {
    showModalBottomSheet(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
        ),
      ),
      context: context,
      builder: (context) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20.r),
              topRight: Radius.circular(20.r),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              // mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Image.asset(Images.franceImg,
                            height: 35.h, width: 35.w),
                        16.wb,
                        Text("Complete French",
                            style: TextStyle(
                                color: AppColors.primaryColorTemp,
                                fontWeight: FontWeight.w700,
                                fontSize: 16.sp)),
                      ],
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: CircleAvatar(
                        radius: 12.r,
                        backgroundColor: AppColors.blue.withOpacity(0.05),
                        child: Icon(
                          Icons.close,
                          color: Colors.black,
                          size: 16.w,
                        ),
                      ),
                    )
                  ],
                ),
                25.hb,
                Expanded(
                    child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: levels.length,
                  itemBuilder: (context, index) {
                    final level = levels[index];
                    return InkWell(
                      onTap: () {
                        ref.read(selectedTileProvider.notifier).state =
                            level.title;
                        Navigator.pop(context);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color:
                              ref.read(selectedTileProvider.notifier).state ==
                                      level.title
                                  ? AppColors.blue.withOpacity(0.05)
                                  : Colors.white,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        height: 80.h,
                        child: Center(
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            child: Row(
                              children: [
                                Container(
                                  height: 50.h,
                                  width: 50.w,
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                          color: Colors.grey, width: 3)),
                                  child: Center(
                                    child: Padding(
                                      padding: EdgeInsets.all(8.0.w),
                                      child: Image.asset(
                                        Images.french1Img,
                                        height: 40.h,
                                        width: 40.w,
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                  ),
                                ),
                                15.wb,
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(level.title,
                                        style: TextStyle(
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.primaryColorTemp)),
                                    Text("20 chapters",
                                        style: TextStyle(
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                            color: AppColors.primaryColorTemp
                                                .withOpacity(0.6))),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                )),
              ],
            ),
          ),
        );
      },
    );
  }
}

class LessonItem extends StatelessWidget {
  final String image;
  final String title;
  final bool completed;
  final bool lastIndex;

  const LessonItem(
      {super.key,
      required this.image,
      required this.title,
      this.completed = false,
      required this.lastIndex});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: InkWell(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(
              builder: (context) {
                return const Chapter1Screen();
              },
            ));
          },
          child: Column(
            children: [
              Row(
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                          height: 50.h,
                          width: 50.w,
                          decoration: BoxDecoration(
                              color: completed
                                  ? AppColors.green
                                  : AppColors.darkGrey,
                              shape: BoxShape.circle),
                          child: Padding(
                            padding: EdgeInsets.all(2.w),
                            child: Container(
                              decoration: BoxDecoration(
                                  color: AppColors.white,
                                  shape: BoxShape.circle),
                              child: Padding(
                                padding: EdgeInsets.all(2.w),
                                child: CircleAvatar(
                                  backgroundColor: Colors.transparent,
                                  backgroundImage: AssetImage(image),
                                ),
                              ),
                            ),
                          )),
                      completed
                          ? Positioned(
                              bottom: -5,
                              right: 0,
                              left: 0,
                              child: Center(
                                child: Container(
                                  height: 15.h,
                                  width: 15.w,
                                  decoration: BoxDecoration(
                                      color: AppColors.green,
                                      shape: BoxShape.circle),
                                  child: Icon(
                                    Icons.check,
                                    size: 10.w,
                                    color: Colors.white,
                                  ),
                                ),
                              ))
                          : const SizedBox()
                    ],
                  ),
                  const SizedBox(width: 16),
                  Text(
                    title,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const Spacer(),
                  /*completed
                      ? const Icon(Icons.check_circle, color: Colors.green)
                      : */
                  Image.asset(
                    Images.downloadIconImg,
                    height: 32.h,
                    width: 32.w,
                  ),
                ],
              ),
              8.hb,
              !lastIndex
                  ? Container(
                      margin: EdgeInsets.only(left: 23.w),
                      alignment: Alignment.centerLeft,
                      child: Image.asset(
                        Images.lineImg,
                        height: 45.h,
                        color: completed ? AppColors.green : AppColors.darkGrey,
                      ),
                    )
                  : const SizedBox()
            ],
          ),
        ));
  }
}

class CustomSlider extends StatelessWidget {
  final double percentage;

  const CustomSlider({super.key, required this.percentage});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.centerLeft,
      children: [
        Container(
          height: 10.h,
          decoration: BoxDecoration(
            color: const Color(0xFFEFF0F6),
            borderRadius: BorderRadius.circular(10.r),
          ),
        ),
        FractionallySizedBox(
          widthFactor: percentage / 100,
          child: Container(
            height: 34.h,
            width: 34.w,
            decoration: BoxDecoration(
              color: AppColors.jobHoursText,
              borderRadius: BorderRadius.circular(100.r),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 5.0.w),
          child: Text(
            "${percentage.toInt()}%",
            style: TextStyle(
              color: Colors.white,
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
