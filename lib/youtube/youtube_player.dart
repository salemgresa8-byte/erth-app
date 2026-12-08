import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'youtube_embed_stub.dart' if (dart.library.js_interop) 'youtube_embed_web.dart';

final _idRe = RegExp(r'^[A-Za-z0-9_-]{11}$');

/// Extracts the 11-char video id from watch / youtu.be / shorts / embed / live
/// URLs. Returns null for anything else (e.g. search result pages).
String? youTubeVideoId(String url) {
  final uri = Uri.tryParse(url.trim());
  if (uri == null) return null;
  final host = uri.host.toLowerCase().replaceFirst('www.', '').replaceFirst('m.', '');
  String? id;
  if (host == 'youtu.be') {
    id = uri.pathSegments.isNotEmpty ? uri.pathSegments.first : null;
  } else if (host == 'youtube.com' || host == 'youtube-nocookie.com' || host == 'music.youtube.com') {
    final seg = uri.pathSegments;
    if (seg.isNotEmpty && seg.first == 'watch') {
      id = uri.queryParameters['v'];
    } else if (seg.length >= 2 && const {'shorts', 'embed', 'live', 'v'}.contains(seg.first)) {
      id = seg[1];
    }
  }
  return (id != null && _idRe.hasMatch(id)) ? id : null;
}

/// Plays a YouTube link in an in-app modal when it has a video id (web only),
/// otherwise opens it externally.
Future<void> openYouTube(BuildContext context, String url, {required bool ar, String? title}) async {
  final id = youTubeVideoId(url);
  if (id == null || !supportsInlineYouTube) {
    await _openExternal(context, url, ar);
    return;
  }
  await showDialog<void>(
    context: context,
    barrierColor: Colors.black87,
    builder: (_) => _YouTubeDialog(videoId: id, url: url, ar: ar, title: title),
  );
}

Future<void> _openExternal(BuildContext context, String url, bool ar) async {
  final ok = await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  if (!ok && context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(ar ? 'تعذر فتح الرابط' : 'Could not open the link')));
  }
}

class _YouTubeDialog extends StatelessWidget {
  final String videoId, url;
  final bool ar;
  final String? title;
  const _YouTubeDialog({required this.videoId, required this.url, required this.ar, this.title});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    return Dialog(
      backgroundColor: const Color(0xFF111111),
      insetPadding: EdgeInsets.symmetric(horizontal: w < 600 ? 12 : 40, vertical: 24),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 960),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 6, 4, 6),
            child: Row(children: [
              const Icon(Icons.smart_display, color: Color(0xFFFF3B30), size: 22),
              const SizedBox(width: 8),
              Expanded(
                child: Text(title ?? 'YouTube',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
              ),
              IconButton(
                tooltip: ar ? 'إغلاق' : 'Close',
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.close, color: Colors.white),
              ),
            ]),
          ),
          AspectRatio(aspectRatio: 16 / 9, child: YouTubeEmbed(videoId: videoId)),
          Padding(
            padding: const EdgeInsets.all(6),
            child: TextButton.icon(
              onPressed: () => _openExternal(context, url, ar),
              icon: const Icon(Icons.open_in_new, size: 16, color: Colors.white70),
              label: Text(ar ? 'فتح في يوتيوب' : 'Open in YouTube',
                  style: const TextStyle(color: Colors.white70, fontSize: 13)),
            ),
          ),
        ]),
      ),
    );
  }
}
