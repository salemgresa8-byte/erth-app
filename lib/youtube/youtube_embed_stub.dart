import 'package:flutter/widgets.dart';

const supportsInlineYouTube = false;

class YouTubeEmbed extends StatelessWidget {
  final String videoId;
  const YouTubeEmbed({super.key, required this.videoId});

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
