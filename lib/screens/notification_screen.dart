import 'package:flutter/material.dart';

import '../constants.dart';
import '../widgets/custom_info.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // CustomInformation now handles asset paths, network URLs, empty values,
    // and image-loading errors. No app_notification.dart model is required.
    final notifications = <CustomInformation>[
      CustomInformation(
        name: 'Test',
        post: 'Post',
        description: 'Description',
        createdAt: DateTime(2026, 11, 24),
        avatarUrl: 'assets/icons/owl.jpg',
      ),
      CustomInformation(
        name: 'Test1',
        post: 'Post1',
        description: 'Description1',
        createdAt: DateTime(2026, 11, 23),
        avatarUrl: '',
      ),
      CustomInformation(
        name: 'Cyrus Robles',
        post: 'Kamusta',
        description: 'Reacted to your post',
        createdAt: DateTime(2026, 11, 22),
        avatarUrl: 'https://picsum.photos/120',
      ),
      CustomInformation(
        name: 'Mavric Lao',
        post: 'Ribbit',
        description: 'Liked your post',
        createdAt: DateTime(2026, 11, 22),
        avatarUrl: 'assets/images/froggie.jpg',
      ),
      CustomInformation(
        name: 'Froggie5',
        post: 'Ribbit',
        description: 'Liked your post',
        createdAt: DateTime(2026, 11, 22),
        avatarUrl: '',
      ),
      CustomInformation(
        name: 'Froggie6',
        post: 'Ribbit',
        description: 'Liked your post',
        createdAt: DateTime(2026, 11, 22),
      ),
      CustomInformation(
        name: 'Froggie7',
        post: 'Ribbit',
        description: 'Liked your post',
        createdAt: DateTime(2026, 11, 22),
        avatarUrl: 'assets/icons/owl.jpg',
      ),
      CustomInformation(
        name: 'Froggie8',
        post: 'Ribbit',
        description: 'Liked your post',
        createdAt: DateTime(2026, 11, 22),
      ),
      CustomInformation(
        name: 'Froggie9',
        post: 'Ribbit',
        description: 'Liked your post',
        createdAt: DateTime(2026, 11, 22),
      ),
      CustomInformation(
        name: 'Froggie10',
        post: 'Ribbit',
        description: 'Liked your post',
        createdAt: DateTime(2026, 11, 22),
      ),
      CustomInformation(
        name: 'Froggie11',
        post: 'Ribbit',
        description: 'Liked your post',
        createdAt: DateTime(2026, 11, 22),
      ),
      CustomInformation(
        name: 'Froggie12',
        post: 'Ribbit',
        description: 'Liked your post',
        createdAt: DateTime(2026, 11, 22),
      ),
      CustomInformation(
        name: 'Froggie13',
        post: 'Ribbit',
        description: 'Liked your post',
        createdAt: DateTime(2026, 11, 22),
      ),
      CustomInformation(
        name: 'Froggie14',
        post: 'Ribbit',
        description: 'Liked your post',
        createdAt: DateTime(2026, 11, 22),
      ),
      CustomInformation(
        name: 'Froggie15',
        post: 'Ribbit',
        description: 'Liked your post',
        createdAt: DateTime(2026, 11, 22),
      ),
      CustomInformation(
        name: 'Froggie16',
        post: 'Ribbit',
        description: 'Liked your post',
        createdAt: DateTime(2026, 11, 22),
      ),
      CustomInformation(
        name: 'Froggie17',
        post: 'Ribbit',
        description: 'Liked your post',
        createdAt: DateTime(2026, 11, 22),
      ),
      CustomInformation(
        name: 'Froggie18',
        post: 'Ribbit',
        description: 'Liked your post',
        createdAt: DateTime(2026, 11, 22),
      ),
      CustomInformation(
        name: 'Froggie19',
        post: 'Ribbit',
        description: 'Liked your post',
        createdAt: DateTime(2026, 11, 22),
      ),
      CustomInformation(
        name: 'Froggie20',
        post: 'Ribbit',
        description: 'Liked your post',
        createdAt: DateTime(2026, 11, 22),
      ),
    ];

    return Scaffold(
      backgroundColor: FB_PRIMARY,
      appBar: AppBar(
        backgroundColor: FB_PRIMARY,
        foregroundColor: FB_TEXT_PRIMARY,
        elevation: 0,
        title: const Text(
          'Notifications',
          style: TextStyle(color: FB_TEXT_PRIMARY, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView.separated(
        itemCount: notifications.length,
        itemBuilder: (context, index) => notifications[index],
        separatorBuilder: (context, index) =>
            const Divider(height: 1, color: FB_SECONDARY),
      ),
    );
  }
}
