import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/providers/professional_contact_categories_provider/professional_contact_categories_provider.dart';

class ProfessionalContactCategories extends ConsumerWidget {
  const ProfessionalContactCategories({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(professionalContactCategoriesProvider);
    final currentCategory = ref.watch(selectedContactCategory);

    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        Container(
          height: 2.h,
          color: AppColors.primaryColor.withOpacity(0.2),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            children: List.generate(
              categories.length,
              (index) {
                final isSelected = currentCategory == categories[index];
                return Padding(
                  padding: EdgeInsets.only(right: 16.w),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IntrinsicWidth(
                        child: Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                ref
                                    .read(selectedContactCategory.notifier)
                                    .state = categories[index];
                              },
                              child: Text(
                                categories[index],
                                style: TextStyle(
                                  color: isSelected
                                      ? AppColors.primaryColor
                                      : AppColors.primaryColor.withOpacity(0.6),
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12.sp,
                                ),
                              ),
                            ),
                            6.hb,
                            if (isSelected)
                              Container(
                                height: 2.h,
                                color: AppColors.primaryColor,
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
