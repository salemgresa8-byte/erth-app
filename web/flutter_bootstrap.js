{{flutter_js}}
{{flutter_build_config}}

// No service worker: Flutter's SW is deprecated and kept serving stale/broken
// cached builds after deploys. index.html also unregisters any old one.
// Cache-busting: hosts may let browsers keep JS for hours. index.html is
// always revalidated and carries the build id (stamped by tool/stamp_build.sh),
// so every release loads fresh code.
for (const b of (_flutter.buildConfig && _flutter.buildConfig.builds) || []) {
  if (b.mainJsPath) b.mainJsPath += '?v=__ERT_BUILD__';
}
_flutter.loader.load();
