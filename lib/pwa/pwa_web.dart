import 'dart:js_interop';

@JS('erthCanInstall')
external bool _canInstall();
@JS('erthIsStandalone')
external bool _isStandalone();
@JS('erthIsIOS')
external bool _isIOS();
@JS('navigator.onLine')
external bool get _onLine;
@JS('erthInstall')
external JSPromise<JSString> _install();
@JS('ertShare')
external JSPromise<JSString> _share(String text);

bool _safe(bool Function() f) {
  try {
    return f();
  } catch (_) {
    return false;
  }
}

bool pwaCanInstall() => _safe(() => _canInstall());
bool pwaIsStandalone() => _safe(() => _isStandalone());
bool pwaIsIOS() => _safe(() => _isIOS());

/// Browser connectivity (true when unknown).
bool deviceOnline() {
  try {
    return _onLine;
  } catch (_) {
    return true;
  }
}

/// Returns "accepted", "dismissed" or "unavailable".
Future<String> pwaInstall() async {
  try {
    return (await _install().toDart).toDart;
  } catch (_) {
    return 'unavailable';
  }
}

/// Opens the native share sheet. Returns "shared", "aborted" or "unavailable".
Future<String> pwaShare(String text) async {
  try {
    return (await _share(text).toDart).toDart;
  } catch (_) {
    return 'unavailable';
  }
}
