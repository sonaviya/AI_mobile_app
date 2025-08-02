import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/networking_and_community/professional_contact/widgets/reviews_list.dart';
import 'package:ir_mobile_app/view/networking_and_community/professional_contact/widgets/user_background_info.dart';

class ContactUserView extends ConsumerStatefulWidget {
  const ContactUserView({super.key});
  static String route = "ContactUserView";

  @override
  ConsumerState<ContactUserView> createState() => _ContactUserViewState();
}

class _ContactUserViewState extends ConsumerState<ContactUserView> {
  bool collapsed = false;

  final _options = [
    'Background',
    'Prices',
    'Reviews (104)',
  ];

  String _currentOption = 'Background';

  final _services = [
    'Contract negotiation',
    'Litigation representation',
    'Mediation',
    'Corporate Advice',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightWhite,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            expandedHeight: 175.h,
            pinned: true,
            floating: false,
            backgroundColor:
                !collapsed ? AppColors.lightWhite : AppColors.primaryColor,
            leading: const SizedBox(),
            flexibleSpace: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                var top = constraints.biggest.height;
                bool isCollapsed = top <= kToolbarHeight + 40;

                scheduleMicrotask(() {
                  setState(() {
                    collapsed = isCollapsed;
                  });
                });

                return FlexibleSpaceBar(
                  titlePadding: EdgeInsets.only(left: 16.w, bottom: 16.w),
                  centerTitle: isCollapsed,
                  title: AnimatedOpacity(
                    opacity: isCollapsed ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 300),
                    child: Text(
                      'John Doe',
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: AppColors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  background: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(30.r),
                            bottomRight: Radius.circular(30.r),
                          ),
                          child: Image.asset(
                            Images.professionalBg,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        left: 16.w,
                        top: 36.h,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              height: 32.r,
                              width: 32.r,
                              child: const BackButtonWidget(),
                            ),
                            24.hb,
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: 60.r,
                                  width: 60.r,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(100.r),
                                    border: Border.all(color: Colors.white),
                                  ),
                                  child: CachedNetworkImage(
                                    imageUrl:
                                        'https://avatar.iran.liara.run/public/38',
                                  ),
                                ),
                                16.wb,
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'John Doe',
                                      style: TextStyle(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.white,
                                      ),
                                    ),
                                    Text(
                                      'Lawyer',
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        color: AppColors.white,
                                      ),
                                    ),
                                    16.hb,
                                    Row(
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              'Satisfaction: ',
                                              style: TextStyle(
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w500,
                                                color: AppColors.white
                                                    .withOpacity(0.6),
                                              ),
                                            ),
                                            Text(
                                              '95%',
                                              style: TextStyle(
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w500,
                                                color: AppColors.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                        16.wb,
                                        Row(
                                          children: [
                                            Text(
                                              'Exp: ',
                                              style: TextStyle(
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w500,
                                                color: AppColors.white
                                                    .withOpacity(0.6),
                                              ),
                                            ),
                                            Text(
                                              '10 Years',
                                              style: TextStyle(
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w500,
                                                color: AppColors.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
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
          SliverToBoxAdapter(
            child: 16.hb,
          ),
          SliverPadding(
            padding: EdgeInsets.zero,
            sliver: SliverList(
              delegate: SliverChildListDelegate(
                [
                  Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      Container(
                        height: 2.h,
                        color: AppColors.primaryColor.withOpacity(0.2),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: List.generate(
                          _options.length,
                          (index) {
                            final isSelected =
                                _currentOption == _options[index];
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
                                            setState(() {
                                              _currentOption = _options[index];
                                            });
                                          },
                                          child: Text(
                                            _options[index],
                                            style: TextStyle(
                                              color: isSelected
                                                  ? AppColors.primaryColor
                                                  : AppColors.primaryColor
                                                      .withOpacity(0.6),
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
                    ],
                  ),
                  16.hb,
                  if (_currentOption == 'Background')
                    UserBackgroundInfo(services: _services),
                  if (_currentOption == 'Prices')
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Container(
                        padding: EdgeInsets.all(16.r),
                        decoration: BoxDecoration(
                          color: AppColors.yellow.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              children: [
                                Text(
                                  'Consultation',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.primaryColor,
                                  ),
                                ),
                                16.hb,
                                AppFilledButton(
                                  onTap: () {},
                                  title: 'Select time,',
                                )
                              ],
                            ),
                            Row(
                              children: [
                                Text(
                                  '\$150/',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.primaryColor,
                                  ),
                                ),
                                Text(
                                  ' 1 Hour',
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    color:
                                        AppColors.primaryColor.withOpacity(0.6),
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  if (_currentOption.contains('Reviews'))
                    const ReviewsSection(),
                  16.hb,
                  MediaQuery.of(context).padding.bottom.hb,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
