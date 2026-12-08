part of '../main.dart';

// ─────────────────────────────── Typography ─────────────────────────────────
// The ONLY place fonts are declared. The whole app uses one Arabic font
// (Tajawal, bundled in pubspec.yaml); the logo is the single exception.
//
// Scale:  display 30 · title 22 · body 15 · caption 12.5 · button 15
// Use the scale helpers below; `appFont` is for rare one-off styles that still
// need the app font (it never takes a family, so no other font can creep in).

const String kFontFamily = 'Tajawal';

/// Ornate classical Arabic face — logo only.
const String kLogoArabicFamily = 'ArefRuqaa';

/// Base style for the app font. Prefer the scale helpers.
TextStyle appFont({
  double? fontSize,
  FontWeight? fontWeight,
  Color? color,
  double? height,
  double? letterSpacing,
  FontStyle? fontStyle,
  List<Shadow>? shadows,
  TextDecoration? decoration,
  Color? decorationColor,
}) =>
    TextStyle(
      fontFamily: kFontFamily,
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
      fontStyle: fontStyle,
      shadows: shadows,
      decoration: decoration,
      decorationColor: decorationColor,
    );

TextStyle displayStyle([double size = 30]) => appFont(
    fontSize: size, fontWeight: FontWeight.w800, height: 1.2, color: inkTitle);

TextStyle titleStyle([double size = 22]) =>
    appFont(fontSize: size, fontWeight: FontWeight.w700, color: inkTitle);

TextStyle bodyStyle([double size = 15]) =>
    appFont(fontSize: size, fontWeight: FontWeight.w500, color: inkBody);

TextStyle captionStyle([double size = 12.5]) =>
    appFont(fontSize: size, fontWeight: FontWeight.w400, color: inkMuted);

TextStyle buttonStyle([double size = 15]) =>
    appFont(fontSize: size, fontWeight: FontWeight.w700);

/// Codes and chemical formulas: app font with tabular figures, gold ink.
TextStyle monoStyle([double size = 11.5]) => appFont(
        fontSize: size,
        fontWeight: FontWeight.w500,
        color: gLight ? const Color(0xFF8B6A12) : kMono)
    .copyWith(fontFeatures: const [FontFeature.tabularFigures()]);

// ── Logo (the only non-app fonts) ──

/// Latin "ERT" wordmark.
TextStyle logoLatinStyle(double size) => GoogleFonts.cinzel(
    fontSize: size, fontWeight: FontWeight.w700, letterSpacing: size * 0.18);

/// Arabic "إرث" beside the wordmark.
TextStyle logoArabicStyle(double size) => TextStyle(
    fontFamily: kLogoArabicFamily,
    fontSize: size,
    fontWeight: FontWeight.w700,
    height: 1.0);

/// Warm the logo's network font before the first frame (app fonts are bundled).
Future<void> preloadLogoFonts() async {
  GoogleFonts.cinzel(fontWeight: FontWeight.w700);
  await GoogleFonts.pendingFonts();
}
