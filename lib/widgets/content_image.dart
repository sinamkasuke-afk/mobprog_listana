import 'package:flutter/material.dart';

class ContentImage extends StatelessWidget {
  const ContentImage(
    this.source, {
    super.key,
    this.avatar = false,
    this.size = 40,
  });

  final String? source;
  final bool avatar;
  final double size;

  @override
  Widget build(BuildContext context) {
    final path = source?.trim() ?? '';
    final scheme = Uri.tryParse(path)?.scheme;
    final fallback = ColoredBox(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Center(child: Icon(avatar ? Icons.person : Icons.image_outlined)),
    );
    Widget content = fallback;
    if (path.isNotEmpty) {
      final ImageProvider image = scheme == 'http' || scheme == 'https'
          ? NetworkImage(path)
          : AssetImage(path);
      content = Image(
        image: image,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => fallback,
      );
    }
    if (avatar) {
      return ClipOval(
        child: SizedBox.square(dimension: size, child: content),
      );
    }
    return content;
  }
}
