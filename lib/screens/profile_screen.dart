import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/post_card.dart';

/// Profile page for the Lab Activity 3A enhancements.
/// Change the constructor defaults below to personalize the profile.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({
    super.key,
    this.profileName = 'Mavric Lao',
    this.profileBio = 'MIAUUUUUUU',
    this.followerCount = 5,
    this.followingCount = 67,
    this.coverImageUrl = 'assets/images/froggie.jpg',
    this.profileImageUrl = 'assets/images/mav.jpg',
    this.photoUrls = const [
      'assets/images/froggie.jpg',
      'assets/images/meimei.jpg',
      'assets/icons/owl.jpg',
      'assets/images/froggie.jpg',
      'assets/images/meimei.jpg',
      'assets/icons/stars.jpg',
      'assets/images/mav.jpg',
    ],
  });

  final String profileName;
  final String profileBio;
  final int followerCount;
  final int followingCount;
  final String? coverImageUrl;
  final String? profileImageUrl;
  final List<String> photoUrls;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late int _followers;
  bool _isFollowing = false;

  @override
  void initState() {
    super.initState();
    _followers = widget.followerCount;
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: FB_PRIMARY,
        appBar: AppBar(
          backgroundColor: FB_PRIMARY,
          foregroundColor: FB_TEXT_PRIMARY,
          elevation: 0,
          automaticallyImplyLeading: false,
          title: Text(
            widget.profileName,
            style: const TextStyle(
              color: FB_TEXT_PRIMARY,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        body: Column(
          children: [
            _buildProfileHeader(),
            const TabBar(
              labelColor: FB_LIGHT_PRIMARY,
              unselectedLabelColor: FB_TEXT_COLOR_WHITE,
              indicatorColor: FB_LIGHT_PRIMARY,
              dividerColor: FB_BACKGROUND,
              tabs: [
                Tab(text: 'Posts'),
                Tab(text: 'About'),
                Tab(text: 'Photos'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _buildPostsTab(),
                  _buildAboutTab(),
                  _buildPhotosTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    final profileAvatar = imageFrom(widget.profileImageUrl);
    final coverImage = imageFrom(widget.coverImageUrl);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 165.h,
          width: double.infinity,
          child: coverImage == null
              ? _coverFallback()
              : Image(
                  image: coverImage,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      _coverFallback(),
                ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Transform.translate(
                offset: Offset(0, -28.h),
                child: Container(
                  padding: EdgeInsets.all(3.r),
                  decoration: const BoxDecoration(
                    color: FB_PRIMARY,
                    shape: BoxShape.circle,
                  ),
                  child: ProfileAvatar(
                    image: profileAvatar,
                    radius: 42.r,
                    showEditIndicator: true,
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(bottom: 8.h),
                  child: Text(
                    widget.profileName,
                    style: TextStyle(
                      color: FB_TEXT_PRIMARY,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.profileBio,
                style: TextStyle(fontSize: 13.sp, color: FB_TEXT_PRIMARY),
              ),
              SizedBox(height: 10.h),
              Row(
                children: [
                  _countLabel(_followers, 'Followers'),
                  SizedBox(width: 18.w),
                  _countLabel(widget.followingCount, 'Following'),
                ],
              ),
              SizedBox(height: 12.h),
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      buttonName: _isFollowing ? 'Following' : 'Follow',
                      buttonType: 'elevated',
                      fontColor: FB_TEXT_PRIMARY,
                      outlineColor: FB_DARK_PRIMARY,
                      onPressed: _toggleFollow,
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: CustomButton(
                      buttonName: 'Message',
                      buttonType: 'outlined',
                      fontColor: FB_TEXT_PRIMARY,
                      outlineColor: FB_TEXT_COLOR_WHITE,
                      onPressed: _showMessageNotice,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
            ],
          ),
        ),
      ],
    );
  }

  Widget _coverFallback() {
    return Container(
      color: FB_BACKGROUND,
      alignment: Alignment.center,
      child: Icon(
        Icons.image_outlined,
        size: 48.sp,
        color: FB_TEXT_COLOR_WHITE,
      ),
    );
  }

  Widget _countLabel(int count, String label) {
    return RichText(
      text: TextSpan(
        style: TextStyle(fontSize: 13.sp, color: FB_TEXT_PRIMARY),
        children: [
          TextSpan(
            text: '${_formatCount(count)} ',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          TextSpan(text: label),
        ],
      ),
    );
  }

  String _formatCount(int count) {
    if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(1)}M';
    }
    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(count % 1000 == 0 ? 0 : 1)}K';
    }
    return count.toString();
  }

  void _toggleFollow() {
    setState(() {
      _isFollowing = !_isFollowing;
      _followers += _isFollowing ? 1 : -1;
    });
  }

  void _showMessageNotice() {
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Message button tapped.')));
  }

  Widget _buildPostsTab() {
    final dateFormatter = MaterialLocalizations.of(context);
    final avatarPath = widget.profileImageUrl;
    final currentAvatar =
        imageFrom(avatarPath) ?? const AssetImage('assets/images/mav.jpg');

    // Profile posts reuse the same PostCard used by NewsFeedScreen.
    return ListView(
      padding: EdgeInsets.only(top: 4.h, bottom: 12.h),
      children: [
        PostCard(
          userName: widget.profileName,
          postContent: 'I love Leomary "Mary" Velasco Mijares, INF240-MAA.',
          numOfLikes: 100,
          date: dateFormatter.formatMediumDate(DateTime(2026, 11, 24)),
          avatarUrl: avatarPath,
          currentUserAvatar: currentAvatar,
        ),
        PostCard(
          userName: widget.profileName,
          postContent: 'Ribbit.',
          numOfLikes: 42,
          date: dateFormatter.formatMediumDate(DateTime(2026, 11, 27)),
          hasImage: true,
          imageUrl: widget.photoUrls.isNotEmpty ? widget.photoUrls.first : null,
          avatarUrl: avatarPath,
          currentUserAvatar: currentAvatar,
        ),
      ],
    );
  }

  Widget _buildAboutTab() {
    return ListView(
      padding: EdgeInsets.all(16.w),
      children: [
        Text(
          'About',
          style: TextStyle(
            color: FB_TEXT_PRIMARY,
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8.h),
        CustomInformation(
          name: 'About me',
          post: widget.profileBio,
          description: 'A little introduction',
          atProfile: true,
          icon: const Icon(
            Icons.person_outline,
            size: 36,
            color: FB_TEXT_COLOR_WHITE,
          ),
        ),
        const Divider(color: FB_BACKGROUND),
        CustomInformation(
          name: 'Studying',
          post: 'College student',
          description: 'Learning and building with Flutter',
          atProfile: true,
          icon: const Icon(
            Icons.school_outlined,
            size: 36,
            color: FB_TEXT_COLOR_WHITE,
          ),
        ),
        const Divider(color: FB_BACKGROUND),
        CustomInformation(
          name: 'Interests',
          post: 'Technology, mobile apps, and photography',
          description: 'Things I enjoy',
          atProfile: true,
          icon: const Icon(
            Icons.favorite_border,
            size: 36,
            color: FB_TEXT_COLOR_WHITE,
          ),
        ),
        const Divider(color: FB_BACKGROUND),
        CustomInformation(
          name: 'Location',
          post: 'Philippines',
          description: 'Based in',
          atProfile: true,
          icon: const Icon(
            Icons.location_on_outlined,
            size: 36,
            color: FB_TEXT_COLOR_WHITE,
          ),
        ),
      ],
    );
  }

  Widget _buildPhotosTab() {
    if (widget.photoUrls.isEmpty) {
      return Center(
        child: Text(
          'No photos yet',
          style: TextStyle(color: FB_TEXT_COLOR_WHITE, fontSize: 14.sp),
        ),
      );
    }

    return GridView.builder(
      padding: EdgeInsets.all(8.w),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 5.w,
        mainAxisSpacing: 5.w,
      ),
      itemCount: widget.photoUrls.length,
      itemBuilder: (context, index) {
        final provider = imageFrom(widget.photoUrls[index]);
        return ClipRRect(
          borderRadius: BorderRadius.circular(6.r),
          child: provider == null
              ? _photoFallback()
              : Image(
                  image: provider,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      _photoFallback(),
                ),
        );
      },
    );
  }

  Widget _photoFallback() {
    return Container(
      color: FB_BACKGROUND,
      alignment: Alignment.center,
      child: const Icon(
        Icons.image_not_supported_outlined,
        color: FB_TEXT_COLOR_WHITE,
      ),
    );
  }
}
