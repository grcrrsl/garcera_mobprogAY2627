
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../screens/detail_screen.dart';

class CustomInformation extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String date;
  final String imageSource;
  final bool isNetworkImage;

  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    required this.date,
    this.imageSource = '',
    this.isNetworkImage = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              userName: name,
              postContent: description,
              date: date,
              numOfLikes: 0,
              hasImage: false,
              imageSource: '',
              isNetworkImage: false,
              profileImageSource: imageSource,
              isProfileImageNetwork: isNetworkImage,
            ),
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.all(15.w),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 25.r,
              backgroundColor: Colors.grey[200],
              child: imageSource.isEmpty
                  ? Icon(
                      Icons.person,
                      size: 30.sp,
                      color: Colors.blueGrey,
                    )
                  : ClipOval(
                      child: isNetworkImage
                          ? Image.network(
                              imageSource,
                              width: 50.r,
                              height: 50.r,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Icon(
                                  Icons.person,
                                  size: 30.sp,
                                  color: Colors.blueGrey,
                                );
                              },
                            )
                          : Image.asset(
                              imageSource,
                              width: 50.r,
                              height: 50.r,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Icon(
                                  Icons.person,
                                  size: 30.sp,
                                  color: Colors.blueGrey,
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
                  Text(
                    name,
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 3.h),
                  Text('Posted: $post', style: TextStyle(fontSize: 13.sp)),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Text(
                    date,
                    style: TextStyle(fontSize: 11.sp, color: Colors.grey),
                  ),
                ],
              ),
            ),
            Icon(Icons.more_horiz, size: 24.sp),
          ],
        ),
      ),
    );
  }
}
