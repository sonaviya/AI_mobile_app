import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:shimmer/shimmer.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../../component_library/custom_widgets/custom_text_field/custom_text_form_field.dart';
import '../../../../../providers/quebec_information/legal/useful_links_provider/useful_links_provider.dart';

class UsefulLinksView extends ConsumerStatefulWidget {
  const UsefulLinksView({super.key});

  static String route = 'UsefulLinksView';

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _UsefulLinksViewState();
}

class _UsefulLinksViewState extends ConsumerState<UsefulLinksView> {
  bool collapsed = false;

  Future<void> _launchUrl(String url) async {
    if (!await launchUrl(Uri.parse(url))) {
      debugPrint('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: CustomScrollView(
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
                  child: Builder(
                    builder: (context) {
                      final usefulLinkDataAsync =
                          ref.watch(usefulLinksProvider);

                      return usefulLinkDataAsync.when(
                        data: (usefulLinkData) {
                          if (usefulLinkData == null ||
                              usefulLinkData.data!.isEmpty) {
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
                            itemCount: usefulLinkData.data!.length,
                            itemBuilder: (context, index) {
                              final item = usefulLinkData.data![index];
                              return _buildTile(
                                title: item.title!,
                                description: item.link!,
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
                                    10.wb,
                                    Expanded(
                                      child: Container(
                                        height: 15.h,
                                        decoration: BoxDecoration(
                                            color: AppColors.darkGrey,
                                            borderRadius:
                                                BorderRadius.circular(5.r)),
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
                  )),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTile({
    required String title,
    required String description,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: ExpansionTile(
        tilePadding: EdgeInsets.symmetric(
          horizontal: 12.w,
          vertical: 6.h,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.r),
        ),
        collapsedShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.r),
        ),
        collapsedBackgroundColor: AppColors.white,
        backgroundColor: AppColors.white,
        title: Text(
          title,
          style: TextStyle(
            fontSize: 12.sp,
            color: AppColors.primaryColorTemp,
            fontWeight: FontWeight.w500,
          ),
        ),
        childrenPadding: EdgeInsets.symmetric(horizontal: 12.w),
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Link:',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.primaryColorTemp.withOpacity(0.6),
                    fontWeight: FontWeight.w400,
                  ),
                ),
                InkWell(
                  onTap: () => _launchUrl(description),
                  child: Text(
                    description,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColors.primaryColorTemp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                8.hb,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
