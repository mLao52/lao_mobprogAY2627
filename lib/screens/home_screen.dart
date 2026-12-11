import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

import '../constants.dart';
import '../widgets/post_card.dart';
import 'newsfeed_screen.dart';
import 'profile_screen.dart';

class _NavItem {
  const _NavItem(this.icon, this.label, [this.route]);

  final IconData icon;
  final String label;
  final String? route;
}

const _navItems = <_NavItem>[
  _NavItem(Icons.home, 'Home'),
  _NavItem(Icons.people, 'Friends'),
  _NavItem(Icons.person, 'Profile'),
  _NavItem(Icons.notifications, 'Notifications', '/notifications'),
  _NavItem(Icons.menu, 'Menu'),
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  File? _avatarFile;
  final ImagePicker _picker = ImagePicker();

  ImageProvider get _avatarImage {
    final file = _avatarFile;

    return file == null ? const AssetImage(DEFAULT_AVATAR) : FileImage(file);
  }

  Future<void> _changeAvatar() async {
    try {
      final picked = await _picker.pickImage(source: ImageSource.gallery);

      if (!mounted || picked == null) {
        return;
      }

      setState(() {
        _avatarFile = File(picked.path);
      });
    } on PlatformException catch (error) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Could not select a profile photo: '
            '${error.message ?? error.code}',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FB_PRIMARY,
      appBar: _selectedIndex == 2
          ? null
          : AppBar(
              backgroundColor: FB_PRIMARY,
              elevation: 0,
              title: Text(
                _selectedIndex == 0
                    ? APP_NAME
                    : _navItems[_selectedIndex].label,
                style: TextStyle(
                  color: FB_TEXT_PRIMARY,
                  fontSize: _selectedIndex == 0 ? 30 : 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              actions: [Icons.add_circle, Icons.search, Icons.message]
                  .map(
                    (icon) => IconButton(
                      onPressed: () {},
                      icon: Icon(icon, color: FB_DARK_PRIMARY),
                    ),
                  )
                  .toList(),
            ),

      body: switch (_selectedIndex) {
        0 => _feed(),
        2 => const ProfileScreen(),
        _ => Center(
          child: Text(
            _navItems[_selectedIndex].label,
            style: const TextStyle(color: FB_TEXT_PRIMARY),
          ),
        ),
      },

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: FB_PRIMARY,
        currentIndex: _selectedIndex,
        selectedItemColor: FB_LIGHT_PRIMARY,
        unselectedItemColor: FB_TEXT_COLOR_WHITE,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          final route = _navItems[index].route;

          if (route != null) {
            Navigator.pushNamed(context, route);
          } else {
            setState(() {
              _selectedIndex = index;
            });
          }
        },
        items: _navItems
            .map(
              (item) => BottomNavigationBarItem(
                icon: Icon(item.icon),
                label: item.label,
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _feed() {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          child: Row(
            children: [
              ProfileAvatar(
                image: _avatarImage,
                radius: 22.r,
                onTap: _changeAvatar,
                showEditIndicator: true,
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 15.w,
                    vertical: 10.h,
                  ),
                  decoration: BoxDecoration(
                    color: FB_BACKGROUND,
                    borderRadius: BorderRadius.circular(25.r),
                  ),
                  child: const Text(
                    "What's on your mind?",
                    style: TextStyle(color: FB_TEXT_PRIMARY),
                  ),
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.photo_library, color: FB_DARK_PRIMARY),
              ),
            ],
          ),
        ),
        const Divider(height: 1, color: FB_SECONDARY),
        Expanded(child: NewsFeedScreen(currentUserAvatar: _avatarImage)),
      ],
    );
  }
}
