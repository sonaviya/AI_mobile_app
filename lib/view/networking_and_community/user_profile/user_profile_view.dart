import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/back_button_widget.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/networking_and_community/widgets/more_options_sheet.dart';
import 'package:ir_mobile_app/view/networking_and_community/widgets/profile_users_list.dart';
import 'package:ir_mobile_app/view/networking_and_community/widgets/user_posts.dart';

class UserProfileScreen extends StatefulWidget {
  static String route = "UserProfileScreen";

  const UserProfileScreen({super.key});

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  final _options = ['Posts', 'Replies', 'Highlight', 'Articles'];

  String _selectedOption = 'Posts';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox(
            width: double.infinity,
            height: 180.h,
            child: CachedNetworkImage(
              imageUrl:
                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTmpa-OPGCHyX-GPQRrwoR289o79lh94R-ERw&s',
              fit: BoxFit.cover,
            ),
          ),
          Container(
            width: double.infinity,
            height: 180.h,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.white.withOpacity(0.001),
                  Colors.white,
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              children: [
                52.hb,
                Row(
                  children: [
                    const BackButtonWidget(),
                    const Spacer(),
                    CircleAvatar(
                      backgroundColor: AppColors.white,
                      radius: 14.r,
                      child: Image.asset(
                        Images.searchIcon,
                        height: 12.r,
                        width: 12.r,
                        color: AppColors.black,
                      ),
                    ),
                    10.wb,
                    CircleAvatar(
                      backgroundColor: AppColors.white,
                      radius: 14.r,
                      child: Icon(
                        Icons.more_vert,
                        size: 14.r,
                        color: AppColors.black,
                      ),
                    ),
                  ],
                ),
                48.hb,
                CircleAvatar(
                  radius: 52.r,
                  child: CachedNetworkImage(
                    imageUrl: 'https://avatar.iran.liara.run/public/38',
                    fit: BoxFit.cover,
                  ),
                ),
                4.hb,
                Text(
                  "John Doe",
                  style: TextStyle(
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.w700,
                    fontSize: 14.sp,
                  ),
                ),
                4.hb,
                Text(
                  "@john_doe",
                  style: TextStyle(
                    color: AppColors.primaryColor.withOpacity(0.6),
                    fontWeight: FontWeight.w400,
                    fontSize: 12.sp,
                  ),
                ),
                12.hb,
                Text(
                  "Selenophile",
                  style: TextStyle(
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.w500,
                    fontSize: 12.sp,
                  ),
                ),
                16.hb,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    InkWell(
                      borderRadius: BorderRadius.circular(8.r),
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          scrollControlDisabledMaxHeightRatio: 0.9,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(16.r),
                              topRight: Radius.circular(16.r),
                            ),
                          ),
                          builder: (context) {
                            return const ProfileUsersList();
                          },
                        );
                      },
                      child: Padding(
                        padding: EdgeInsets.all(4.r),
                        child: Column(
                          children: [
                            Text(
                              "231",
                              style: TextStyle(
                                color: AppColors.primaryColor,
                                fontWeight: FontWeight.w600,
                                fontSize: 14.sp,
                              ),
                            ),
                            Text(
                              "Followers",
                              style: TextStyle(
                                color: AppColors.primaryColor.withOpacity(0.6),
                                fontWeight: FontWeight.w300,
                                fontSize: 12.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    20.wb,
                    InkWell(
                      borderRadius: BorderRadius.circular(8.r),
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          scrollControlDisabledMaxHeightRatio: 0.9,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(16.r),
                              topRight: Radius.circular(16.r),
                            ),
                          ),
                          builder: (context) {
                            return const ProfileUsersList();
                          },
                        );
                      },
                      child: Padding(
                        padding: EdgeInsets.all(4.r),
                        child: Column(
                          children: [
                            Text(
                              "127",
                              style: TextStyle(
                                color: AppColors.primaryColor,
                                fontWeight: FontWeight.w600,
                                fontSize: 14.sp,
                              ),
                            ),
                            Text(
                              "Following",
                              style: TextStyle(
                                color: AppColors.primaryColor.withOpacity(0.6),
                                fontWeight: FontWeight.w300,
                                fontSize: 12.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                24.hb,
                Row(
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
                        child: Container(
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
                                  : AppColors.primaryColor.withOpacity(0.6),
                              fontWeight: FontWeight.w500,
                              fontSize: 12.sp,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                24.hb,
                if (_selectedOption == 'Posts') const UserPosts(),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            backgroundColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.r),
            ),
            builder: (context) {
              return const MoreOptionsSheet();
            },
          );
        },
        backgroundColor: AppColors.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(100.r),
        ),
        child: Icon(
          Icons.add,
          color: AppColors.white,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
