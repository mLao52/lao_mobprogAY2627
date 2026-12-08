import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';

/// Reusable information row used by the Notifications screen and other screens.
/// [avatarUrl] accepts an asset path or an http/https URL. An empty or failed
/// image displays a person icon instead of leaving a broken image on screen.
class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.createdAt,
    this.icon,
    this.avatarUrl,
  });

  final String name;
  final String post;
  final String description;
  final DateTime? createdAt;
  final Widget? icon;
  final String? avatarUrl;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(15.w),
      child: Row(
        children: [
          icon ?? _InformationAvatar(imagePath: avatarUrl),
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
                CustomText(text: post, fontSize: 13.sp, color: FB_TEXT_PRIMARY),
                CustomText(
                  text: description,
                  fontSize: 12.sp,
                  color: FB_TEXT_COLOR_WHITE,
                  fontStyle: FontStyle.italic,
                ),
                if (createdAt != null)
                  CustomText(
                    text: MaterialLocalizations.of(context)
                        .formatMediumDate(createdAt!),
                    fontSize: 12.sp,
                    color: FB_TEXT_COLOR_WHITE,
                  ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz, color: FB_TEXT_COLOR_WHITE),
        ],
      ),
    );
  }
}

class _InformationAvatar extends StatelessWidget {
  const _InformationAvatar({this.imagePath});

  final String? imagePath;

  @override
  Widget build(BuildContext context) {
    final path = imagePath?.trim() ?? '';
    final fallback = CircleAvatar(
      radius: 25.r,
      backgroundColor: FB_BACKGROUND,
      child: Icon(Icons.person, size: 28.sp, color: FB_LIGHT_PRIMARY),
    );

    if (path.isEmpty) return fallback;

    final uri = Uri.tryParse(path);
    final isNetworkImage =
        uri != null &&
        (uri.scheme.toLowerCase() == 'http' ||
            uri.scheme.toLowerCase() == 'https');
    final ImageProvider provider;
    if (isNetworkImage) {
      provider = NetworkImage(path);
    } else {
      provider = AssetImage(path);
    }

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
