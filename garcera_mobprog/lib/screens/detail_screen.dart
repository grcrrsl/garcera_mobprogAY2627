
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_font.dart';

class DetailScreen extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String imageSource;
  final bool isNetworkImage;
  final String profileImageSource;
  final bool isProfileImageNetwork;

  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.hasImage,
    required this.imageSource,
    required this.isNetworkImage,
    required this.profileImageSource,
    required this.isProfileImageNetwork,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  static final Map<String, int> _savedLikes = {};

  late int numOfLikes;
  late String postKey;

  @override
  void initState() {
    super.initState();

    postKey = '${widget.userName}_${widget.postContent}';

    numOfLikes = _savedLikes[postKey] ?? widget.numOfLikes;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: CustomFont(
          text: widget.userName,
          fontSize: 18.sp,
          color: Colors.black,
        ),
      ),
      body: Container(
        color: Colors.white,
        width: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (widget.hasImage)
                AspectRatio(
                  aspectRatio: 1.5,
                  child: SizedBox(
                    width: double.infinity,
                    child: widget.isNetworkImage
                        ? Image.network(
                            widget.imageSource,
                            fit: BoxFit.contain,
                          )
                        : Image.asset(
                            widget.imageSource,
                            fit: BoxFit.contain,
                          ),
                  ),
                ),

              Padding(
                padding: EdgeInsets.all(15.w),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 18.r,
                      backgroundColor: Colors.grey[200],
                      child: ClipOval(
                        child: widget.profileImageSource.isEmpty
                            ? Icon(Icons.person, size: 28.sp)
                            : widget.isProfileImageNetwork
                                ? Image.network(
                                    widget.profileImageSource,
                                    width: 36.r,
                                    height: 36.r,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) =>
                                        Icon(Icons.person, size: 28.sp),
                                  )
                                : Image.asset(
                                    widget.profileImageSource,
                                    width: 36.r,
                                    height: 36.r,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) =>
                                        Icon(Icons.person, size: 28.sp),
                                  ),
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomFont(
                          text: widget.userName,
                          fontSize: 15.sp,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          children: [
                            CustomFont(
                              text: widget.date,
                              fontSize: 12.sp,
                              color: Colors.grey,
                            ),
                            SizedBox(width: 3.w),
                            Icon(
                              Icons.public,
                              color: Colors.grey,
                              size: 14.sp,
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Spacer(),
                    const Icon(Icons.more_horiz),
                  ],
                ),
              ),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: CustomFont(
                  text: widget.postContent,
                  fontSize: 15.sp,
                  color: Colors.black,
                ),
              ),

              SizedBox(height: 20.h),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton.icon(
                      onPressed: () {
                        setState(() {
                          numOfLikes++;
                          _savedLikes[postKey] = numOfLikes;
                        });
                      },
                      icon: const Icon(
                        Icons.thumb_up,
                        color: FB_DARK_PRIMARY,
                      ),
                      label: CustomFont(
                        text: numOfLikes.toString(),
                        fontSize: 12.sp,
                        color: FB_DARK_PRIMARY,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.comment,
                        color: FB_DARK_PRIMARY,
                      ),
                      label: CustomFont(
                        text: 'Comment',
                        fontSize: 12.sp,
                        color: FB_DARK_PRIMARY,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.share,
                        color: FB_DARK_PRIMARY,
                      ),
                      label: CustomFont(
                        text: 'Share',
                        fontSize: 12.sp,
                        color: FB_DARK_PRIMARY,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
