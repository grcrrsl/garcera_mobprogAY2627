import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_font.dart';
import '../screens/detail_screen.dart';

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String imageSource;
  final bool isNetworkImage;
  final String profileImageSource;
  final bool isProfileImageNetwork;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    this.hasImage = false,
    required this.date,
    this.imageSource = 'assets/images/owl.jpg',
    this.isNetworkImage = false,
    this.profileImageSource = 'assets/images/garcera_profile.jpg',
    this.isProfileImageNetwork = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              userName: userName,
              postContent: postContent,
              date: date,
              numOfLikes: numOfLikes,
              hasImage: hasImage,
              imageSource: imageSource,
              isNetworkImage: isNetworkImage,
              profileImageSource: profileImageSource,
              isProfileImageNetwork: isProfileImageNetwork,
            ),
          ),
        );
      },
      child: Card(
        margin: EdgeInsets.all(10.w),
        child: Padding(
          padding: EdgeInsets.all(10.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // USER PROFILE AND INFORMATION
              Row(
                children: [
                  CircleAvatar(
                    radius: 20.r,
                    backgroundColor: Colors.grey[200],
                    child: ClipOval(
                      child: profileImageSource.isEmpty
                          ? Icon(Icons.person, size: 30.sp, color: Colors.black)
                          : isProfileImageNetwork
                          ? Image.network(
                              profileImageSource,
                              width: 40.r,
                              height: 40.r,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Icon(
                                  Icons.person,
                                  size: 30.sp,
                                  color: Colors.black,
                                );
                              },
                            )
                          : Image.asset(
                              profileImageSource,
                              width: 40.r,
                              height: 40.r,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Icon(
                                  Icons.person,
                                  size: 30.sp,
                                  color: Colors.black,
                                );
                              },
                            ),
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomFont(
                          text: userName,
                          fontSize: 15.sp,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          children: [
                            CustomFont(
                              text: date,
                              fontSize: 12.sp,
                              color: Colors.grey,
                            ),
                            SizedBox(width: 3.w),
                            Icon(Icons.public, color: Colors.grey, size: 15.sp),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.more_horiz),
                ],
              ),

              SizedBox(height: 10.h),

              // POST CONTENT
              CustomFont(
                text: postContent,
                fontSize: 12.sp,
                color: Colors.black,
              ),

              SizedBox(height: 10.h),

              // DISPLAY ASSET OR NETWORK POST IMAGE
              if (hasImage)
                SizedBox(
                  width: double.infinity,
                  height: 350.h,
                  child: imageSource.isEmpty
                      ? const Center(
                          child: Icon(Icons.image_not_supported, size: 40),
                        )
                      : isNetworkImage
                      ? Image.network(
                          imageSource,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Center(
                              child: Icon(Icons.image_not_supported, size: 40),
                            );
                          },
                        )
                      : Image.asset(
                          imageSource,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Center(
                              child: Icon(Icons.image_not_supported, size: 40),
                            );
                          },
                        ),
                ),

              SizedBox(height: 5.h),

              // LIKE, COMMENT AND SHARE BUTTONS
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton.icon(
                    onPressed: () {
                      debugPrint('Liked');
                    },
                    icon: const Icon(Icons.thumb_up, color: FB_DARK_PRIMARY),
                    label: CustomFont(
                      text: numOfLikes.toString(),
                      fontSize: 12.sp,
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {
                      debugPrint('Comment pressed');
                    },
                    icon: const Icon(Icons.comment, color: FB_DARK_PRIMARY),
                    label: CustomFont(
                      text: 'Comment',
                      fontSize: 12.sp,
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {
                      debugPrint('Share pressed');
                    },
                    icon: const Icon(Icons.share, color: FB_DARK_PRIMARY),
                    label: CustomFont(
                      text: 'Share',
                      fontSize: 12.sp,
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                ],
              ),

              // COMMENT INPUT
              Row(
                children: [
                  CircleAvatar(
                    radius: 16.r,
                    backgroundImage: const AssetImage(
                      'assets/images/NUCCITLogo_Black.png',
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      alignment: Alignment.centerLeft,
                      height: 35.h,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: CustomFont(
                        text: 'Write a comment...',
                        fontSize: 11.sp,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 10.h),

              CustomFont(
                text: 'View comments',
                fontSize: 12.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
