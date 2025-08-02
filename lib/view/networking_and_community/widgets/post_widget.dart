import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/networking_and_community/user_profile/user_profile_view.dart';

class InstagramPostWidget extends StatefulWidget {
  final String profileImageUrl;
  final String username;
  final String postImageUrl;

  const InstagramPostWidget({
    super.key,
    required this.profileImageUrl,
    required this.username,
    required this.postImageUrl,
  });

  @override
  State<InstagramPostWidget> createState() => _InstagramPostWidgetState();
}

class _InstagramPostWidgetState extends State<InstagramPostWidget> {
  bool isLiked = false;
  int likesCount = 152; // Sample initial likes
  List<String> comments = ["Nice post!", "Amazing!"];
  TextEditingController commentController = TextEditingController();

  void toggleLike() {
    setState(() {
      isLiked = !isLiked;
      likesCount += isLiked ? 1 : -1;
    });
  }

  void addComment(String comment) {
    setState(() {
      comments.add(comment);
      commentController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Post image
        Stack(
          children: [
            SizedBox(
              height: 300.h,
              width: 343.w,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(32.r),
                child: CachedNetworkImage(
                  imageUrl: widget.postImageUrl,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            // User info
            InkWell(
              borderRadius: BorderRadius.circular(100.r),
              onTap: () {
                Navigator.of(context).pushNamed(UserProfileScreen.route);
              },
              child: Padding(
                padding: EdgeInsets.all(12.r),
                child: Container(
                  padding: EdgeInsets.all(8.r),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100.r),
                    color: Colors.white.withOpacity(0.1),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        height: 35.r,
                        width: 35.r,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100.r),
                          border: Border.all(color: Colors.white),
                        ),
                        child: CachedNetworkImage(
                          imageUrl: widget.profileImageUrl,
                        ),
                      ),
                      10.wb,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.username,
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 14.sp,
                              color: AppColors.white,
                            ),
                          ),
                          2.hb,
                          Text(
                            '@${widget.username.toLowerCase()}',
                            style: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: 12.sp,
                              color: AppColors.white,
                            ),
                          ),
                        ],
                      ),
                      16.wb,
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        // Action buttons
        Row(
          children: [
            IconButton(
              padding: EdgeInsets.zero,
              visualDensity: VisualDensity.compact,
              icon: Image.asset(
                isLiked ? Images.lovePng : Images.lovePng,
                color: isLiked ? Colors.red : Colors.black,
                height: 20.r,
                width: 20.r,
              ),
              onPressed: toggleLike,
            ),
            Text(
              '$likesCount',
              style: TextStyle(
                fontSize: 12.sp,
                color: AppColors.black,
              ),
            ),
            IconButton(
              padding: EdgeInsets.zero,
              visualDensity: VisualDensity.compact,
              icon: Image.asset(
                Images.commentPng,
                height: 20.r,
                width: 20.r,
              ),
              onPressed: () => _showComments(context),
            ),
            Text(
              '${comments.length}',
              style: TextStyle(
                fontSize: 12.sp,
                color: AppColors.black,
              ),
            ),
            IconButton(
              padding: EdgeInsets.zero,
              visualDensity: VisualDensity.compact,
              icon: Image.asset(
                Images.repostPng,
                height: 20.r,
                width: 20.r,
              ),
              onPressed: () {},
            ),
            Text(
              '45',
              style: TextStyle(
                fontSize: 12.sp,
                color: AppColors.black,
              ),
            ),
            IconButton(
              padding: EdgeInsets.zero,
              visualDensity: VisualDensity.compact,
              icon: Image.asset(
                Images.sharePng,
                height: 20.r,
                width: 20.r,
              ),
              onPressed: () {},
            ),
            Text(
              '120',
              style: TextStyle(
                fontSize: 12.sp,
                color: AppColors.black,
              ),
            ),
            const Spacer(),
            IconButton(
              padding: EdgeInsets.zero,
              visualDensity: VisualDensity.compact,
              icon: Image.asset(
                Images.bookmarkDisablePng,
                height: 16.r,
                width: 16.r,
              ),
              onPressed: () {},
            ),
          ],
        ),

        // Caption (Sample Text)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Text(
            'Here is to a new beginning...\n#love #motivation',
            style: TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: 12.sp,
              color: AppColors.black,
            ),
          ),
        ),
      ],
    );
  }

  void _showComments(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.7,
          padding:
              EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: comments.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: const Icon(Icons.account_circle),
                      title: Text(comments[index]),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: commentController,
                        decoration: InputDecoration(
                          hintText: "Add a comment...",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30.0),
                          ),
                          contentPadding:
                              const EdgeInsets.symmetric(horizontal: 16.0),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.send),
                      onPressed: () {
                        if (commentController.text.isNotEmpty) {
                          addComment(commentController.text);
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
