import 'package:flutter/material.dart';

import 'content_image.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage = '',
    this.seen = true,
    this.onToggle,
  });
  final String name, post, description, avatarImage;
  final bool seen;
  final VoidCallback? onToggle;
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ListTile(
      tileColor: seen
          ? colors.surface
          : colors.primaryContainer.withValues(alpha: 0.32),
      leading: ContentImage(avatarImage, avatar: true),
      title: Text(
        name,
        style: TextStyle(
          fontWeight: seen ? FontWeight.normal : FontWeight.bold,
        ),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(onToggle == null ? post : 'Post: $post'),
          Text(
            description,
            style: const TextStyle(fontStyle: FontStyle.italic),
          ),
        ],
      ),
      trailing: onToggle == null
          ? null
          : PopupMenuButton<bool>(
              icon: const Icon(Icons.more_horiz),
              onSelected: (_) => onToggle?.call(),
              itemBuilder: (_) => [
                PopupMenuItem(
                  value: true,
                  child: Text(seen ? 'Mark as unread' : 'Mark as read'),
                ),
              ],
            ),
    );
  }
}
