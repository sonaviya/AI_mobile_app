import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/networking_and_community/posts/posts_view.dart';
import 'package:ir_mobile_app/view/networking_and_community/professional_contact/professional_contact_view.dart';

class NetworkingAndCommunityScreen extends ConsumerStatefulWidget {
  const NetworkingAndCommunityScreen({super.key});
  static String route = "NetworkingAndCommunityScreen";

  @override
  ConsumerState<NetworkingAndCommunityScreen> createState() =>
      _NetworkingAndCommunityScreenState();
}

class _NetworkingAndCommunityScreenState
    extends ConsumerState<NetworkingAndCommunityScreen> {
  bool collapsed = false;

  final _options = [
    'Home',
    'Discussion',
    'Marketplace',
    'Professional Contact'
  ];

  String _selectedOption = 'Home';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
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
                      'Community',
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
                            Images.networkingBg,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 32.h,
                        left: 16.w,
                        top: 42.h,
                        right: 16.w,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            BackButtonWidget(),
                            Text(
                              'Community',
                              style: TextStyle(
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.white,
                              ),
                            ),
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 18.r,
                                  backgroundColor:
                                      Colors.white.withOpacity(0.1),
                                  child: Image.asset(
                                    Images.notificationPng,
                                    height: 18.r,
                                    width: 18.r,
                                  ),
                                ),
                                12.wb,
                                Container(
                                  height: 40.r,
                                  width: 40.r,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(100.r),
                                    border: Border.all(color: Colors.white),
                                  ),
                                  child: CachedNetworkImage(
                                    imageUrl:
                                        'https://avatar.iran.liara.run/public/38',
                                  ),
                                ),
                              ],
                            )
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
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(
                        _options.length,
                        (index) {
                          return InkWell(
                            onTap: () {
                              setState(() {
                                _selectedOption = _options[index];
                              });
                            },
                            child: Padding(
                              padding: EdgeInsets.only(
                                  right: 10.w, left: index == 0 ? 10.w : 0),
                              child: Container(
                                height: 35.h,
                                alignment: Alignment.center,
                                padding: EdgeInsets.symmetric(
                                  horizontal: 22.w,
                                  vertical: 8.h,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(100.r),
                                  color: _selectedOption == _options[index]
                                      ? AppColors.primaryColor
                                      : AppColors.primaryColor.withOpacity(0.1),
                                ),
                                child: Text(
                                  _options[index],
                                  style: TextStyle(
                                    color: _selectedOption == _options[index]
                                        ? AppColors.white
                                        : AppColors.primaryColor
                                            .withOpacity(0.6),
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.sp,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  24.hb,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (_selectedOption == 'Home') const PostsView(),
                      if (_selectedOption == 'Professional Contact')
                        const ProfessionalContactView(),
                    ],
                  ),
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
