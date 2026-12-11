import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';
import 'post_card.dart';

/// Reusable notification row. Tapping it opens DetailScreen, unless
/// [atProfile] is true (used in the Profile About tab, where rows are not links).
/// [avatarUrl] accepts an asset path or an http/https URL. When it is empty or
/// fails to load, [icon] is shown instead.
class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.createdAt,
    this.icon = const Icon(Icons.person, color: FB_LIGHT_PRIMARY),
    this.avatarUrl,
    this.numOfLikes = 0,
    this.atProfile = false,
  });

  final String name;
  final String post;
  final String description;
  final DateTime? createdAt;
  final Widget icon;
  final String? avatarUrl;
  final int numOfLikes;
  final bool atProfile;

  void _openDetail(BuildContext context, String date) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => DetailScreen(
          userName: name,
          postContent: description,
          date: date,
          numOfLikes: numOfLikes,
          profileImageUrl: avatarUrl ?? '',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final date = createdAt == null
        ? ''
        : MaterialLocalizations.of(context).formatMediumDate(createdAt!);

    return InkWell(
      onTap: atProfile ? null : () => _openDetail(context, date),
      child: Padding(
        padding: EdgeInsets.all(15.w),
        child: Row(
          children: [
            _InformationAvatar(imagePath: avatarUrl, icon: icon),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: 20.sp,
                    color: FB_TEXT_PRIMARY,
                    fontWeight: FontWeight.w800,
                  ),
                  CustomText(
                    text: 'Posted: $post',
                    fontSize: 13.sp,
                    color: FB_TEXT_PRIMARY,
                  ),
                  CustomText(
                    text: description,
                    fontSize: 12.sp,
                    color: FB_TEXT_COLOR_WHITE,
                    fontStyle: FontStyle.italic,
                  ),
                  SizedBox(height: 5.h),
                  if (date.isNotEmpty)
                    CustomText(
                      text: date,
                      fontSize: 12.sp,
                      color: FB_TEXT_COLOR_WHITE,
                    ),
                ],
              ),
            ),
            const Spacer(),
            const Icon(Icons.more_horiz, color: FB_TEXT_COLOR_WHITE),
          ],
        ),
      ),
    );
  }
}

class _InformationAvatar extends StatelessWidget {
  const _InformationAvatar({required this.imagePath, required this.icon});

  final String? imagePath;
  final Widget icon;

  @override
  Widget build(BuildContext context) {
    final fallback = CircleAvatar(
      radius: 25.r,
      backgroundColor: FB_BACKGROUND,
      child: icon,
    );

    final provider = imageFrom(imagePath);
    if (provider == null) return fallback;

    return ClipOval(
      child: Image(
        image: provider,
        width: 50.r,
        height: 50.r,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => fallback,
      ),
    );
  }
}
