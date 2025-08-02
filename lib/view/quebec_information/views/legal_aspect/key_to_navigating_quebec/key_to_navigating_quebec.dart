import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../../component_library/custom_widgets/custom_text_field/custom_text_form_field.dart';
import '../../../../../providers/quebec_information/legal/key_to_navigating_quebec_provider/key_to_navigating_quebec_provider.dart';

class KeyToNavigatingQuebec extends ConsumerStatefulWidget {
  const KeyToNavigatingQuebec({super.key});

  static String route = 'KeyToNavigatingQuebec';

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _KeyToNavigatingQuebecState();
}

class _KeyToNavigatingQuebecState extends ConsumerState<KeyToNavigatingQuebec> {
  bool collapsed = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            /// APP BAR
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
                    Container(
                      height: 175.w,
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        // borderRadius: BorderRadius.circular(32.r),
                        image: DecorationImage(
                          image: AssetImage(Images.homeHeaderBg),
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8.w),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const BackButtonWidget(),
                              70.wb,
                              Center(
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          'Quebec information',
                                          style: TextStyle(
                                            fontSize: 16.sp,
                                            color: AppColors.white,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                    4.hb,
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          'Discover Quebec information',
                                          style: TextStyle(
                                            fontSize: 12.sp,
                                            color: AppColors.white,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        10.hb,
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 50.w),
                          child: SizedBox(
                            height: 36.h,
                            child: CustomTextFormField(
                              keyboardType: TextInputType.text,
                              fillColor: AppColors.white,
                              radius: 100.r,
                              prefixIcon: Center(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      '⌕  ',
                                      style: TextStyle(
                                        fontSize: 24,
                                        color: const Color(0xff090C22)
                                            .withOpacity(0.4),
                                      ),
                                    ),
                                    Text(
                                      'What service you are looking for?',
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        color: const Color(0xff090C22)
                                            .withOpacity(0.6),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              validator: (v) {
                                return null;
                              },
                            ),
                          ),
                        ),
                        // 10.hb,
                      ],
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        height: 30.h,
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
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 16.w,
                  vertical: 16.h,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Legal Aspect Guide",
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textLightBlackColor,
                        letterSpacing: 0.2,
                      ),
                    ),
                    16.hb,
                    Builder(
                      builder: (context) {
                        final navigationDataAsync =
                            ref.watch(navigationDataProvider);

                        return navigationDataAsync.when(
                          data: (navigationData) {
                            if (navigationData == null ||
                                navigationData.data!.isEmpty) {
                              return Center(
                                child: Text(
                                  "No data available",
                                  style: TextStyle(fontSize: 14.sp),
                                ),
                              );
                            }
                            return ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: navigationData.data!.length,
                              itemBuilder: (context, index) {
                                final item = navigationData.data![index];
                                return _buildTile(
                                  title: item.title!,
                                  description: Html(
                                    data: item.description!,
                                    style: {
                                      'body': Style(
                                        fontSize: FontSize(12.sp),
                                        color: AppColors.textLightBlackColor
                                            .withOpacity(0.7),
                                      ),
                                    },
                                  ),
                                  image: item.imagePath!,
                                );
                              },
                            );
                          },
                          loading: () => Shimmer.fromColors(
                            baseColor: Colors.grey.shade100,
                            highlightColor: Colors.grey.shade300,
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: 10,
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding: EdgeInsets.all(8.0.w),
                                  child: Row(
                                    children: [
                                      Container(
                                        height: 60.h,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: AppColors.darkGrey,
                                        ),
                                        width: 60.h,
                                      ),
                                      10.wb,
                                      Expanded(
                                        child: Container(
                                          height: 60.h,
                                          decoration: BoxDecoration(
                                              color: AppColors.darkGrey,
                                              borderRadius:
                                                  BorderRadius.circular(10.r)),
                                          width: double.infinity,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                          error: (err, stack) => Center(
                            child: Text(
                              "Failed to load data: $err",
                              style: TextStyle(fontSize: 14.sp),
                            ),
                          ),
                        );
                      },
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTile({
    required String title,
    required Widget description,
    required String image,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: ExpansionTile(
        trailing: Icon(Icons.arrow_forward_ios,
            size: 16.sp, color: AppColors.textLightBlackColor.withOpacity(0.6)),
        collapsedIconColor: AppColors.textLightBlackColor.withOpacity(0.6),
        tilePadding: EdgeInsets.symmetric(
          horizontal: 12.w,
          vertical: 8.h,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.r),
        ),
        collapsedShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.r),
        ),
        collapsedBackgroundColor: AppColors.white,
        backgroundColor: AppColors.white,
        leading: Container(
          height: 50.r,
          width: 50.r,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: AppColors.lightWhite.withOpacity(0.3),
            ),
          ),
          child: ClipRRect(
              borderRadius: BorderRadius.circular(30.r),
              child: CachedNetworkImage(
                imageUrl: image,
                height: 50.r,
                width: 50.r,
                fit: BoxFit.cover,
                progressIndicatorBuilder: (context, url, progress) {
                  return Shimmer.fromColors(
                    baseColor: Colors.grey.shade100,
                    highlightColor: Colors.grey.shade300,
                    child: Container(
                      height: 50.r,
                      width: 50.r,
                      color: AppColors.darkGrey,
                    ),
                  );
                },
              )),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 12.sp,
            color: AppColors.textLightBlackColor,
            fontWeight: FontWeight.w500,
          ),
        ),
        childrenPadding: EdgeInsets.symmetric(horizontal: 12.w),
        children: [
          description,
        ],
      ),
    );
  }
}
