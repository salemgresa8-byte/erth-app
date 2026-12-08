import 'dart:js_interop';
import 'dart:ui_web' as ui_web;

import 'package:flutter/widgets.dart';

const supportsInlineYouTube = true;

@JS('document.createElement')
external _El _createElement(String tag);

extension type _El(JSObject _) implements JSObject {
  external void setAttribute(String name, String value);
}

final _registered = <String>{};

class YouTubeEmbed extends StatelessWidget {
  final String videoId;
  const YouTubeEmbed({super.key, required this.videoId});

  @override
  Widget build(BuildContext context) {
    final viewType = 'yt-embed-$videoId';
    if (_registered.add(viewType)) {
      ui_web.platformViewRegistry.registerViewFactory(viewType, (int _) {
        final f = _createElement('iframe');
        f.setAttribute('src',
            'https://www.youtube-nocookie.com/embed/$videoId?autoplay=1&rel=0&playsinline=1');
        f.setAttribute('style', 'border:0;width:100%;height:100%;background:#000');
        f.setAttribute('allow',
            'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; fullscreen');
        f.setAttribute('allowfullscreen', 'true');
        f.setAttribute('referrerpolicy', 'strict-origin-when-cross-origin');
        return f;
      });
    }
    return HtmlElementView(viewType: viewType);
  }
}
