import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import '../../../../component_library/custom_widgets/app_filled_button.dart';
import '../../../../component_library/custom_widgets/app_outlined_button.dart';

class BuildJobFilterWidget extends StatefulWidget {
  const BuildJobFilterWidget({super.key});

  @override
  BuildJobFilterWidgetState createState() => BuildJobFilterWidgetState();
}

class BuildJobFilterWidgetState extends State<BuildJobFilterWidget> {
  // Map to store selected index for each filter section
  Map<String, int> selectedIndices = {
    "Remote": 2,
    "Date posted": 1,
    "Languages": 0,
    "Pay": 5,
    "Job type": 1,
  };
  bool isRelevanceSelected = true;

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.9,
      maxChildSize: 0.9,
      minChildSize: 0.6,
      builder: (_, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(16.r),
            ),
          ),
          child: ListView(
            controller: scrollController,
            children: [
              // Header
              Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const BackButtonWidget(),
                        Text(
                          "Filters",
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primaryColorTemp.withOpacity(0.8),
                          ),
                        ),
                        48.wb,
                      ],
                    ),
                    20.hb,

                    // Filter sections
                    buildFilterSection(
                        "Remote", ["All jobs", "Hybrid work", "Full remote"]),
                    buildFilterSection("Date posted", [
                      "All jobs",
                      "Last 24 hours",
                      "Last 3 days",
                      "Last 7 days",
                      "Last 14 days",
                      "Spectacle"
                    ]),
                    buildFilterSection(
                        "Languages", ["All languages", "English", "French"]),
                    buildFilterSection("Pay", [
                      "All salaries",
                      "\$20.00+/hour",
                      "\$30.00+/hour",
                      "\$40.00+/hour",
                      "\$50.00+/hour",
                      "\$60.00+/hour"
                    ]),
                    buildFilterSection("Job type", [
                      "All jobs",
                      "Full time",
                      "Temporary",
                      "Permanent",
                      "Fixed term contract"
                    ]),

                    // Section: Sort By
                    Text(
                      "Sort By",
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryColorTemp.withOpacity(0.8),
                      ),
                    ),
                    8.hb,
                    Container(
                      height: 40.h,
                      padding: EdgeInsets.all(4.w),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF2F2F2),
                        borderRadius: BorderRadius.circular(30.r),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Relevance Button
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  isRelevanceSelected = true;
                                });
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: isRelevanceSelected
                                      ? Colors.white
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(30.r),
                                ),
                                child: Center(
                                  child: Text(
                                    "Relevance",
                                    style: TextStyle(
                                        color: AppColors.primaryColorTemp,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 12.sp),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          // Date Button
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  isRelevanceSelected = false;
                                });
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                    color: !isRelevanceSelected
                                        ? Colors.white
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(30.r)),
                                child: Center(
                                  child: Text(
                                    "Date",
                                    style: TextStyle(
                                        color: AppColors.primaryColorTemp,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 12.sp),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              12.hb,
              const Divider(
                thickness: 1,
              ),
              16.hb,
              // Apply and Clear Buttons
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                        child: AppOutlinedButton(
                            height: 45.sp,
                            color: AppColors.primaryColor,
                            radius:100.r,
                            onTap: () {
                              Navigator.pop(context);
                            },
                            title: "Clear filters", textSize: 14.sp,
                        ),
                    ), 8.wb,
                    Expanded(
                      child: AppFilledButton(
                          height: 50.sp,
                          radius: 100.r,
                          onTap: () {
                            Navigator.pop(context);
                          },
                          title: "Apply filters",textSize: 14.sp,),
                    ),

                  ],
                ),
              ),
              16.hb,
            ],
          ),
        );
      },
    );
  }

  Widget buildFilterSection(String title, List<String> options) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.primaryColorTemp.withOpacity(0.8),
          ),
        ),
        8.hb,
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: List.generate(options.length, (index) {
            final isSelected = selectedIndices[title] == index;
            return ChoiceChip(
              label: Text(
                options[index],
              ),
              selected: isSelected,
              onSelected: (selected) {
                if (selected) {
                  setState(() {
                    selectedIndices[title] = index;
                  });
                }
              },
              selectedColor: const Color(0xFF0D1F51),
              backgroundColor: Colors.grey.shade200,
              labelStyle: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w400,
                color: isSelected
                    ? AppColors.white
                    : AppColors.primaryColorTemp.withOpacity(0.6),
              ),
            );
          }),
        ),
        16.hb,
      ],
    );
  }

  Widget buildToggleButton(String label, bool isSelected) {
    return Container(
      decoration: BoxDecoration(
        color: isSelected ? Colors.blue.shade900 : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.symmetric(vertical: 12),
      alignment: Alignment.center,
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.black87,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
