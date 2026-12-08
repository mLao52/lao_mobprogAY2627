import 'package:flutter/material.dart';

import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  final ImageProvider currentUserAvatar;

  const NewsFeedScreen({
    super.key,
    this.currentUserAvatar = const AssetImage('assets/icons/owl.jpg'),
  });

  @override
  Widget build(BuildContext context) {
    final dateFormatter = MaterialLocalizations.of(context);

    // Post data is kept in this screen. PostCard is the reusable presentation
    // widget, so no separate social_post.dart model is required.
    final posts = <Widget>[
      PostCard(
        userName: 'Cyrus Robles',
        postContent: 'Kamusta',
        numOfLikes: 100,
        date: dateFormatter.formatMediumDate(DateTime(2026, 10, 11)),
        avatarUrl: 'assets/icons/stars.jpg',
        currentUserAvatar: currentUserAvatar,
      ),
      PostCard(
        userName: 'Roben Juanatas',
        postContent: 'Kicking off the holiday season with ICpEP-NCR!',
        numOfLikes: 200,
        date: dateFormatter.formatMediumDate(DateTime(2026, 12, 2)),
        hasImage: true,
        imageUrl: 'assets/images/froggie.jpg',
        avatarUrl: 'assets/icons/owl.jpg',
        currentUserAvatar: currentUserAvatar,
      ),
      PostCard(
        userName: 'Leomary Mijares',
        postContent: 'Ribbit',
        numOfLikes: 999999999,
        date: dateFormatter.formatMediumDate(DateTime(2026, 11, 27)),
        hasImage: true,
        imageUrl: 'assets/images/froggie.jpg',
        avatarUrl: 'assets/images/froggie.jpg',
        currentUserAvatar: currentUserAvatar,
      ),
      PostCard(
        userName: 'RAHHHHH',
        postContent: 'RAHHHHHHHHHHHHHHHHHHHHHHH',
        numOfLikes: 42,
        date: dateFormatter.formatMediumDate(DateTime(2026, 11, 24)),
        hasImage: true,
        avatarUrl: 'assets/icons/owl.jpg',
        currentUserAvatar: currentUserAvatar,
      ),
      PostCard(
        userName: 'Gurt',
        postContent: 'Yo',
        numOfLikes: 42,
        date: dateFormatter.formatMediumDate(DateTime(2026, 11, 24)),
        hasImage: true,
        currentUserAvatar: currentUserAvatar,
      ),
      PostCard(
        userName: 'Bleh',
        postContent: 'Bleh',
        numOfLikes: 42,
        date: dateFormatter.formatMediumDate(DateTime(2026, 11, 24)),
        currentUserAvatar: currentUserAvatar,
      ),
      PostCard(
        userName: 'Mavric Lao',
        postContent: '*paws at u*',
        numOfLikes: 42,
        date: dateFormatter.formatMediumDate(DateTime(2026, 11, 24)),
        hasImage: true,
        imageUrl: 'assets/images/meimei.jpg',
        currentUserAvatar: currentUserAvatar,
      ),
      PostCard(
        userName: 'Leomary Mijares',
        postContent: '*paws at u*',
        numOfLikes: 42,
        date: dateFormatter.formatMediumDate(DateTime(2026, 11, 24)),
        hasImage: true,
        imageUrl: 'assets/images/meimei.jpg',
        currentUserAvatar: currentUserAvatar,
      ),
      PostCard(
        userName: 'The Observable Universe',
        postContent: 'Im expanding yo.',
        numOfLikes: 42,
        date: dateFormatter.formatMediumDate(DateTime(2026, 11, 24)),
        avatarUrl: 'assets/icons/stars.jpg',
        currentUserAvatar: currentUserAvatar,
      ),
      PostCard(
        userName: 'Owl',
        postContent: 'LF cravings.',
        numOfLikes: 42,
        date: dateFormatter.formatMediumDate(DateTime(2026, 11, 24)),
        hasImage: true,
        avatarUrl: 'assets/icons/owl.jpg',
        imageUrl: 'https://picsum.photos/800/500',
        currentUserAvatar: currentUserAvatar,
      ),
      PostCard(
        userName: 'Gragas',
        postContent: 'Bomba.',
        numOfLikes: 42,
        date: dateFormatter.formatMediumDate(DateTime(2026, 11, 24)),
        currentUserAvatar: currentUserAvatar,
      ),
      PostCard(
        userName: 'Balls Community',
        postContent: 'Dribble',
        numOfLikes: 42,
        date: dateFormatter.formatMediumDate(DateTime(2026, 11, 24)),
        currentUserAvatar: currentUserAvatar,
      ),
    ];

    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) => posts[index],
    );
  }
}
