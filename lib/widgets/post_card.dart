import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_button.dart';
import 'custom_text.dart';

/// Converts either an asset path or an http/https URL into an ImageProvider.
/// Returns null for null/empty input so the caller can show a fallback.
ImageProvider? imageFrom(String? path) {
  final normalizedPath = path?.trim() ?? '';
  if (normalizedPath.isEmpty) return null;

  final uri = Uri.tryParse(normalizedPath);
  final isNetworkImage =
      uri != null &&
      (uri.scheme.toLowerCase() == 'http' ||
          uri.scheme.toLowerCase() == 'https');

  if (isNetworkImage) return NetworkImage(normalizedPath);
  return AssetImage(normalizedPath);
}

class PostCard extends StatefulWidget {
  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.numOfLikes,
    required this.date,
    this.hasImage = false,
    this.imageUrl,
    this.avatarUrl,
    this.currentUserAvatar = const AssetImage(DEFAULT_AVATAR),
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? imageUrl;
  final String? avatarUrl;
  final ImageProvider currentUserAvatar;

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late int likes;
  bool isLiked = false;
  final FocusNode commentFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    likes = widget.numOfLikes;
  }

  @override
  void didUpdateWidget(covariant PostCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.numOfLikes != widget.numOfLikes) {
      likes = widget.numOfLikes;
    }
  }

  @override
  void dispose() {
    commentFocusNode.dispose();
    super.dispose();
  }

  void _openDetail() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => DetailScreen(
          userName: widget.userName,
          postContent: widget.postContent,
          date: widget.date,
          numOfLikes: widget.numOfLikes,
          imageUrl: widget.imageUrl ?? '',
          profileImageUrl: widget.avatarUrl ?? '',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final showImage =
        widget.hasImage || (widget.imageUrl?.trim().isNotEmpty ?? false);

    return InkWell(
      onTap: _openDetail,
      borderRadius: BorderRadius.circular(12.r),
      child: Card(
        color: FB_SECONDARY,
        margin: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
          side: const BorderSide(color: FB_BACKGROUND),
        ),
        child: Padding(
          padding: EdgeInsets.all(12.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ProfileAvatar(
                    image: imageFrom(widget.avatarUrl),
                    radius: 22.r,
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: widget.userName,
                          fontSize: 15.sp,
                          color: FB_TEXT_PRIMARY,
                          fontWeight: FontWeight.bold,
                        ),
                        CustomText(
                          text: widget.date,
                          fontSize: 12.sp,
                          color: FB_TEXT_COLOR_WHITE,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.more_horiz,
                      color: FB_TEXT_COLOR_WHITE,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              CustomText(
                text: widget.postContent,
                fontSize: 14.sp,
                color: FB_TEXT_PRIMARY,
              ),
              if (showImage) ...[
                SizedBox(height: 12.h),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.r),
                  child: _PostImage(widget.imageUrl),
                ),
              ],
              SizedBox(height: 12.h),
              Row(
                children: [
                  const Icon(Icons.thumb_up, color: FB_LIGHT_PRIMARY, size: 18),
                  SizedBox(width: 6.w),
                  CustomText(
                    text: likes.toString(),
                    fontSize: 13.sp,
                    color: FB_TEXT_COLOR_WHITE,
                  ),
                  const Spacer(),
                  CustomText(
                    text: '12 comments',
                    fontSize: 13.sp,
                    color: FB_TEXT_COLOR_WHITE,
                  ),
                ],
              ),
              const Divider(color: FB_BACKGROUND),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  LCSButton(
                    icon: isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                    label: 'Like',
                    color: isLiked ? FB_LIGHT_PRIMARY : FB_TEXT_COLOR_WHITE,
                    onPressed: () {
                      setState(() {
                        isLiked = !isLiked;
                        likes += isLiked ? 1 : -1;
                      });
                    },
                  ),
                  LCSButton(
                    icon: Icons.comment_outlined,
                    label: 'Comment',
                    onPressed: commentFocusNode.requestFocus,
                  ),
                  LCSButton(
                    icon: Icons.share_outlined,
                    label: 'Share',
                    onPressed: () {
                      Clipboard.setData(
                        ClipboardData(
                          text: '${widget.userName}: ${widget.postContent}',
                        ),
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Post copied!')),
                      );
                    },
                  ),
                ],
              ),
              const Divider(color: FB_BACKGROUND),
              Row(
                children: [
                  ProfileAvatar(image: widget.currentUserAvatar, radius: 16.r),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: TextField(
                      focusNode: commentFocusNode,
                      style: const TextStyle(color: FB_TEXT_PRIMARY),
                      decoration: InputDecoration(
                        hintText: 'Write a comment...',
                        hintStyle: const TextStyle(color: FB_TEXT_COLOR_WHITE),
                        filled: true,
                        fillColor: FB_BACKGROUND,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 14.w,
                          vertical: 8.h,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20.r),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10.h),
              const CustomText(
                text: 'View comments',
                fontSize: 13,
                color: FB_TEXT_PRIMARY,
                fontWeight: FontWeight.bold,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    required this.image,
    required this.radius,
    this.onTap,
    this.showEditIndicator = false,
  });

  final ImageProvider? image;
  final double radius;
  final VoidCallback? onTap;
  final bool showEditIndicator;

  Widget _fallback() {
    return CircleAvatar(
      radius: radius,
      backgroundColor: FB_BACKGROUND,
      child: Icon(Icons.person, color: FB_LIGHT_PRIMARY, size: radius),
    );
  }

  @override
  Widget build(BuildContext context) {
    final avatar = Stack(
      clipBehavior: Clip.none,
      children: [
        SizedBox(
          width: radius * 2,
          height: radius * 2,
          child: ClipOval(
            child: image == null
                ? _fallback()
                : Image(
                    image: image!,
                    width: radius * 2,
                    height: radius * 2,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => _fallback(),
                  ),
          ),
        ),
        if (showEditIndicator)
          Positioned(
            bottom: 0,
            right: 0,
            child: CircleAvatar(
              radius: radius * 0.36,
              backgroundColor: FB_DARK_PRIMARY,
              child: Icon(
                Icons.edit,
                size: radius * 0.48,
                color: FB_TEXT_PRIMARY,
              ),
            ),
          ),
      ],
    );

    return onTap == null
        ? avatar
        : GestureDetector(onTap: onTap, child: avatar);
  }
}

class _PostImage extends StatelessWidget {
  const _PostImage(this.path);

  final String? path;

  @override
  Widget build(BuildContext context) {
    final placeholder = Container(
      width: double.infinity,
      height: 220.h,
      color: FB_BACKGROUND,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.image_outlined, size: 60.sp, color: FB_TEXT_COLOR_WHITE),
          SizedBox(height: 8.h),
          Text(
            'Image unavailable',
            style: TextStyle(color: FB_TEXT_COLOR_WHITE, fontSize: 12.sp),
          ),
        ],
      ),
    );

    final provider = imageFrom(path);
    if (provider == null) return placeholder;

    return Image(
      image: provider,
      width: double.infinity,
      height: 220.h,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => placeholder,
    );
  }
}
