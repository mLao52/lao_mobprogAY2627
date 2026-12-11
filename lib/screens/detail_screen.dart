import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.imageUrl = '',
    this.profileImageUrl = '',
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _likes;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _likes = widget.numOfLikes;
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      _likes += _isLiked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final postImage = imageFrom(widget.imageUrl);
    final avatar = imageFrom(widget.profileImageUrl);

    return Scaffold(
      backgroundColor: FB_PRIMARY,
      appBar: AppBar(
        backgroundColor: FB_PRIMARY,
        foregroundColor: FB_TEXT_PRIMARY,
        elevation: 0,
        centerTitle: true,
        title: CustomText(
          text: widget.userName,
          fontSize: 20.sp,
          color: FB_TEXT_PRIMARY,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            if (postImage == null)
              const SizedBox(height: 0)
            else
              Image(
                image: postImage,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const SizedBox(height: 0),
              ),
            SizedBox(height: 20.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                children: [
                  ProfileAvatar(image: avatar, radius: 25.r),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: widget.userName,
                          fontSize: 20.sp,
                          color: FB_TEXT_PRIMARY,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          children: [
                            CustomText(
                              text: widget.date,
                              fontSize: 15.sp,
                              color: FB_TEXT_COLOR_WHITE,
                            ),
                            SizedBox(width: 3.w),
                            Icon(
                              Icons.public,
                              color: FB_TEXT_COLOR_WHITE,
                              size: 18.sp,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.more_horiz, color: FB_TEXT_COLOR_WHITE),
                ],
              ),
            ),
            SizedBox(height: 15.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Align(
                alignment: Alignment.centerLeft,
                child: CustomText(
                  text: widget.postContent,
                  fontSize: 18.sp,
                  color: FB_TEXT_PRIMARY,
                ),
              ),
            ),
            SizedBox(height: 30.h),
            const Divider(color: FB_BACKGROUND),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton.icon(
                    onPressed: _toggleLike,
                    icon: Icon(
                      _isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                      color: _isLiked ? FB_LIGHT_PRIMARY : FB_TEXT_COLOR_WHITE,
                    ),
                    label: CustomText(
                      text: _likes == 0 ? 'Like' : _likes.toString(),
                      fontSize: 12.sp,
                      color: _isLiked ? FB_LIGHT_PRIMARY : FB_TEXT_COLOR_WHITE,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.comment, color: FB_TEXT_COLOR_WHITE),
                    label: CustomText(
                      text: 'Comment',
                      fontSize: 12.sp,
                      color: FB_TEXT_COLOR_WHITE,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.redo, color: FB_TEXT_COLOR_WHITE),
                    label: CustomText(
                      text: 'Share',
                      fontSize: 12.sp,
                      color: FB_TEXT_COLOR_WHITE,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
