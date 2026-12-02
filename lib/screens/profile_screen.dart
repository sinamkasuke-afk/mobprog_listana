import 'package:flutter/material.dart';

import '../constants.dart';
import '../widgets/content_image.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool following = false;

  static const cover = 'https://picsum.photos/seed/profile_cover/800/400';
  static const avatar = 'assets/images/profile_avatar.png';
  static const photos = [
    'assets/images/ube_latte.jpg',
    'assets/images/mika_cruz.jpeg',
    'assets/images/bombom.jpg',
    cover,
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: NestedScrollView(
        headerSliverBuilder: (context, _) => [
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    const SizedBox(
                      height: 172,
                      width: double.infinity,
                      child: ContentImage(cover),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(left: 16, top: 132),
                      child: Stack(
                        alignment: Alignment.bottomRight,
                        children: [
                          ContentImage(avatar, avatar: true, size: 80),
                          CircleAvatar(
                            radius: 12,
                            child: Icon(Icons.camera_alt, size: 14),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        profileName,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      Text(
                        '${19092+ (following ? 1 : 0)} followers · 96 following',
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children: [
                          CustomButton(
                            buttonName: following ? 'Following' : 'Follow',
                            buttonType: 'filled',
                            onPressed: () =>
                                setState(() => following = !following),
                          ),
                          const CustomButton(
                            buttonName: 'Message',
                            onPressed: null,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
        body: Column(
          children: [
            const TabBar(
              tabs: [
                Tab(text: 'Posts'),
                Tab(text: 'About'),
                Tab(text: 'Photos'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  ListView(
                    key: const PageStorageKey('profile-posts'),
                    padding: EdgeInsets.zero,
                    children: const [
                      PostCard(
                        userName: profileName,
                        postContent: 'blehh',
                        date: 'Today',
                        numLikes: 0,
                        avatarUrl: avatar,
                        hasImage: true,
                        imageUrl: 'assets/images/blehh.png',
                      ),
                      PostCard(
                        userName: profileName,
                        postContent: 'Working on my Tambayan profile today.',
                        date: 'Today',
                        numLikes: 18,
                        avatarUrl: avatar,
                      ),
                      PostCard(
                        userName: profileName,
                        postContent: 'Ube latte break between coding sessions.',
                        date: 'Yesterday',
                        numLikes: 24,
                        avatarUrl: avatar,
                        hasImage: true,
                        imageUrl: 'assets/images/ube_latte.jpg',
                      ),
                    ],
                  ),
                  ListView(
                    key: const PageStorageKey('profile-about'),
                    padding: EdgeInsets.zero,
                    children: const [
                      CustomInfo(
                        name: 'About me',
                        post: profileName,
                        description:
                            'Learning mobile programming with Flutter.',
                        avatarImage: avatar,
                      ),
                      CustomInfo(
                        name: 'Current project',
                        post: appName,
                        description:
                            'A campus feed for posts, photos, and updates.',
                      ),
                    ],
                  ),
                  GridView.count(
                    key: const PageStorageKey('profile-photos'),
                    padding: const EdgeInsets.all(12),
                    crossAxisCount: 2,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    children: [
                      for (final source in photos) ContentImage(source),
                    ],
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
