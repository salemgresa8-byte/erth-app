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
@JS('erthSpeak')
external bool _speak(String text, String lang, String persona);
@JS('erthPlayAudioB64')
external bool _playAudioB64(String b64);
@JS('erthStopAudio')
external void _stopAudio();
@JS('erthPreloadVoices')
external void _preloadVoices();
@JS('erthIsSpeaking')
external bool _isSpeaking();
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

// ── Guide voice narration (window.erthSpeak → browser speechSynthesis) ──
bool ttsIsSpeaking() => _safe(() => _isSpeaking());

/// Returns true when the browser started speaking. Call from a tap handler
/// so mobile browsers treat the speech as user-initiated.
bool ttsSpeak(String text, {required String lang, required String persona}) =>
    _safe(() => _speak(text, lang, persona));

/// Plays an MP3 (base64-encoded) through the shared audio/speech state, so
/// erthIsSpeaking()/erthStopAudio() work the same as for ttsSpeak.
bool ttsPlayAudioB64(String base64Mp3) => _safe(() => _playAudioB64(base64Mp3));

void ttsStop() {
  try {
    _stopAudio();
  } catch (_) {}
}

/// Asks the browser to load its voice list before the first tap.
void ttsPreload() {
  try {
    _preloadVoices();
  } catch (_) {}
}
