import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_font.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // COVER PHOTO AND PROFILE PICTURE
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200.h,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      image: const DecorationImage(
                        image: NetworkImage(
                          'https://images.unsplash.com/photo-1504805572947-34fad45aed93?auto=format&fit=crop&fm=jpg&ixid=NHwxMjA3fDA%3D&ixlib=rb-4.1.0&q=60&w=3000',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      children: [
                        const CircleAvatar(
                          radius: 50,
                          backgroundImage: AssetImage(
                            'assets/images/garcera_profile.jpg',
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: ScreenUtil().setHeight(55)),

              // PROFILE INFORMATION
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomFont(
                      text: 'Roselle Garcera',
                      fontSize: ScreenUtil().setSp(20),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),

                    SizedBox(height: ScreenUtil().setHeight(5)),

                    Row(
                      children: [
                        CustomFont(
                          text: '25',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomFont(
                          text: 'Followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomFont(
                          text: '25 following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                      ],
                    ),

                    SizedBox(height: ScreenUtil().setHeight(18)),

                    // FOLLOW AND MESSAGE BUTTONS
                    Row(
                      children: [
                        CustomButton(buttonName: 'Follow', onPressed: () {}),

                        SizedBox(width: ScreenUtil().setWidth(18)),

                        CustomButton(
                          buttonName: 'Message',
                          buttonType: 'outlined',
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: ScreenUtil().setHeight(18)),

              // PROFILE TABS
              TabBar(
                indicatorColor: FB_DARK_PRIMARY,
                tabs: [
                  Tab(
                    child: CustomFont(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomFont(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomFont(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),

              SizedBox(
                height: ScreenUtil().setHeight(2000),
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // POSTS
  Widget _posts() {
    return Column(
      children: const [
        PostCard(
          userName: 'Roselle Garcera',
          postContent: 'Hello, this is my first post on this platform!',
          numOfLikes: 25,
          date: 'Decemeber 7',
        ),

        PostCard(
          userName: 'Cyrus Robles',
          postContent: 'Exploring Flutter network images and custom widgets!',
          numOfLikes: 100,
          date: 'October 11',
          hasImage: true,
          profileImageSource:
              'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
          isProfileImageNetwork: true,
        ),

        PostCard(
          userName: 'Cyrus Robles',
          postContent: 'Testing local asset image in PostCard.',
          numOfLikes: 100,
          date: 'October 11',
          hasImage: true,
          profileImageSource:
              'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
          isProfileImageNetwork: true,
        ),
      ],
    );
  }

  // ABOUT
  Widget _about() {
    return Column(
      children: [
        _aboutItem(
          name: 'Lives in',
          post: 'Quezon City, Philippines',
          description: 'From Quezon City, Philippines',
        ),

        _aboutItem(
          name: 'Currently Studying',
          post: 'National University',
          description: 'BSIT MWA',
        ),

        _aboutItem(
          name: 'In a relationship',
          post: 'Single',
          description: 'since birth',
          icon: Icons.favorite,
        ),
        _aboutItem(
          name: 'Hobbies',
          post:
              'Playing guitar, volleyball, watching movies, and reading books',
          description:
              'Loves to playing guitar, volleyball, watch movies, and read books',
          icon: Icons.sports_esports,
        ),
      ],
    );
  }

  // ABOUT INFORMATION
  Widget _aboutItem({
    required String name,
    required String post,
    required String description,
    IconData icon = Icons.person,
  }) {
    return Container(
      padding: EdgeInsets.all(15.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 35.sp, color: FB_DARK_PRIMARY),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomFont(
                  text: name,
                  fontSize: 18.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
                SizedBox(height: 3.h),
                CustomFont(text: post, fontSize: 13.sp, color: Colors.black),
                CustomFont(
                  text: description,
                  fontSize: 12.sp,
                  color: Colors.grey,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // PHOTOS
  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: [
        Image.network(
          'https://picsum.photos/id/237/400/400',
          fit: BoxFit.cover,
        ),
        Image.network(
          'https://picsum.photos/id/1025/400/400',
          fit: BoxFit.cover,
        ),
        Image.network(
          'https://picsum.photos/id/1074/400/400',
          fit: BoxFit.cover,
        ),
        Image.network(
          'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
          fit: BoxFit.cover,
        ),
      ],
    );
  }
}
