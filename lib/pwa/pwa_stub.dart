// Non-web fallback: installation is a browser feature, so nothing to do.
bool pwaCanInstall() => false;
bool pwaIsStandalone() => false;
bool pwaIsIOS() => false;
bool deviceOnline() => true;
Future<String> pwaInstall() async => 'unavailable';

Future<String> pwaShare(String text) async => 'unavailable';
