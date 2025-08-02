import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_bar/app_bar_with_arrow_icon_new.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_filled_button.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/app_outlined_button.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/controller/auth_controller.dart';
import 'package:ir_mobile_app/view/profile/edit_profile_screen.dart';
import 'package:ir_mobile_app/view/profile/widgets/custom_switch.dart';
import '../../component_library/assets_names/images_names.dart';
import '../../component_library/colors/app_colors.dart';
import '../../component_library/strings/app_string_meet.dart';
import '../../shared_preferences/preference_key.dart';
import '../../shared_preferences/preference_manager.dart';
import 'edit_profile_resume_screen.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  static String route = "ProfileScreen";

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  final authController = Get.put(AuthController());

  @override
  Widget build(BuildContext context) {
    final profileImage = ref.watch(profileImageProvider);
    return Scaffold(
      backgroundColor: const Color(0xFFFEFFFF),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.0.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppBarWithArrowIconNew(
                title: "My Profile",
                iconShow: false,
              ),
              20.hb,
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(100.0.r),
                  child: profileImage != null
                      ? Image.file(profileImage,
                          height: 80, width: 80, fit: BoxFit.cover)
                      : Image.asset(
                          Images.profileImg,
                          height: 80.h,
                          width: 80.w,
                          fit: BoxFit.fill,
                        ),
                ),
              ),
              8.hb,
              Center(
                child: AppOutlinedButton(
                    onTap: () => showImagePickerDialog(context, ref),
                    title: "Change Photo",
                    radius: 30.r,
                    height: 35.h,
                    width: 125.w,
                    textSize: 14.sp,
                    color: const Color(0xFF001E75)),
              ),
              24.hb,
              Container(
                height: 160.h,
                decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF5F6368).withOpacity(0.1),
                        spreadRadius: 1.r,
                        blurRadius: 5.r,
                        offset: const Offset(0, 3),
                      )
                    ],
                    borderRadius: BorderRadius.circular(12.0.r),
                    border: Border.all(color: const Color(0xFFACB5BB))),
                child: Padding(
                  padding: EdgeInsets.all(12.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Account",
                          style: TextStyle(
                              color: AppColors.primaryColorTemp,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600)),
                      16.hb,
                      InkWell(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(
                            builder: (context) {
                              return const EditProfileScreen();
                            },
                          ));
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Edit Profile",
                                style: TextStyle(
                                    color: AppColors.primaryColorTemp,
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w500)),
                            Icon(
                              Icons.arrow_forward_ios_rounded,
                              color: AppColors.primaryColorTemp,
                              size: 14.w,
                            ),
                          ],
                        ),
                      ),
                      14.hb,
                      InkWell(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(
                            builder: (context) {
                              return const EditProfileResumeScreen();
                            },
                          ));
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("My Resume",
                                style: TextStyle(
                                    color: AppColors.primaryColorTemp,
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w500)),
                            Icon(
                              Icons.arrow_forward_ios_rounded,
                              color: AppColors.primaryColorTemp,
                              size: 14.w,
                            ),
                          ],
                        ),
                      ),
                      14.hb,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Delete Account",
                              style: TextStyle(
                                  color: AppColors.primaryColorTemp,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w500)),
                          Icon(
                            Icons.arrow_forward_ios_rounded,
                            color: AppColors.primaryColorTemp,
                            size: 14.w,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              30.hb,
              Container(
                height: 160.h,
                decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF5F6368).withOpacity(0.1),
                        spreadRadius: 1.r,
                        blurRadius: 5.r,
                        offset: const Offset(0, 3),
                      )
                    ],
                    borderRadius: BorderRadius.circular(12.0.r),
                    border: Border.all(color: const Color(0xFFACB5BB))),
                child: Padding(
                  padding: EdgeInsets.all(12.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Notification Setting",
                          style: TextStyle(
                              color: AppColors.primaryColorTemp,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600)),
                      16.hb,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Flexible transportation",
                              style: TextStyle(
                                  color: AppColors.primaryColorTemp,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w500)),
                          CustomSwitch(
                            onChanged: (value) {},
                            initialValue: true,
                          ),
                        ],
                      ),
                      14.hb,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Email notifications of job apply",
                              style: TextStyle(
                                  color: AppColors.primaryColorTemp,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w500)),
                          CustomSwitch(
                            onChanged: (value) {},
                            initialValue: true,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              30.hb,
              InkWell(
                onTap: () {
                  _showLogoutBottomSheet(context);
                },
                child: Container(
                  height: 50.h,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF2F2),
                    borderRadius: BorderRadius.circular(12.0.r),
                  ),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(Images.logOutIconImg,
                            height: 20.h, width: 20.w),
                        8.wb,
                        Text("Sign Out",
                            style: TextStyle(
                                color: AppColors.red,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ),
                ),
              ),
              // _buildTextField(
              //   //  controller: nameController,
              //   context,
              //   icon: Images.profileIconCircleImg,
              //   hintText: AppStringsMeet.firstNameTxt,
              // ),
              // const SizedBox(height: 16),
              // _buildTextField(
              //   context,
              //   icon: Images.profileIconImg,
              //   hintText: AppStringsMeet.lastNameTxt,
              // ),
              // const SizedBox(height: 16),
              // _buildTextField(
              //   context,
              //   icon: Images.phoneIconImg,
              //   hintText: AppStringsMeet.phoneTxt,
              //   inputType: TextInputType.phone,
              // ),
              // const SizedBox(height: 16),
              // _buildTextField(
              //   context,
              //   icon: Images.emailIconImg,
              //   hintText: AppStringsMeet.emailTxt,
              //   inputType: TextInputType.emailAddress,
              // ),
              // const SizedBox(height: 24),
              // _buildToggleOption(
              //   AppStringsMeet.fleTraTxt,
              //   value: true,
              //   onChanged: (bool value) {},
              // ),
              // const SizedBox(height: 16),
              // _buildToggleOption(
              //   AppStringsMeet.emailNotificationTxt,
              //   value: true,
              //   onChanged: (bool value) {},
              // ),
              // 24.hb,
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     Column(
              //       crossAxisAlignment: CrossAxisAlignment.start,
              //       children: [
              //         Align(
              //           alignment: Alignment.centerLeft,
              //           child: Text(
              //             AppStringsMeet.resumeTxt,
              //             style: TextStyle(
              //                 color: AppColors.introTextColor.withOpacity(0.8),
              //                 fontSize: 14.sp,
              //                 fontWeight: FontWeight.w600),
              //           ),
              //         ),
              //         8.hb,
              //         Text(AppStringsMeet.rachelAmandaTxt,
              //             style: TextStyle(
              //                 color: const Color(0xFF7F86BA),
              //                 fontSize: 12.sp,
              //                 fontWeight: FontWeight.w500)),
              //       ],
              //     ),
              //     InkWell(
              //         onTap: () {
              //           showModalBottomSheet(
              //             context: context,
              //             shape: const RoundedRectangleBorder(
              //               borderRadius:
              //                   BorderRadius.vertical(top: Radius.circular(16)),
              //             ),
              //             isScrollControlled: true,
              //             builder: (context) {
              //               return const ResumeBottomSheet();
              //             },
              //           );
              //         },
              //         child: Image.asset(Images.addIconImg,
              //             height: 40.h, width: 40.w)),
              //   ],
              // ),
              // 15.hb,
              // CustomExpandableTile(
              //   title: AppStringsMeet.accManageTxt,
              //   textColor: Colors.white,
              //   iconColor: Colors.white,
              //   expandedColor: AppColors.textLightBlackColor1,
              //   programs: [],
              //   collapasedColor: AppColors.textLightBlackColor1,
              // ),
              // 15.hb,
              // Container(
              //   decoration: BoxDecoration(
              //     color: Colors.white,
              //     border: Border.all(color: AppColors.black.withOpacity(0.10)),
              //     borderRadius: BorderRadius.circular(12.0.r),
              //   ),
              //   height: 60.h,
              //   child: Padding(
              //     padding: EdgeInsets.all(8.0.w),
              //     child: Column(
              //       crossAxisAlignment: CrossAxisAlignment.start,
              //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //       children: [
              //         InkWell(
              //           onTap: () {},
              //           child: Row(
              //             children: [
              //               Image.asset(Images.logOutIconImg,
              //                   height: 20.h, width: 20.w),
              //               Text(AppStringsMeet.desactivateOrDelTxt,
              //                   style: TextStyle(
              //                       color: AppColors.red,
              //                       fontSize: 12.sp,
              //                       fontWeight: FontWeight.w500)),
              //             ],
              //           ),
              //         ),
              //         InkWell(
              //           onTap: () {
              //             //
              //             _showLogoutBottomSheet(context);
              //           },
              //           child: Row(
              //             children: [
              //               Image.asset(Images.deleteImg,
              //                   height: 20.h, width: 20.w),
              //               Text(AppStringsMeet.logoutTxt,
              //                   style: TextStyle(
              //                       color: AppColors.red,
              //                       fontSize: 12.sp,
              //                       fontWeight: FontWeight.w500)),
              //             ],
              //           ),
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }


}
void showImagePickerDialog(BuildContext context, WidgetRef ref) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text("Choose an option"),
      actions: [
        TextButton(
          onPressed: () {
            ref
                .read(profileImageProvider.notifier)
                .pickImage(ImageSource.camera);
            Navigator.pop(context);
          },
          child: const Text("Camera"),
        ),
        TextButton(
          onPressed: () {
            ref
                .read(profileImageProvider.notifier)
                .pickImage(ImageSource.gallery);
            Navigator.pop(context);
          },
          child: const Text("Gallery"),
        ),
      ],
    ),
  );
}

void _showLogoutBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
    ),
    builder: (BuildContext context) {
      return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              AppStringsMeet.doYouLogoutTxt,
              style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryColorTemp),
            ),
            8.hb,
            Text(
              AppStringsMeet.youCanLoginTxt,
              style: TextStyle(
                  fontSize: 14.sp,
                  color: AppColors.primaryColorTemp.withOpacity(0.6)),
            ),
            16.hb,
            Row(
              children: [
                Expanded(
                    child: AppOutlinedButton(
                  height: 35.sp,
                  onTap: () {
                    Navigator.pop(context);
                  },
                  title: AppStringsMeet.cancelTxt,
                  radius: 8.r,
                      textSize: 12.sp,
                  color: AppColors.primaryColorTemp,
                )),
                16.wb,
                Expanded(
                    child: AppFilledButton(
                        height: 38.sp,
                        textSize: 12.sp,
                        radius: 8.r,
                        color: AppColors.red,
                        onTap: () async {
                          Navigator.pop(context);

                          Get.find<AuthController>()
                              .userLogOut(
                                  context: context,
                                  token: PreferencesManager.getString(
                                      PreferenceKey.accessToken))
                              .then((_) {
                            Get.find<AuthController>().isLoading.value = false;
                          });
                        },
                        title: AppStringsMeet.logoutTxt)),
              ],
            ),
          ],
        ),
      );
    },
  );
}

final profileImageProvider =
    StateNotifierProvider<ProfileImageNotifier, File?>((ref) {
  return ProfileImageNotifier();
});

class ProfileImageNotifier extends StateNotifier<File?> {
  ProfileImageNotifier() : super(null);

  Future<void> pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      state = File(pickedFile.path);
    }
  }
}
