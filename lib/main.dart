import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import 'data/daily_heritage.dart';
import 'pwa/pwa.dart';
import 'youtube/youtube_player.dart';

part 'admin.dart';
part 'guides.dart';
part 'i18n.dart';
part 'heritage_photos.dart';
part 'heritage_stories.dart';
part 'legal.dart';
part 'spotlight.dart';
part 'forum.dart';
part 'wisdom.dart';
part 'heritage_catalog.dart';
part 'theme/typography.dart';
part 'discovery.dart';
part 'scanner_ai.dart';
part 'heritage_narratives.dart';
part 'photo_credits.dart';
part 'guide_grounding.dart';

// ─────────────────────────────────────────────────────────────────────────────
// ERT — Libyan heritage platform. Single file, no router.
// Every network call is wrapped: the UI always works with local data.
// ─────────────────────────────────────────────────────────────────────────────

// Supabase project settings come from the build, never from source:
//   flutter run/build --dart-define-from-file=.env.local
// (.env.local is gitignored; see .env.example). Without them the app runs
// on its local data, offline.
const _supabaseUrl = String.fromEnvironment('SUPABASE_URL');
const _supabaseKey = String.fromEnvironment('SUPABASE_PUBLISHABLE_KEY');
const bool kBackendConfigured = _supabaseUrl != '' && _supabaseKey != '';

// AI calls go through Supabase Edge Functions (`chat`, `diagnose`), which
// hold the model key server-side. No AI key is compiled into the app.
String _fnUrl(String name) => '$_supabaseUrl/functions/v1/$name';
// Publishable keys are not JWTs: functions are deployed with --no-verify-jwt
// and identify the project via the apikey header.
Map<String, String> get _fnHeaders => {
      'apikey': _supabaseKey,
      'Content-Type': 'application/json',
    };

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // iOS Safari kills the tab (Jetsam) when decoded images pile up; keep the
  // decoded-image cache small and bounded.
  PaintingBinding.instance.imageCache
    ..maximumSize = 60
    ..maximumSizeBytes = 40 << 20;
  final state = AppState();
  // Local prefs (localStorage on web) are near-instant; bound them anyway so
  // broken or blocked storage can never hold back the first frame.
  // Arabic fonts load in parallel: they ship as local assets, and the splash
  // stays up until they are ready (max 1.5s) so frame 1 shows no ☒ tofu boxes.
  await Future.wait([
    state.loadPrefs().timeout(const Duration(milliseconds: 700)).catchError(
        (Object e) => debugPrint('[ERTH] prefs timed out, using defaults: $e')),
    _preloadFonts(),
  ]);
  runApp(ErthApp(state: state));
  // The backend connects in the background; every network call already
  // checks for a missing client and falls back to local data.
  unawaited(_initBackend());
}

/// App fonts are bundled; only the logo's network font needs warming (bounded).
Future<void> _preloadFonts() async {
  try {
    await preloadLogoFonts().timeout(const Duration(milliseconds: 1500));
  } catch (e) {
    debugPrint('[ERTH] font preload incomplete: $e');
  }
}

Future<void> _initBackend() async {
  if (!kBackendConfigured) {
    debugPrint('[ERTH] SUPABASE_URL / SUPABASE_PUBLISHABLE_KEY not set: offline mode');
    return;
  }
  try {
    await Supabase.initialize(url: _supabaseUrl, publishableKey: _supabaseKey)
        .timeout(const Duration(seconds: 8));
  } catch (e) {
    debugPrint('[ERTH] Supabase init failed, running offline: $e');
  }
}

// ─────────────────────────────── Palette ────────────────────────────────────

// Premium dark-heritage tokens (from the "ERT — Premium UI Redesign" spec).
const kWine = Color(0xFF1E0709);
const kObsidian = Color(0xFF100304);
const kMaroon = Color(0xFF240B0E);
const kGold = Color(0xFFC59B27);
const kGoldLight = Color(0xFFDFB85C);
const kGoldPale = Color(0xFFFAF2DC);
const kRed = Color(0xFF8B261D);
const kRedDeep = Color(0xFF6E1C15);
const kBeige = Color(0xFFE6D7C3);
const kMuted = Color(0xFFA89885);
const kMono = Color(0xFFE8C766);

// -- Theme mode -- Set by ErthApp on every rebuild; the getters below switch
// between the premium dark palette and the "Glossy Beige" light palette.
bool gLight = false;

Color get inkTitle => gLight ? const Color(0xFF2B0805) : Colors.white;
Color get inkBody => gLight ? const Color(0xFF59130D) : kBeige;
Color get inkMuted => gLight ? const Color(0xFF6E5034) : kMuted;
Color get inkGold => gLight ? const Color(0xFF9C7412) : kGoldLight;
Color get surfaceColor => gLight ? const Color(0xFFF4ECE1) : kMaroon;
Color get fieldFill => gLight ? const Color(0xE6FFFFFF) : const Color(0xFF170609);
Color get heroTop => gLight ? const Color(0xFFFFFFFF) : const Color(0xFF4A1218);

class Pal {
  final Color bg, card, primary, accent, text, text2, line;
  const Pal(this.bg, this.card, this.primary, this.accent, this.text, this.text2,
      this.line);

  static const dark = Pal(kObsidian, kMaroon, kRed, kGold, kBeige, kMuted,
      Color(0x4DC59B27));
  static const light = Pal(Color(0xFFFAF7F2), Color(0xFFF4ECE1), kRed,
      Color(0xFFB08A1E), Color(0xFF59130D), Color(0xFF6E5034), Color(0x66C59B27));

  static Pal of(BuildContext c) => gLight ? light : dark;
}

const kGoldGradient = LinearGradient(
  begin: AlignmentDirectional.topStart,
  end: AlignmentDirectional.bottomEnd,
  colors: [kGoldLight, kGold],
);
const kRedGradient = LinearGradient(
  begin: AlignmentDirectional.topStart,
  end: AlignmentDirectional.bottomEnd,
  colors: [kRed, kRedDeep],
);

/// Full-screen wine → obsidian backdrop with a soft radial glow at the top.
class HeritageBackdrop extends StatelessWidget {
  final Widget child;
  const HeritageBackdrop({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: gLight
              ? const [Color(0xFFFAF7F2), Color(0xFFF4ECE1), Color(0xFFE6D7C3)]
              : const [kWine, kObsidian],
        ),
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: const Alignment(0, -1.1),
            radius: 1.1,
            colors: gLight
                // Top-centre white-gold sheen.
                ? const [Color(0xD9FFFFFF), Color(0x00FAF7F2)]
                : const [Color(0x553A0D12), Color(0x00100304)],
          ),
        ),
        child: child,
      ),
    );
  }
}

ThemeData buildTheme() {
  final light = gLight;
  final p = light ? Pal.light : Pal.dark;
  final brightness = light ? Brightness.light : Brightness.dark;
  final base = ThemeData(
      brightness: brightness, useMaterial3: true, fontFamily: kFontFamily);
  OutlineInputBorder ib(Color c, [double w = 1]) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: c, width: w));
  return base.copyWith(
    colorScheme: ColorScheme.fromSeed(seedColor: kRed, brightness: brightness)
        .copyWith(
      primary: kRed,
      onPrimary: light ? Colors.white : kBeige,
      secondary: kGold,
      onSecondary: kWine,
      secondaryContainer: kRed,
      onSecondaryContainer: light ? Colors.white : kBeige,
      surface: surfaceColor,
      onSurface: inkBody,
      outline: p.line,
      outlineVariant: p.line,
    ),
    scaffoldBackgroundColor: Colors.transparent,
    canvasColor: surfaceColor,
    dividerColor: p.line,
    textTheme: base.textTheme.apply(
        fontFamily: kFontFamily, bodyColor: inkBody, displayColor: inkTitle),
    iconTheme: IconThemeData(color: inkBody),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      foregroundColor: inkBody,
      elevation: 0,
      scrolledUnderElevation: 0,
      titleTextStyle: titleStyle(18),
    ),
    navigationBarTheme: NavigationBarThemeData(
      // Light: translucent glossy cream (blurred behind by the shells).
      backgroundColor: light ? const Color(0xD9FAF7F2) : const Color(0xFF140406),
      surfaceTintColor: Colors.transparent,
      indicatorColor: light ? const Color(0x1FC59B27) : Colors.transparent,
      height: 70,
      iconTheme: WidgetStateProperty.resolveWith((st) => IconThemeData(
          color: st.contains(WidgetState.selected)
              ? (light ? kRed : kGoldLight)
              : inkMuted,
          size: 24)),
      labelTextStyle: WidgetStateProperty.resolveWith((st) => appFont(
          fontSize: 12,
          fontWeight:
              st.contains(WidgetState.selected) ? FontWeight.w700 : FontWeight.w400,
          color: st.contains(WidgetState.selected)
              ? (light ? const Color(0xFF9C7412) : kGoldLight)
              : inkMuted)),
    ),
    cardColor: surfaceColor,
    chipTheme: base.chipTheme.copyWith(
      backgroundColor: light ? const Color(0xFFFFFBF4) : kMaroon,
      side: BorderSide(color: p.line),
      labelStyle: bodyStyle(13),
      shape: const StadiumBorder(),
    ),
    bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: light ? const Color(0xFFFAF7F2) : kWine),
    dialogTheme: DialogThemeData(
        backgroundColor: light ? const Color(0xFFFAF7F2) : kMaroon),
    popupMenuTheme:
        PopupMenuThemeData(color: light ? const Color(0xFFFFFBF4) : kMaroon),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: fieldFill,
      hintStyle: captionStyle(14),
      labelStyle: captionStyle(14),
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      border: ib(p.line),
      enabledBorder: ib(light ? const Color(0x99C59B27) : p.line),
      focusedBorder: ib(light ? kGold : kGoldLight, 1.4),
    ),
    textSelectionTheme: TextSelectionThemeData(
        cursorColor: light ? const Color(0xFF2B0805) : kGoldLight),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: kRed,
        foregroundColor: light ? Colors.white : kBeige,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle: appFont(fontWeight: FontWeight.w700),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: light ? const Color(0xFF59130D) : kBeige,
        side: BorderSide(color: light ? const Color(0x99C59B27) : p.line),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle: appFont(fontWeight: FontWeight.w600),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: light ? kRed : kGoldLight),
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        side: WidgetStatePropertyAll(BorderSide(color: p.line)),
        backgroundColor: WidgetStateProperty.resolveWith(
            (st) => st.contains(WidgetState.selected) ? kRed : fieldFill),
        foregroundColor: WidgetStateProperty.resolveWith((st) =>
            st.contains(WidgetState.selected)
                ? (light ? Colors.white : kBeige)
                : inkMuted),
      ),
    ),
    switchTheme: light
        ? SwitchThemeData(
            thumbColor: WidgetStateProperty.resolveWith((st) =>
                st.contains(WidgetState.selected) ? Colors.white : kGold),
            trackColor: WidgetStateProperty.resolveWith((st) =>
                st.contains(WidgetState.selected) ? kRed : const Color(0x33C59B27)),
          )
        : null,
    snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
  );
}

// ─────────────────────────── Premium primitives ─────────────────────────────

/// Metallic gold CTA (dark text) or terracotta red secondary button.
class GoldButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final double height;
  final bool red;
  final Widget? child;
  const GoldButton(
      {super.key,
      required this.label,
      this.icon,
      this.onPressed,
      this.height = 54,
      this.red = false,
      this.child});

  @override
  Widget build(BuildContext context) {
    final fg = red ? kBeige : kWine;
    return Opacity(
      opacity: onPressed == null ? 0.55 : 1,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          gradient: red ? kRedGradient : kGoldGradient,
          borderRadius: BorderRadius.circular(16),
          border: red ? Border.all(color: kGold.withValues(alpha: 0.6)) : null,
          boxShadow: [
            BoxShadow(
                color: (red ? kRed : kGold).withValues(alpha: 0.22),
                blurRadius: 8,
                offset: const Offset(0, 4)),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: onPressed,
            child: Center(
              child: child ??
                  Row(mainAxisSize: MainAxisSize.min, children: [
                    if (icon != null) ...[
                      Icon(icon, size: 20, color: fg),
                      const SizedBox(width: 8),
                    ],
                    Text(label,
                        style: appFont(
                            fontSize: 16, fontWeight: FontWeight.w700, color: fg)),
                  ]),
            ),
          ),
        ),
      ),
    );
  }
}

/// Dark glass button with a thin antique-gold outline.
class GlassButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final double height;
  final bool pill;
  const GlassButton(
      {super.key,
      required this.label,
      this.icon,
      this.onPressed,
      this.height = 54,
      this.pill = false});

  @override
  Widget build(BuildContext context) {
    final r = BorderRadius.circular(pill ? 40 : 16);
    return Opacity(
      opacity: onPressed == null ? 0.55 : 1,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: gLight ? 0.7 : 0.03),
          borderRadius: r,
          border: Border.all(color: kGold.withValues(alpha: 0.4)),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: r,
            onTap: onPressed,
            child: Center(
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                if (icon != null) ...[
                  Icon(icon, size: 19, color: inkGold),
                  const SizedBox(width: 8),
                ],
                Text(label,
                    style: appFont(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: inkGold)),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}

/// Outline pill badge. [mono] uses JetBrains Mono for chemical formulas.
class Pill extends StatelessWidget {
  final String text;
  final Color border, textColor;
  final Color? fill;
  final bool mono;
  final IconData? icon;
  const Pill(this.text,
      {super.key,
      this.border = kGold,
      this.textColor = kGoldLight,
      this.fill,
      this.mono = false,
      this.icon});

  const Pill.unesco(this.text, {super.key})
      : border = kGold,
        textColor = kGoldLight,
        fill = const Color(0xCC1E0709),
        mono = false,
        icon = null;

  const Pill.damage(this.text, {super.key})
      : border = const Color(0xFFD9574A),
        textColor = const Color(0xFFF08A7E),
        fill = const Color(0x332A0508),
        mono = false,
        icon = null;

  const Pill.formula(this.text, {super.key})
      : border = const Color(0x99B08D57),
        textColor = kMono,
        fill = null,
        mono = true,
        icon = null;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: border, width: 1.1),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        if (icon != null) ...[
          Icon(icon, size: 13, color: textColor),
          const SizedBox(width: 5),
        ],
        Flexible(
          child: Text(text,
              style: mono
                  ? monoStyle(12).copyWith(color: textColor)
                  : appFont(
                      fontSize: 12, fontWeight: FontWeight.w600, color: textColor)),
        ),
      ]),
    );
  }
}

/// Statistic number in the app font with a pale-gold gradient fill.
class GoldNumber extends StatelessWidget {
  final String value;
  final double size;
  const GoldNumber(this.value, {super.key, this.size = 34});

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (r) => LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: gLight ? const [kRed, kGold] : const [kGoldPale, kGoldLight],
      ).createShader(r),
      child: Text(value,
          style: appFont(
              fontSize: size, fontWeight: FontWeight.w700, height: 1.1)),
    );
  }
}

/// Calligraphic red-gradient text with a warm glow (names, wordmark).
class Calligraphy extends StatelessWidget {
  final String text;
  final double size;
  const Calligraphy(this.text, {super.key, this.size = 30});

  @override
  Widget build(BuildContext context) {
    final style = displayStyle(size).copyWith(height: 1.15);
    return Stack(children: [
      // Warm glow underneath.
      Text(text,
          style: style.copyWith(
              color: Colors.transparent,
              shadows: [
                Shadow(
                    color: const Color(0xFFE53935).withValues(alpha: 0.45),
                    blurRadius: size * 0.45),
              ])),
      ShaderMask(
        blendMode: BlendMode.srcIn,
        shaderCallback: (r) => const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFE53935), kRed],
        ).createShader(r),
        child: Text(text, style: style),
      ),
    ]);
  }
}

/// Premium dark card surface with a thin antique-gold border.
BoxDecoration cardDeco({double radius = 22, double borderAlpha = 0.3}) => gLight
    // Glossy beige: pearl gradient, gold hairline, warm soft elevation.
    ? BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFFFFF), Color(0xFFF4ECE1), Color(0xFFEFE6D7)],
        ),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: const Color(0x66C59B27), width: 1.2),
        boxShadow: const [
          BoxShadow(
              color: Color(0x1859130D), blurRadius: 24, offset: Offset(0, 10)),
          // Inner-top highlight.
          BoxShadow(color: Color(0xB3FFFFFF), offset: Offset(0, -1)),
        ],
      )
    : BoxDecoration(
        color: kMaroon.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: kGold.withValues(alpha: borderAlpha)),
      );

// ─────────────────────────────── Logo ───────────────────────────────────────

/// Vector version of the golden arch emblem (no box, blends with dark bg).
class _ArchEmblemPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.045
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [kGoldPale, kGoldLight, kGold],
        stops: [0, 0.45, 1],
      ).createShader(Offset.zero & size);

    // Entablature (slightly flared slab).
    canvas.drawPath(
        Path()
          ..moveTo(w * 0.06, h * 0.08)
          ..lineTo(w * 0.94, h * 0.08)
          ..lineTo(w * 0.88, h * 0.18)
          ..lineTo(w * 0.12, h * 0.18)
          ..close(),
        paint);
    // Two columns with flared capitals and bases.
    for (final dir in [1.0, -1.0]) {
      double x(double v) => dir > 0 ? w * v : w * (1 - v);
      canvas.drawPath(
          Path()
            ..moveTo(x(0.10), h * 0.25)
            ..quadraticBezierTo(x(0.16), h * 0.24, x(0.16), h * 0.32)
            ..lineTo(x(0.16), h * 0.84)
            ..quadraticBezierTo(x(0.16), h * 0.90, x(0.08), h * 0.92)
            ..lineTo(x(0.30), h * 0.92)
            ..quadraticBezierTo(x(0.24), h * 0.90, x(0.24), h * 0.84)
            ..lineTo(x(0.24), h * 0.32)
            ..quadraticBezierTo(x(0.24), h * 0.26, x(0.30), h * 0.25),
          paint);
    }
    // Double arch.
    for (final r in [0.22, 0.13]) {
      canvas.drawPath(
          Path()
            ..moveTo(w * (0.5 - r), h * 0.92)
            ..lineTo(w * (0.5 - r), h * 0.48)
            ..arcToPoint(Offset(w * (0.5 + r), h * 0.48),
                radius: Radius.circular(w * r))
            ..lineTo(w * (0.5 + r), h * 0.92),
          paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class ArchEmblem extends StatelessWidget {
  final double size;
  const ArchEmblem({super.key, this.size = 60});

  @override
  Widget build(BuildContext context) => SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _ArchEmblemPainter()));
}

/// Unified brand: gold arch emblem + gold "ERT" wordmark (+ optional tagline).
/// [horizontal] is the compact AppBar layout.
class ErthLogo extends StatelessWidget {
  final double size;
  final bool horizontal;
  final bool tagline;

  /// When set, the whole logo is tappable (used to jump back to Home).
  final VoidCallback? onTap;
  const ErthLogo(
      {super.key,
      this.size = 40,
      this.horizontal = true,
      this.tagline = false,
      this.onTap});

  @override
  Widget build(BuildContext context) {
    // "ERT" + thin gold rule + "إرث" (ornate). Always laid out LTR so the
    // order is identical in Arabic and English; scales down instead of
    // overflowing narrow app bars.
    final latin = size * (horizontal ? 0.58 : 0.5);
    final mark = Row(
      mainAxisSize: MainAxisSize.min,
      textDirection: TextDirection.ltr,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text('ERT',
            textDirection: TextDirection.ltr,
            style: logoLatinStyle(latin)
                .copyWith(letterSpacing: size * 0.1, color: inkGold)),
        Container(
            width: 1.2,
            height: latin * 0.9,
            margin: EdgeInsets.symmetric(horizontal: latin * 0.35),
            color: inkGold.withValues(alpha: 0.45)),
        Text('إرث',
            textDirection: TextDirection.rtl,
            style: logoArabicStyle(latin * 1.05).copyWith(color: inkGold)),
      ],
    );
    final Widget content = horizontal
        ? FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              ArchEmblem(size: size * 0.95),
              SizedBox(width: size * 0.25),
              mark,
            ]),
          )
        : Column(mainAxisSize: MainAxisSize.min, children: [
            ArchEmblem(size: size),
            SizedBox(height: size * 0.15),
            mark,
            if (tagline) ...[
              SizedBox(height: size * 0.12),
              Text(tr('منصة التراث الليبي', 'Libyan Heritage Platform'),
                  style: captionStyle(14)),
            ],
          ]);
    if (onTap == null) return content;
    return Semantics(
      button: true,
      label: 'ERT إرث - الرئيسية',
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(padding: const EdgeInsets.all(2), child: content),
      ),
    );
  }
}

// ─────────────────────────────── Models ─────────────────────────────────────

enum UserRole { tourist, expert, admin }

// System administrator credentials. Checked on-device (works offline, no
// network round-trip). Only the SHA-256 of the password ships in the public
// web bundle. Production admin access should also be enforced server side
// (e.g. a Supabase `role = 'admin'` claim checked by RLS policies).
const kAdminEmail = 'salemgresa8@gmail.com';
const _kAdminPassSha256 =
    '9b9b23a680b65b2476bcdb9b2c0134c67622104e438ea6cee73b5143156019e1';

bool isAdminCredentials(String mail, String password) =>
    mail.trim().toLowerCase() == kAdminEmail &&
    sha256.convert(utf8.encode(password)).toString() == _kAdminPassSha256;

enum Preservation { good, needsCare, underTreatment, critical }

extension PreservationX on Preservation {
  String label(bool ar) => switch (this) {
        Preservation.good => ar ? 'حالة جيدة' : L('Good condition'),
        Preservation.needsCare => ar ? 'تحتاج صيانة' : L('Needs care'),
        Preservation.underTreatment => ar ? 'قيد المعالجة' : L('Under treatment'),
        Preservation.critical => ar ? 'تنبيه طارئ' : L('Urgent alert'),
      };
  Color get color => switch (this) {
        Preservation.good => const Color(0xFF4E9A5C),
        Preservation.needsCare => const Color(0xFFC59B27),
        Preservation.underTreatment => const Color(0xFFD9772F),
        Preservation.critical => const Color(0xFFD64535),
      };
}

class HeritageSite {
  final String id, nameAr, nameEn, regionAr, regionEn;
  final String category; // Arabic key, see kCategoryEn
  final String eraAr, eraEn;
  final bool unesco;
  final double lat, lon;
  final Preservation status;
  final String image;
  final IconData icon;
  final String storyAr, storyEn;
  final List<(String, String, String)> history; // year, ar, en
  /// Extra photos; null falls back to the built-in [kGallery] entry.
  final List<String>? gallery;
  /// True for sites created in the admin dashboard (not in [kSites]).
  final bool custom;

  const HeritageSite({
    this.gallery,
    this.custom = false,
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.regionAr,
    required this.regionEn,
    required this.category,
    required this.eraAr,
    required this.eraEn,
    required this.unesco,
    required this.lat,
    required this.lon,
    required this.status,
    required this.image,
    required this.icon,
    required this.storyAr,
    required this.storyEn,
    required this.history,
  });

  String name(bool ar) => ar ? nameAr : nameEn;
  String region(bool ar) => ar ? regionAr : regionEn;
  String era(bool ar) => ar ? eraAr : eraEn;
  String story(bool ar) => ar ? storyAr : storyEn;

  /// Cover image first, then any extra gallery photos (deduplicated).
  List<String> get photos => <String>{
        if (image.isNotEmpty) image,
        ...?(gallery ?? kGallery[id]),
      }.toList(growable: false);

  List<String> get extraPhotos => gallery ?? kGallery[id] ?? const [];

  HeritageSite copyWith({
    String? nameAr,
    String? nameEn,
    String? regionAr,
    String? regionEn,
    String? category,
    String? eraAr,
    String? eraEn,
    bool? unesco,
    double? lat,
    double? lon,
    Preservation? status,
    String? image,
    String? storyAr,
    String? storyEn,
    List<String>? gallery,
  }) =>
      HeritageSite(
        id: id,
        nameAr: nameAr ?? this.nameAr,
        nameEn: nameEn ?? this.nameEn,
        regionAr: regionAr ?? this.regionAr,
        regionEn: regionEn ?? this.regionEn,
        category: category ?? this.category,
        eraAr: eraAr ?? this.eraAr,
        eraEn: eraEn ?? this.eraEn,
        unesco: unesco ?? this.unesco,
        lat: lat ?? this.lat,
        lon: lon ?? this.lon,
        status: status ?? this.status,
        image: image ?? this.image,
        icon: category != null ? categoryIcon(category) : icon,
        storyAr: storyAr ?? this.storyAr,
        storyEn: storyEn ?? this.storyEn,
        history: history,
        gallery: gallery ?? this.gallery,
        custom: custom,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'nameAr': nameAr,
        'nameEn': nameEn,
        'regionAr': regionAr,
        'regionEn': regionEn,
        'category': category,
        'eraAr': eraAr,
        'eraEn': eraEn,
        'unesco': unesco,
        'lat': lat,
        'lon': lon,
        'status': status.name,
        'image': image,
        'storyAr': storyAr,
        'storyEn': storyEn,
        'history': [
          for (final h in history) [h.$1, h.$2, h.$3]
        ],
        'gallery': gallery,
        'custom': custom,
      };

  /// [base] supplies the icon for built-in sites (icons can't be serialised
  /// without breaking release-mode icon tree shaking).
  static HeritageSite fromJson(Map<String, dynamic> j, {HeritageSite? base}) {
    final cat = normalizeCategory('${j['category'] ?? base?.category ?? 'مواقع رومانية'}', base: base);
    return HeritageSite(
      id: '${j['id']}',
      nameAr: '${j['nameAr'] ?? ''}',
      nameEn: '${j['nameEn'] ?? ''}',
      regionAr: '${j['regionAr'] ?? ''}',
      regionEn: '${j['regionEn'] ?? ''}',
      category: cat,
      eraAr: '${j['eraAr'] ?? ''}',
      eraEn: '${j['eraEn'] ?? ''}',
      unesco: j['unesco'] == true,
      lat: (j['lat'] as num?)?.toDouble() ?? 0,
      lon: (j['lon'] as num?)?.toDouble() ?? 0,
      status: Preservation.values.firstWhere((p) => p.name == j['status'],
          orElse: () => Preservation.good),
      image: '${j['image'] ?? ''}',
      icon: base != null && base.category == cat ? base.icon : categoryIcon(cat),
      storyAr: '${j['storyAr'] ?? ''}',
      storyEn: '${j['storyEn'] ?? ''}',
      history: [
        for (final h in (j['history'] as List? ?? const []))
          if (h is List && h.length == 3) ('${h[0]}', '${h[1]}', '${h[2]}')
      ],
      gallery: (j['gallery'] as List?)?.map((e) => '$e').toList(),
      custom: j['custom'] == true,
    );
  }

  List<(String, String, String)> get videos =>
      kVideos[id] ??
      kVideosExtra[id] ??
      [
        (
          'جولة وثائقية: $nameAr',
          'Documentary: $nameEn',
          'https://www.youtube.com/results?search_query=${Uri.encodeQueryComponent('$nameEn Libya')}'
        ),
      ];
}

const kAll = 'الكل';
const kCategoryEn = {
  'الكل': 'All',
  'مواقع رومانية': 'Roman sites',
  'مواقع إغريقية': 'Greek sites',
  'مواقع إسلامية وعثمانية': 'Islamic & Ottoman sites',
  'مواقع أمازيغية وغرامنت وفن صخري': 'Amazigh, Garamantian & rock-art sites',
  'مواقع طبيعية ومتاحف': 'Nature & museums',
  'المنحوتات والتماثيل': 'Sculpture & statues',
  'الفسيفساء': 'Mosaics',
  'العملات والنقوش': 'Coins & inscriptions',
  'الفخار والحلي والأدوات': 'Pottery, jewellery & tools',
  'الفن الصخري': 'Rock art',
  'الدفن والجنائز': 'Funerary',
  'تحف إسلامية وتراثية': 'Islamic & folk heritage',
};
final kCategories = [kAll, ...kSiteCats, ...kArtifactCats];

IconData categoryIcon(String category) => switch (category) {
      'مواقع رومانية' => Icons.account_balance,
      'مواقع إغريقية' => Icons.temple_hindu,
      'مواقع إسلامية وعثمانية' => Icons.mosque,
      'مواقع أمازيغية وغرامنت وفن صخري' => Icons.fort,
      'مواقع طبيعية ومتاحف' => Icons.water,
      'المنحوتات والتماثيل' => Icons.palette,
      'الفسيفساء' => Icons.grid_view,
      'العملات والنقوش' => Icons.paid_outlined,
      'الفخار والحلي والأدوات' => Icons.diamond_outlined,
      'الفن الصخري' => Icons.landscape,
      'الدفن والجنائز' => Icons.account_balance_outlined,
      'تحف إسلامية وتراثية' => Icons.menu_book,
      _ => Icons.museum_outlined,
    };

class Persona {
  final String nameAr, titleAr;
  final List<String> ids;
  final IconData icon;
  const Persona(this.nameAr, this.titleAr, this.ids, this.icon);
}

const kPersonas = <String, Persona>{
  'A': Persona('عاشق الفنون والتحف', 'مواقع تناسب شغفك بالفنون والمنحوتات',
      ['redcastle', 'silin', 'apollo_cyrene', 'ptolemais'], Icons.palette),
  'B': Persona('مستكشف الألغاز وتاريخ الحضارات',
      'مواقع تناسب شغفك بالألغاز وعصور ما قبل التاريخ',
      ['acacus', 'garama', 'waw', 'gaberoun'], Icons.travel_explore),
  'C': Persona('عاشق الحياة اليومية والتراث', 'مواقع تروي لك كيف عاش الأجداد',
      ['ghadames', 'qasralhaj', 'marcus'], Icons.home_work),
  'D': Persona('مهندس العمارة والصوتيات', 'روائع الهندسة المعمارية والصوتيات القديمة',
      ['sabratha', 'leptis', 'ptolemais'], Icons.architecture),
};

const kQuiz = <(String, List<String>)>[
  ('ما الذي يلفت نظرك أولاً عند رؤية قطعة أثرية؟', [
    'تفاصيل نقوشها وجمال تصميمها ودقة صناعتها.',
    'السر التاريخي أو اللغز الذي تقف خلفه هذه القطعة.',
    'كيفية استخدامها في الحياة اليومية أو الممارسات الشعبية القديمة.',
    'التطور الهندسي أو التكنولوجي المبتكر في ابتكارها.',
  ]),
  ('لو كان بإمكانك قراءة كتاب واحد عن الآثار، ماذا تختار؟', [
    '«أجمل التحف الفنية والمنحوتات في العالم القديم».',
    '«أكبر الألغاز الأثرية والمقابر المفقودة عبر التاريخ».',
    '«يوميات إنسان قديم: كيف كانت تعيش الشعوب العادية؟».',
    '«عبقرية المعمار القديم: من بناء الأهرامات إلى السدود».',
  ]),
  ('ما نوع الموقع الأثري الذي تحلم بزيارته واستكشافه؟', [
    'معبد أو قصر ممتلئ بالتماثيل واللوحات والزخارف.',
    'مدينة مفقودة تحت الماء أو منطقة تنقيب مليئة بالغموض.',
    'قرية أثرية كاملة تظهر كيف كان يطهو ويلبس ويسكن الناس.',
    'قنوات ري قديمة، مسارح رومانية ذات صوتيات مذهلة، أو شبكات طرق.',
  ]),
  ('أيٌّ من هذه الأسئلة يثير فضولك أكثر؟', [
    'كيف استطاع الفنان القديم نحت هذه التفاصيل الدقيقة بدون أدوات حديثة؟',
    'ما الذي حدث لهذه الحضارة وأدى لاندثارها فجأة؟',
    'كيف كانت الأسر القديمة تحتفل وتتعالج وتتبادل البضائع؟',
    'كيف جُلبت هذه الأحجار الضخمة ورُفعت بدون آلات حديثة؟',
  ]),
];

const kSites = <HeritageSite>[
  HeritageSite(
    id: 'leptis', nameAr: 'لبدة الكبرى', nameEn: 'Leptis Magna',
    regionAr: 'الخمس', regionEn: 'Khoms', category: 'مواقع رومانية',
    eraAr: 'القرن 7 ق.م – القرن 4 م', eraEn: '7th c. BC – 4th c. AD',
    unesco: true, lat: 32.6366, lon: 14.2929,
    status: Preservation.underTreatment, icon: Icons.account_balance,
    image: 'https://upload.wikimedia.org/wikipedia/commons/thumb/f/f6/Leptis_Magna_Arch_of_Septimius_Severus.jpg/960px-Leptis_Magna_Arch_of_Septimius_Severus.jpg',
    storyAr: 'ميناء فينيقي تحول إلى إحدى أجمل المدن الرومانية، وفيها وُلد الإمبراطور سبتيموس سيفيروس. تضم قوس النصر والسوق والمسرح والحمامات والبازيليكا.',
    storyEn: 'A Phoenician port turned into one of the finest Roman cities, birthplace of Emperor Septimius Severus. It holds the triumphal arch, market, theatre, baths and basilica.',
    history: [
      ('القرن 7 ق.م', 'تأسيس المرفأ الفينيقي', 'Phoenician port founded'),
      ('193 م', 'سيفيروس إمبراطورًا وبدء التوسعة الكبرى', 'Severus becomes emperor; grand expansion begins'),
      ('1982', 'إدراج الموقع في قائمة التراث العالمي', 'Listed as a UNESCO World Heritage Site'),
    ],
  ),
  HeritageSite(
    id: 'cyrene', nameAr: 'شحات - قورينا', nameEn: 'Cyrene',
    regionAr: 'الجبل الأخضر', regionEn: 'Green Mountain', category: 'مواقع إغريقية',
    eraAr: 'القرن 7 ق.م – القرن 4 م', eraEn: '7th c. BC – 4th c. AD',
    unesco: true, lat: 32.8206, lon: 21.8569,
    status: Preservation.needsCare, icon: Icons.temple_hindu,
    image: 'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c0/Temple_of_Zeus_in_Cyrene.jpg/960px-Temple_of_Zeus_in_Cyrene.jpg',
    storyAr: 'مستعمرة إغريقية أسسها مستوطنون من جزيرة ثيرا، وكانت مركزًا للطب والفلسفة. يضم الموقع معبد زيوس ومعبد أبولو والأغورا.',
    storyEn: 'A Greek colony founded by settlers from Thera, a centre of medicine and philosophy. The site includes the Temple of Zeus, the Temple of Apollo and the Agora.',
    history: [
      ('631 ق.م', 'تأسيس المدينة', 'City founded'),
      ('365 م', 'زلزال يدمّر أجزاء كبيرة من المدينة', 'Earthquake destroys much of the city'),
      ('1982', 'إدراج الموقع في قائمة التراث العالمي', 'Listed as a UNESCO World Heritage Site'),
    ],
  ),
  HeritageSite(
    id: 'sabratha', nameAr: 'صبراتة', nameEn: 'Sabratha',
    regionAr: 'صبراتة', regionEn: 'Sabratha', category: 'مواقع رومانية',
    eraAr: 'القرن 6 ق.م – القرن 4 م', eraEn: '6th c. BC – 4th c. AD',
    unesco: true, lat: 32.8055, lon: 12.4842,
    status: Preservation.good, icon: Icons.theater_comedy,
    image: 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a6/Theatre_of_Sabratha%2C_Libya.jpg/960px-Theatre_of_Sabratha%2C_Libya.jpg',
    storyAr: 'محطة تجارية فينيقية صارت مدينة رومانية مزدهرة. يشتهر مسرحها الضخم بواجهته المكونة من ثلاثة طوابق من الأعمدة.',
    storyEn: 'A Phoenician trading post that became a thriving Roman city. Its huge theatre is famed for a three-storey columned stage front.',
    history: [
      ('القرن 6 ق.م', 'محطة تجارية فينيقية', 'Phoenician trading post'),
      ('القرن 2 م', 'بناء المسرح الروماني', 'Roman theatre built'),
      ('1920–1930', 'إعادة بناء واجهة المسرح', 'Stage front reconstructed'),
    ],
  ),
  HeritageSite(
    id: 'acacus', nameAr: 'تادرارت أكاكوس', nameEn: 'Tadrart Acacus',
    regionAr: 'غات', regionEn: 'Ghat', category: 'مواقع أمازيغية وغرامنت وفن صخري',
    eraAr: '12000 ق.م – 100 م', eraEn: '12,000 BC – 100 AD',
    unesco: true, lat: 24.8000, lon: 10.5000,
    status: Preservation.critical, icon: Icons.landscape,
    image: 'https://upload.wikimedia.org/wikipedia/commons/thumb/c/cb/Libya_4985_Tadrart_Acacus_Luca_Galuzzi_2007.jpg/960px-Libya_4985_Tadrart_Acacus_Luca_Galuzzi_2007.jpg',
    storyAr: 'جبال صحراوية تضم آلاف الرسوم والنقوش الصخرية التي توثق تحولات المناخ وحياة الإنسان في الصحراء الكبرى.',
    storyEn: 'Desert mountains holding thousands of rock paintings and engravings that record climate change and human life in the Sahara.',
    history: [
      ('12000 ق.م', 'أقدم الرسوم المعروفة', 'Earliest known paintings'),
      ('5000 ق.م', 'عصر الرعاة ورسوم الماشية', 'Pastoral period and cattle imagery'),
      ('1985', 'إدراج الموقع في قائمة التراث العالمي', 'Listed as a UNESCO World Heritage Site'),
    ],
  ),
  HeritageSite(
    id: 'ghadames', nameAr: 'غدامس القديمة', nameEn: 'Old Town of Ghadames',
    regionAr: 'غدامس', regionEn: 'Ghadames', category: 'مواقع إسلامية وعثمانية',
    eraAr: 'العصر الروماني – اليوم', eraEn: 'Roman era – present',
    unesco: true, lat: 30.1333, lon: 9.5000,
    status: Preservation.needsCare, icon: Icons.holiday_village,
    image: 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6b/Libya_Ghadames_Old_Town_Rooftop_View.JPG/960px-Libya_Ghadames_Old_Town_Rooftop_View.JPG',
    storyAr: 'لؤلؤة الصحراء؛ مدينة طينية ذات أزقة مسقوفة تقي من الحرارة، وبيوت متصلة بأسطح خاصة بالنساء.',
    storyEn: 'The pearl of the desert: a mud-brick town with covered alleys that shield from heat and linked rooftops used by women.',
    history: [
      ('العصر الروماني', 'واحة «كيداموس» الرومانية', 'Roman oasis of Cydamus'),
      ('القرون الوسطى', 'محطة رئيسية للقوافل التجارية', 'Key caravan trading hub'),
      ('1986', 'إدراجها في قائمة التراث العالمي', 'Listed as a UNESCO World Heritage Site'),
    ],
  ),
  HeritageSite(
    id: 'redcastle', nameAr: 'السرايا الحمراء', nameEn: 'Red Castle of Tripoli',
    regionAr: 'طرابلس', regionEn: 'Tripoli', category: 'مواقع إسلامية وعثمانية',
    eraAr: 'العصور القديمة – العثماني', eraEn: 'Antiquity – Ottoman',
    unesco: false, lat: 32.8997, lon: 13.1850,
    status: Preservation.underTreatment, icon: Icons.fort,
    image: 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/ad/Red_Castle_%28Assaraya_Alhamra%29%2C_Tripoli%2C_Libya.jpg/960px-Red_Castle_%28Assaraya_Alhamra%29%2C_Tripoli%2C_Libya.jpg',
    storyAr: 'قلعة مطلة على البحر في قلب طرابلس، توالت عليها حضارات عدة، وتضم اليوم المتحف الوطني.',
    storyEn: 'A seafront fortress in the heart of Tripoli, shaped by many civilisations; it houses the national museum.',
    history: [
      ('العصور القديمة', 'موقع حصين على الساحل', 'Fortified site on the coast'),
      ('العهد العثماني', 'توسعة القلعة واستخدامها قصرًا ومقرًا للحكم', 'Expanded and used as palace and seat of government'),
      ('القرن 20', 'تحويل أجزاء منها إلى متحف', 'Parts converted into a museum'),
    ],
  ),
  HeritageSite(
    id: 'marcus', nameAr: 'قوس ماركوس أوريليوس', nameEn: 'Arch of Marcus Aurelius',
    regionAr: 'طرابلس', regionEn: 'Tripoli', category: 'مواقع رومانية',
    eraAr: 'القرن 2 م', eraEn: '2nd c. AD',
    unesco: false, lat: 32.8996, lon: 13.1751,
    status: Preservation.good, icon: Icons.account_balance_outlined,
    image: 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4e/Marcus_Aurelius_Arch_Tripoli_Libya.jpg/960px-Marcus_Aurelius_Arch_Tripoli_Libya.jpg',
    storyAr: 'قوس نصر رخامي شُيّد تكريمًا للإمبراطور ماركوس أوريليوس، وهو أبرز معلم روماني في مدينة طرابلس القديمة.',
    storyEn: 'A marble triumphal arch raised in honour of Emperor Marcus Aurelius, the best-known Roman monument of old Tripoli.',
    history: [
      ('163 م', 'تشييد القوس', 'Arch built'),
      ('القرون الوسطى', 'دفن جزء منه تحت طبقات المدينة', 'Partly buried by the growing city'),
      ('القرن 20', 'الكشف عنه وترميمه', 'Uncovered and restored'),
    ],
  ),
  HeritageSite(
    id: 'ptolemais', nameAr: 'طلميثة - بطوليمايس', nameEn: 'Ptolemais',
    regionAr: 'المرج', regionEn: 'Al Marj', category: 'مواقع إغريقية',
    eraAr: 'القرن 3 ق.م – العصر البيزنطي', eraEn: '3rd c. BC – Byzantine',
    unesco: false, lat: 32.7078, lon: 20.9467,
    status: Preservation.needsCare, icon: Icons.view_column,
    image: 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7f/Ptolemais_site.jpg/960px-Ptolemais_site.jpg',
    storyAr: 'مدينة ساحلية هيلينستية سُميت على اسم بطليموس، اشتهرت بقصر الأعمدة وخزانات المياه الضخمة.',
    storyEn: 'A Hellenistic coastal city named for the Ptolemies, known for its Palace of Columns and vast cisterns.',
    history: [
      ('القرن 3 ق.م', 'تأسيس المدينة', 'City founded'),
      ('العصر الروماني', 'ازدهار عمراني وتجاري', 'Urban and commercial boom'),
      ('العصر البيزنطي', 'تراجع المدينة تدريجيًا', 'Gradual decline'),
    ],
  ),
  HeritageSite(
    id: 'apollonia', nameAr: 'أبولونيا', nameEn: 'Apollonia',
    regionAr: 'سوسة', regionEn: 'Susa', category: 'مواقع إغريقية',
    eraAr: 'القرن 7 ق.م – العصر البيزنطي', eraEn: '7th c. BC – Byzantine',
    unesco: false, lat: 32.9000, lon: 21.9689,
    status: Preservation.critical, icon: Icons.sailing,
    image: 'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d4/Apollonia_portoriental.jpg/960px-Apollonia_portoriental.jpg',
    storyAr: 'ميناء قورينا القديم على البحر المتوسط، تضم بقايا كنائس بيزنطية ومسرحًا وحمامات، وتتعرض أجزاء منها للغمر والتآكل البحري.',
    storyEn: 'The ancient port of Cyrene, with Byzantine churches, a theatre and baths; parts are being eroded and submerged by the sea.',
    history: [
      ('القرن 7 ق.م', 'تأسيسها ميناءً لقورينا', 'Founded as Cyrene’s port'),
      ('العصر البيزنطي', 'بناء الكنائس والأسوار', 'Churches and walls built'),
      ('العصر الحديث', 'رصد تآكل بحري وغمر لأجزاء من الموقع', 'Coastal erosion and submergence recorded'),
    ],
  ),
  HeritageSite(
    id: 'qasralhaj', nameAr: 'قصر الحاج', nameEn: 'Qasr al-Haj',
    regionAr: 'الجبل الغربي', regionEn: 'Nafusa Mountains', category: 'مواقع أمازيغية وغرامنت وفن صخري',
    eraAr: 'القرن 13 م تقريبًا', eraEn: 'c. 13th c. AD',
    unesco: false, lat: 31.9167, lon: 12.1167,
    status: Preservation.needsCare, icon: Icons.warehouse,
    image: 'https://upload.wikimedia.org/wikipedia/commons/6/66/Qaser_el_haj.jpg',
    storyAr: 'مخزن حبوب محصن (قصر) بُني بحجرات مقببة متراصة في طوابق، ويُعد من أجمل نماذج العمارة الأمازيغية للتخزين.',
    storyEn: 'A fortified granary (ksar) of stacked vaulted cells, among the finest examples of Amazigh storage architecture.',
    history: [
      ('القرن 13 م', 'بناء المخزن المحصن', 'Fortified granary built'),
      ('العصر الحديث', 'استخدامه مخزنًا مجتمعيًا للمحاصيل', 'Used as community crop store'),
      ('اليوم', 'مشاريع صيانة للأسقف المقببة', 'Maintenance of vaulted roofs'),
    ],
  ),
  HeritageSite(
    id: 'garama', nameAr: 'جرمة الأثرية', nameEn: 'Garama',
    regionAr: 'فزان', regionEn: 'Fezzan', category: 'مواقع أمازيغية وغرامنت وفن صخري',
    eraAr: 'القرن 1 ق.م – القرن 7 م', eraEn: '1st c. BC – 7th c. AD',
    unesco: false, lat: 26.5400, lon: 12.7300,
    status: Preservation.needsCare, icon: Icons.account_balance,
    image: 'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c4/Garma_%28Garama%29_-_Ruinen_der_antiken_Stadt_Garma_02.jpg/960px-Garma_%28Garama%29_-_Ruinen_der_antiken_Stadt_Garma_02.jpg',
    storyAr: 'عاصمة الجرمنتيين، حضارة صحراوية متقدمة اعتمدت على قنوات الفقارة لجلب المياه الجوفية وتحكمت في تجارة القوافل.',
    storyEn: 'Capital of the Garamantes, an advanced desert civilisation that used foggara tunnels to tap groundwater and ran the caravan trade.',
    history: [
      ('القرن 1 ق.م', 'صعود مملكة الجرمنتيين', 'Rise of the Garamantian kingdom'),
      ('القرن 1 م', 'ازدهار التجارة مع روما', 'Trade with Rome flourishes'),
      ('القرن 7 م', 'انحسار المدينة', 'City declines'),
    ],
  ),
  HeritageSite(
    id: 'silin', nameAr: 'فيلا سيلين', nameEn: 'Villa Silin',
    regionAr: 'الخمس', regionEn: 'Khoms', category: 'مواقع رومانية',
    eraAr: 'القرن 1–2 م', eraEn: '1st–2nd c. AD',
    unesco: false, lat: 32.5500, lon: 14.4500,
    status: Preservation.underTreatment, icon: Icons.grid_view,
    image: 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/0d/Musicians_from_Zliten_mosaic.JPG/960px-Musicians_from_Zliten_mosaic.JPG',
    storyAr: 'فيلا رومانية ساحلية فاخرة اشتهرت بفسيفسائها الأرضية الملونة التي تصور مشاهد من الحياة اليومية والأساطير.',
    storyEn: 'A luxurious Roman coastal villa famed for its colourful floor mosaics of daily life and mythology.',
    history: [
      ('القرن 1–2 م', 'بناء الفيلا وزخرفتها بالفسيفساء', 'Villa built and decorated with mosaics'),
      ('العصر الحديث', 'اكتشاف الفسيفساء ونقل أجزاء منها', 'Mosaics uncovered; some moved'),
      ('اليوم', 'أعمال تثبيت وتنظيف للفسيفساء', 'Mosaic stabilisation and cleaning'),
    ],
  ),
  HeritageSite(
    id: 'gaberoun', nameAr: 'بحيرات قبرعون', nameEn: 'Gaberoun Oasis',
    regionAr: 'صحراء أوباري', regionEn: 'Ubari Desert', category: 'مواقع طبيعية ومتاحف',
    eraAr: 'طبيعي', eraEn: 'Natural',
    unesco: false, lat: 26.5800, lon: 12.7700,
    status: Preservation.good, icon: Icons.water,
    image: 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/28/Libya_5391_Ubari_Lakes_Luca_Galuzzi_2007.jpg/960px-Libya_5391_Ubari_Lakes_Luca_Galuzzi_2007.jpg',
    storyAr: 'بحيرات مالحة وسط كثبان رملية ضخمة في صحراء أوباري، تحيط بها أشجار النخيل وتمثل بقايا مناخ أكثر رطوبة.',
    storyEn: 'Salt lakes set among giant dunes in the Ubari sand sea, ringed by palms — remnants of a wetter climate.',
    history: [
      ('عصور ما قبل التاريخ', 'تكوّن البحيرات من مياه جوفية', 'Lakes formed from groundwater'),
      ('العصر الحديث', 'سكن الطوارق حول الواحة', 'Tuareg communities settle nearby'),
      ('اليوم', 'مقصد سياحي صحراوي', 'Desert tourism destination'),
    ],
  ),
  HeritageSite(
    id: 'waw', nameAr: 'واو الناموس', nameEn: 'Waw an Namus',
    regionAr: 'فزان', regionEn: 'Fezzan', category: 'مواقع طبيعية ومتاحف',
    eraAr: 'طبيعي - بركاني', eraEn: 'Natural – volcanic',
    unesco: false, lat: 24.9500, lon: 17.7500,
    status: Preservation.good, icon: Icons.volcano,
    image: 'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d8/Waw_an-Namus-gr%C3%BCner_See.jpg/960px-Waw_an-Namus-gr%C3%BCner_See.jpg',
    storyAr: 'فوهة بركانية خامدة في قلب الصحراء، فيها بحيرات صغيرة ملونة محاطة برمال سوداء، وتُعرف بـ«واحة البعوض».',
    storyEn: 'An extinct volcanic caldera deep in the desert with small coloured lakes in black ash — nicknamed the “Mosquito Oasis”.',
    history: [
      ('عصور جيولوجية', 'تكوّن الفوهة البركانية', 'Caldera formed by volcanism'),
      ('العصر الحديث', 'توثيق الموقع علميًا', 'Scientific documentation'),
      ('اليوم', 'مقصد للمغامرين والباحثين', 'Destination for explorers and researchers'),
    ],
  ),
  HeritageSite(
    id: 'medusa', nameAr: 'رأس ميدوسا الرخامية', nameEn: 'Medusa of Leptis Magna',
    regionAr: 'متحف السراي الحمراء - طرابلس', regionEn: 'Red Castle Museum, Tripoli',
    category: 'المنحوتات والتماثيل',
    eraAr: 'العصر الروماني - القرن 2–3 م', eraEn: 'Roman era – 2nd–3rd c. AD',
    unesco: false, lat: 32.8987, lon: 13.1808,
    status: Preservation.good, icon: Icons.face_retouching_natural,
    image: 'https://upload.wikimedia.org/wikipedia/commons/7/7c/Gorgone_libia_by_marcotambara.jpg',
    storyAr: 'رأس ميدوسا (الجورجون) من أشهر الزخارف الرخامية المرتبطة بلبدة الكبرى، حيث زُيّنت أروقة الميدان السيفيري بميداليات تحمل رؤوس ميدوسا لحماية المكان من الشر.',
    storyEn: 'The Gorgon Medusa head is among the most famous marble motifs tied to Leptis Magna, where the arcades of the Severan Forum were decorated with Medusa medallions believed to ward off evil.',
    history: [
      ('القرن 3 م', 'نحت الميداليات الرخامية للميدان السيفيري', 'Marble medallions carved for the Severan Forum'),
      ('القرن 20', 'أعمال التنقيب والتوثيق الأثري', 'Excavation and archaeological documentation'),
      ('اليوم', 'عرض وحفظ المقتنيات في متاحف طرابلس', 'Held and displayed in Tripoli museums'),
    ],
  ),
  HeritageSite(
    id: 'severus', nameAr: 'تمثال سيبتيموس سيفيروس', nameEn: 'Septimius Severus',
    regionAr: 'لبدة الكبرى', regionEn: 'Leptis Magna',
    category: 'المنحوتات والتماثيل',
    eraAr: '145 – 211 م', eraEn: '145 – 211 AD',
    unesco: true, lat: 32.6366, lon: 14.2929,
    status: Preservation.underTreatment, icon: Icons.military_tech,
    image: 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/0a/Bust_of_Septimius_Severus_%28GL_357%29.jpg/960px-Bust_of_Septimius_Severus_%28GL_357%29.jpg',
    storyAr: 'وُلد في لبدة الكبرى وأصبح عام 193 م أول إمبراطور روماني من أصل أفريقي. أغدق على مسقط رأسه بالأبنية الفخمة، ومنها القوس والميدان والبازيليكا السيفيرية.',
    storyEn: 'Born in Leptis Magna, he became in 193 AD the first Roman emperor of African origin. He lavished his hometown with grand buildings, including the arch, the forum and the Severan Basilica.',
    history: [
      ('145 م', 'ولادته في لبدة الكبرى', 'Born in Leptis Magna'),
      ('193 م', 'تولّيه عرش الإمبراطورية الرومانية', 'Becomes Roman emperor'),
      ('211 م', 'وفاته في يورك ببريطانيا', 'Dies at Eboracum (York), Britain'),
    ],
  ),
  HeritageSite(
    id: 'zliten', nameAr: 'لوحة فسيفساء الصيد (زليتن)', nameEn: 'Zliten Hunting Mosaic',
    regionAr: 'فيلا سيلين - الخمس', regionEn: 'Villa Silin, Khoms',
    category: 'الفسيفساء',
    eraAr: 'القرن 1–2 م', eraEn: '1st–2nd c. AD',
    unesco: false, lat: 32.5500, lon: 14.4500,
    status: Preservation.underTreatment, icon: Icons.grid_view,
    image: 'https://upload.wikimedia.org/wikipedia/commons/1/12/Musicians_from_the_Zliten_mosaic_2.JPG',
    storyAr: 'فسيفساء رومانية نادرة تصور مشاهد الصيد ومصارعة الوحوش والمصارعين والموسيقيين، وهي من أبرز روائع الفن الروماني في شمال أفريقيا.',
    storyEn: 'A rare Roman mosaic depicting hunting, beast fights, gladiators and musicians — one of the finest works of Roman art in North Africa.',
    history: [
      ('القرن 1–2 م', 'تنفيذ اللوحة في فيلا ساحلية رومانية', 'Laid in a Roman coastal villa'),
      ('1913', 'الكشف عن اللوحة قرب زليتن', 'Uncovered near Zliten'),
      ('اليوم', 'أعمال تثبيت وتنظيف وحفظ', 'Stabilisation, cleaning and conservation'),
    ],
  ),
  HeritageSite(
    id: 'ghadames_ms', nameAr: 'مخطوطات غدامس التاريخية', nameEn: 'Ghadames Manuscripts',
    regionAr: 'مدينة غدامس القديمة', regionEn: 'Old Town of Ghadames',
    category: 'تحف إسلامية وتراثية',
    eraAr: 'القرون الوسطى – العصر الحديث', eraEn: 'Medieval – modern era',
    unesco: true, lat: 30.1337, lon: 9.5000,
    status: Preservation.critical, icon: Icons.menu_book,
    image: 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2e/Maghribi_script.jpg/960px-Maghribi_script.jpg',
    storyAr: 'مخطوطات في الفقه والتاريخ والتجارة والفلك حُفظت في بيوت غدامس ومكتباتها، شاهدة على دور المدينة كمحطة رئيسية على طرق القوافل الصحراوية.',
    storyEn: 'Manuscripts on law, history, trade and astronomy kept in Ghadames homes and libraries, witnesses to the town’s role as a key stop on Saharan caravan routes.',
    history: [
      ('القرون الوسطى', 'نسخ وتبادل المخطوطات عبر القوافل', 'Manuscripts copied and exchanged along caravan routes'),
      ('القرن 20', 'حفظها في المكتبات والبيوت الأسرية', 'Preserved in family homes and libraries'),
      ('اليوم', 'حاجة ماسة للرقمنة والترميم الوقائي', 'Urgent need for digitisation and preventive conservation'),
    ],
  ),
  HeritageSite(
    id: 'apollo_cyrene', nameAr: 'تماثيل أبولون وكاهنات قورينا', nameEn: 'Apollo & Priestesses of Cyrene',
    regionAr: 'شحات (قورينا)', regionEn: 'Shahhat (Cyrene)',
    category: 'المنحوتات والتماثيل',
    eraAr: 'القرن 2 م (نسخ رومانية عن أصول هلنستية)', eraEn: '2nd c. AD (Roman copies of Hellenistic originals)',
    unesco: true, lat: 32.8230, lon: 21.8600,
    status: Preservation.needsCare, icon: Icons.temple_hindu,
    image: 'https://upload.wikimedia.org/wikipedia/commons/thumb/6/69/Cyrene_Apollo_temple.jpg/960px-Cyrene_Apollo_temple.jpg',
    storyAr: 'من معبد أبولو في قورينا خرج تمثال أبولون حامل القيثارة، والمدينة كانت مركزًا لعبادة أبولو وكاهناتها. بعض هذه التماثيل محفوظ اليوم في متاحف عالمية.',
    storyEn: 'From the Temple of Apollo at Cyrene came the statue of Apollo holding a kithara; the city was a major centre of Apollo’s cult and priestesses. Some of these statues are now in museums abroad.',
    history: [
      ('القرن 7 ق.م', 'تأسيس عبادة أبولو في قورينا', 'Cult of Apollo established at Cyrene'),
      ('القرن 2 م', 'تماثيل رخامية رومانية لأبولون', 'Roman marble statues of Apollo'),
      ('القرن 19', 'نقل تماثيل من قورينا إلى المتحف البريطاني', 'Statues taken from Cyrene to the British Museum'),
    ],
  ),
  ...kSitesExtra,
];

// Extra high-resolution photos (Wikimedia Commons) per site id.
/// Extra photos per built-in site, from the captioned [kPhotoSet].
final Map<String, List<String>> kGallery = {
  for (final e in kPhotoSet.entries) e.key: [for (final p in e.value) p.$1],
};

final Map<String, (String, String)> _kCaptions = {
  for (final list in kPhotoSet.values)
    for (final p in list) p.$1: (p.$2, p.$3),
};

/// Caption for a gallery photo, falling back to the site name.
String photoCaption(String url, HeritageSite site, bool ar) {
  // Prefer this site's own caption: one photo can sit in several galleries.
  final own = kPhotoSet[site.id]?.where((p) => p.$1 == url).firstOrNull;
  final c = own == null ? _kCaptions[url] : (own.$2, own.$3);
  if (c == null) return site.name(ar);
  return ar ? c.$1 : L(c.$2);
}

/// "Author · License · Wikimedia Commons" for a gallery photo.
String photoCredit(String url) {
  final c = kPhotoCredits[url];
  if (c == null) return 'Wikimedia Commons';
  return [c.$1, c.$2, 'Wikimedia Commons'].where((x) => x.isNotEmpty).join(' · ');
}

/// Wikimedia serves only standard thumbnail widths (500/960 work, 640/800
/// are rejected), so small tiles swap the 960px thumb for the 500px one.
String smallPhoto(String url) => url.contains('/thumb/') && url.contains('/960px-')
    ? url.replaceFirst('/960px-', '/500px-')
    : url;

/// Memory-safe network photo: decoded at [cacheWidth] instead of full size,
/// and decoded by CanvasKit (CORS) rather than as an HTML <img> platform
/// view - stacks of <img> overlays were exhausting iOS Safari's GPU memory.
class NetPhoto extends StatelessWidget {
  final String url;
  final int cacheWidth;
  final BoxFit fit;
  final Widget Function(BuildContext)? placeholder;

  /// Shown when the photo fails to load; defaults to [placeholder].
  final Widget Function(BuildContext)? error;
  const NetPhoto(this.url,
      {super.key,
      required this.cacheWidth,
      this.fit = BoxFit.cover,
      this.placeholder,
      this.error});

  @override
  Widget build(BuildContext context) {
    Widget ph(BuildContext c) =>
        placeholder?.call(c) ?? ColoredBox(color: surfaceColor);
    return Image.network(
      url,
      fit: fit,
      width: double.infinity,
      height: double.infinity,
      cacheWidth: cacheWidth,
      filterQuality: FilterQuality.medium,
      gaplessPlayback: true,
      webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
      errorBuilder: (c, __, ___) => error?.call(c) ?? ph(c),
      loadingBuilder: (c, child, progress) => progress == null ? child : ph(c),
    );
  }
}

// Documentary / tour videos (embeddable YouTube watch links, played in-app).
// Sites without an entry fall back to a YouTube search, opened externally.
const kVideos = <String, List<(String, String, String)>>{
  'leptis': [
    ('جولة في لبدة الكبرى', 'Leptis Magna tour', 'https://www.youtube.com/watch?v=uHxPAye2m5k'),
    ('وثائقي: لبدة الكبرى', 'Leptis Magna (Arabic)', 'https://www.youtube.com/watch?v=lBlOPkRJ9f0'),
  ],
  'cyrene': [
    ('جولة في قورينا (شحات)', 'Cyrene tour', 'https://www.youtube.com/watch?v=pG7AmxcYJKo'),
    ('وثائقي: شحات وقورينا', 'Shahhat & Cyrene (Arabic)', 'https://www.youtube.com/watch?v=I6e18qOmlZY'),
  ],
  'ghadames': [
    ('جولة في غدامس القديمة', 'Ghadames old town tour', 'https://www.youtube.com/watch?v=LCVldQzjyRY'),
    ('وثائقي: لؤلؤة الصحراء غدامس', 'Ghadames (Arabic)', 'https://www.youtube.com/watch?v=Xsc3LFPmbGk'),
  ],
  'redcastle': [
    ('جولة في متحف السراي الحمراء', 'Red Castle Museum tour', 'https://www.youtube.com/watch?v=-FMEKqvd2p8'),
    ('وثائقي: السرايا الحمراء', 'Assaraya Alhamra (Arabic)', 'https://www.youtube.com/watch?v=w8EYauDmRGk'),
  ],
  'medusa': [
    ('ميدوسا ولبدة الكبرى', 'Medusa of Leptis Magna', 'https://www.youtube.com/watch?v=HG3pogncqBo'),
    ('جولة في متحف السراي الحمراء', 'Red Castle Museum tour', 'https://www.youtube.com/watch?v=-FMEKqvd2p8'),
  ],
  'severus': [
    ('سيبتيموس سيفيروس: الإمبراطور الليبي', 'Septimius Severus documentary', 'https://www.youtube.com/watch?v=KrdDdAOG7S0'),
    ('جولة في لبدة الكبرى', 'Leptis Magna tour', 'https://www.youtube.com/watch?v=uHxPAye2m5k'),
  ],
  'zliten': [
    ('فسيفساء زليتن', 'Zliten mosaic', 'https://www.youtube.com/watch?v=hzKQnJeszQo'),
    ('فيلا سيلين', 'Villa Silin', 'https://www.youtube.com/watch?v=DQobxuEE68o'),
  ],
  'silin': [
    ('فيلا سيلين', 'Villa Silin', 'https://www.youtube.com/watch?v=DQobxuEE68o'),
  ],
  'ghadames_ms': [
    ('مخطوطات غدامس', 'Ghadames manuscripts', 'https://www.youtube.com/watch?v=S99kbEEzKp0'),
    ('جولة في غدامس القديمة', 'Ghadames old town tour', 'https://www.youtube.com/watch?v=LCVldQzjyRY'),
  ],
  'apollo_cyrene': [
    ('معبد أبولو في قورينا', 'Temple of Apollo at Cyrene', 'https://www.youtube.com/watch?v=wHUw9YMn1W4'),
    ('جولة في قورينا (شحات)', 'Cyrene tour', 'https://www.youtube.com/watch?v=pG7AmxcYJKo'),
  ],
};

enum ReviewStatus { pending, approved, needsRevision, archived }

extension ReviewStatusX on ReviewStatus {
  String label(bool ar) => switch (this) {
        ReviewStatus.pending => ar ? 'بانتظار المراجعة' : L('Pending review'),
        ReviewStatus.approved => ar ? 'معتمد' : L('Approved'),
        ReviewStatus.needsRevision => ar ? 'يحتاج تعديل' : L('Needs revision'),
        ReviewStatus.archived => ar ? 'مؤرشف' : L('Archived'),
      };
  Color get color => switch (this) {
        ReviewStatus.pending => const Color(0xFFC59B27),
        ReviewStatus.approved => const Color(0xFF4E9A5C),
        ReviewStatus.needsRevision => const Color(0xFFD9772F),
        ReviewStatus.archived => const Color(0xFFA89885),
      };
  IconData get icon => switch (this) {
        ReviewStatus.pending => Icons.hourglass_top,
        ReviewStatus.approved => Icons.verified,
        ReviewStatus.needsRevision => Icons.edit_note,
        ReviewStatus.archived => Icons.archive_outlined,
      };
}

const kDamageLevels = ['منخفض', 'متوسط', 'مرتفع', 'حرج'];
const kDamageLevelsEn = ['Low', 'Moderate', 'High', 'Critical'];

class RestorationLog {
  final String siteName, materials, report;
  final DateTime createdAt;
  final bool synced;
  ReviewStatus review;
  /// Admin-set damage level; empty means "read it from the report text".
  String damageLevel;

  RestorationLog({
    required this.siteName,
    required this.materials,
    required this.report,
    required this.createdAt,
    required this.synced,
    this.review = ReviewStatus.pending,
    this.damageLevel = '',
  });

  /// Stable key used to persist the admin's review decision on this device.
  String get key => '${createdAt.toIso8601String()}|$siteName';

  /// "… الضرر: تآكل متوسط." → ("…", "الضرر: تآكل متوسط")
  (String, String?) get split {
    var action = report.trim();
    String? damage;
    final k = action.indexOf('الضرر:');
    if (k >= 0) {
      damage = action.substring(k).replaceAll(RegExp(r'[.。]+$'), '').trim();
      action = action.substring(0, k).trim();
    }
    if (damageLevel.isNotEmpty) damage = 'الضرر: $damageLevel';
    return (action, damage);
  }
}

// ─────────────────────────────── State ──────────────────────────────────────

class AppState extends ChangeNotifier {
  bool dark = false;
  /// Glossy Beige light theme (persisted as `themeLight`).
  bool light = false;
  /// UI language code, one of [kLangCodes].
  String lang = 'ar';
  bool get ar => lang == 'ar';
  bool notifications = true;
  bool loggedIn = false;
  bool offline = false;
  bool loadingLogs = false;
  UserRole role = UserRole.tourist;
  String name = '', email = '', title = '', bio = '', license = '';
  String city = '', specialization = '';
  bool startOnSignup = false;
  int tab = 0;
  String query = '';
  String category = kAll;
  /// 0 = archaeological sites, 1 = archaeological artifacts.
  int section = 0;
  String? notice;

  // Visitor heritage-interest quiz + itinerary
  String persona = ''; // '', 'A', 'B', 'C', 'D'
  bool retakingQuiz = false;

  SharedPreferences? _prefs;

  // ── admin-managed catalog & content (persisted locally) ──
  /// Built-in sites that were edited, plus admin-created sites, by id.
  final Map<String, HeritageSite> _siteEdits = {};
  /// Admin-created site ids in creation order.
  final List<String> _customOrder = [];
  final Set<String> hiddenIds = {};
  final Set<String> deletedIds = {};
  List<(String, List<String>)> quiz = [...kQuiz];
  Map<String, List<String>> personaSites = {
    for (final e in kPersonas.entries) e.key: [...e.value.ids]
  };
  String bannerAr = 'رحلة عبر آلاف السنين من الحضارات';
  String bannerEn = 'A journey through thousands of years of civilisation';
  bool maintenanceNotice = false;
  bool demoNotice = true;
  int quizCompletions = 0;
  final Map<String, (ReviewStatus, String)> _reviews = {};

  bool get isAdmin => role == UserRole.admin;

  /// Every site including hidden ones (admin view).
  List<HeritageSite> get allSites => [
        for (final b in kSites)
          if (!deletedIds.contains(b.id)) _siteEdits[b.id] ?? b,
        for (final id in _customOrder)
          if (_siteEdits[id] != null && !deletedIds.contains(id)) _siteEdits[id]!,
      ];

  /// Sites visible to tourists and conservators.
  List<HeritageSite> get sites =>
      allSites.where((x) => !hiddenIds.contains(x.id)).toList();

  HeritageSite? siteById(String id) =>
      sites.where((x) => x.id == id).firstOrNull;

  bool get isExpertRole => role == UserRole.expert;
  bool get quizDone => persona.isNotEmpty;
  bool get showQuiz => !isExpertRole && (!quizDone || retakingQuiz);

  void completeQuiz(List<String> answers) {
    final counts = <String, int>{};
    for (final a in answers) {
      counts[a] = (counts[a] ?? 0) + 1;
    }
    var best = 'A';
    var max = -1;
    // Ties resolve in favour of the earliest answer given.
    for (final a in answers) {
      if (counts[a]! > max) {
        max = counts[a]!;
        best = a;
      }
    }
    persona = best;
    retakingQuiz = false;
    quizCompletions++;
    notifyListeners();
    _save();
    _saveAdmin();
  }

  void resetQuiz() {
    persona = '';
    retakingQuiz = true;
    tab = 0;
    notifyListeners();
    _save();
  }

  void cancelQuiz() {
    retakingQuiz = false;
    notifyListeners();
  }

  List<String> touristTags(HeritageSite x) {
    final tags = <String>[];
    if (persona.isNotEmpty && (personaSites[persona]?.contains(x.id) ?? false)) {
      tags.add('موصى به لزيارتك');
    }
    if (x.unesco) tags.add('موقع يونسكو');
    if (x.isArtifact) {
      tags.add('تحفة فنية');
    }
    if (const {'مواقع طبيعية ومتاحف', 'الفن الصخري'}.contains(x.category)) {
      tags.add('مناظر طبيعية');
    }
    if (tags.isEmpty) tags.add('موصى به لزيارتك');
    return tags;
  }

  final List<RestorationLog> logs = [
    RestorationLog(
      siteName: 'لبدة الكبرى',
      materials: 'Nano-Lime Ca(OH)₂, Paraloid B-72',
      report: 'تثبيت أحجار الرصيف الشمالي وإزالة الأملاح المتبلورة. الضرر: تآكل متوسط.',
      createdAt: DateTime(2026, 10, 28),
      synced: false,
      review: ReviewStatus.approved,
    ),
    RestorationLog(
      siteName: 'غدامس القديمة',
      materials: 'Lime mortar, hydrated lime',
      report: 'إعادة ترميم سقف الزقاق الشرقي بعد تشققات ناتجة عن الأمطار.',
      createdAt: DateTime(2026, 10, 12),
      synced: false,
    ),
  ];

  /// Arabic, or the English string translated into the current language.
  String t(String a, String e) =>
      ar ? a : (lang == 'en' ? e : (kI18n[lang]?[e] ?? e));

  SupabaseClient? get _client {
    try {
      return Supabase.instance.client;
    } catch (_) {
      return null;
    }
  }

  // ── preferences ──
  Future<void> loadPrefs() async {
    try {
      final p = _prefs = await SharedPreferences.getInstance();
      dark = p.getBool('dark') ?? false;
      light = p.getBool('themeLight') ?? false;
      final code = p.getString('lang');
      lang = kLangCodes.contains(code)
          ? code!
          : ((p.getBool('ar') ?? true) ? 'ar' : 'en');
      gLang = lang;
      notifications = p.getBool('notifications') ?? true;
      loggedIn = p.getBool('loggedIn') ?? false;
      role = UserRole.values.firstWhere((r) => r.name == p.getString('role'),
          orElse: () => UserRole.tourist);
      name = p.getString('name') ?? '';
      email = p.getString('email') ?? '';
      title = p.getString('title') ?? '';
      bio = p.getString('bio') ?? '';
      license = p.getString('license') ?? '';
      city = p.getString('city') ?? '';
      specialization = p.getString('specialization') ?? '';
      persona = p.getString('quizPersona') ?? '';
    } catch (e) {
      debugPrint('[ERTH] prefs load failed: $e');
    }
    _loadAdmin();
  }

  // ── admin data persistence (single JSON blob; survives logout) ──
  static const _adminKey = 'erth_admin_v1';

  void _loadAdmin() {
    try {
      final raw = _prefs?.getString(_adminKey);
      if (raw == null) return;
      final j = jsonDecode(raw) as Map<String, dynamic>;
      final bases = {for (final b in kSites) b.id: b};
      for (final e in (j['sites'] as List? ?? const [])) {
        final m = Map<String, dynamic>.from(e as Map);
        _siteEdits['${m['id']}'] =
            HeritageSite.fromJson(m, base: bases['${m['id']}']);
      }
      _customOrder
        ..clear()
        ..addAll((j['customOrder'] as List? ?? const []).map((e) => '$e'));
      hiddenIds.addAll((j['hidden'] as List? ?? const []).map((e) => '$e'));
      deletedIds.addAll((j['deleted'] as List? ?? const []).map((e) => '$e'));
      final q = j['quiz'] as List?;
      if (q != null && q.length == kQuiz.length) {
        quiz = [
          for (final item in q)
            ('${item['q']}', [for (final o in item['options'] as List) '$o'])
        ];
      }
      final ps = j['personaSites'] as Map?;
      if (ps != null) {
        for (final k in kPersonas.keys) {
          if (ps[k] is List) {
            personaSites[k] = [for (final id in ps[k] as List) '$id'];
          }
        }
      }
      bannerAr = '${j['bannerAr'] ?? bannerAr}';
      bannerEn = '${j['bannerEn'] ?? bannerEn}';
      maintenanceNotice = j['maintenance'] == true;
      demoNotice = j['demoNotice'] != false;
      quizCompletions = (j['quizCompletions'] as num?)?.toInt() ?? 0;
      final rv = j['reviews'] as Map? ?? const {};
      for (final e in rv.entries) {
        final v = e.value as List;
        _reviews['${e.key}'] = (
          ReviewStatus.values.firstWhere((r) => r.name == v[0],
              orElse: () => ReviewStatus.pending),
          '${v[1]}'
        );
      }
      _applyReviews();
    } catch (e) {
      debugPrint('[ERTH] admin data load failed: $e');
    }
  }

  Future<void> _saveAdmin() async {
    try {
      final p = _prefs ??= await SharedPreferences.getInstance();
      await p.setString(
          _adminKey,
          jsonEncode({
            'sites': [for (final x in _siteEdits.values) x.toJson()],
            'customOrder': _customOrder,
            'hidden': hiddenIds.toList(),
            'deleted': deletedIds.toList(),
            'quiz': [
              for (final q in quiz) {'q': q.$1, 'options': q.$2}
            ],
            'personaSites': personaSites,
            'bannerAr': bannerAr,
            'bannerEn': bannerEn,
            'maintenance': maintenanceNotice,
            'demoNotice': demoNotice,
            'quizCompletions': quizCompletions,
            'reviews': {
              for (final e in _reviews.entries) e.key: [e.value.$1.name, e.value.$2]
            },
          }));
    } catch (e) {
      debugPrint('[ERTH] admin data save failed: $e');
    }
  }

  void _applyReviews() {
    for (final l in logs) {
      final r = _reviews[l.key];
      if (r != null) {
        l.review = r.$1;
        l.damageLevel = r.$2;
      }
    }
  }

  void _adminChanged() {
    notifyListeners();
    _saveAdmin();
  }

  /// Add (id not yet known) or update a site. Built-in sites keep their id.
  void saveSite(HeritageSite site) {
    final isNew = !allSites.any((x) => x.id == site.id);
    _siteEdits[site.id] = site;
    if (isNew && site.custom && !_customOrder.contains(site.id)) {
      _customOrder.add(site.id);
    }
    deletedIds.remove(site.id);
    _adminChanged();
    if (isNew) _syncNewSite(site);
  }

  /// Best effort: register the new site in Supabase `artifacts` so conservator
  /// reports can be linked to it. Local state is the source of truth.
  Future<void> _syncNewSite(HeritageSite site) async {
    try {
      await _client?.from('artifacts').insert({'name': site.nameEn});
    } catch (e) {
      debugPrint('[ERTH] artifacts insert skipped: $e');
    }
  }

  void setHidden(String id, bool hidden) {
    hidden ? hiddenIds.add(id) : hiddenIds.remove(id);
    _adminChanged();
  }

  void deleteSite(String id) {
    if (_customOrder.contains(id)) {
      _customOrder.remove(id);
      _siteEdits.remove(id);
    } else {
      deletedIds.add(id);
    }
    hiddenIds.remove(id);
    for (final ids in personaSites.values) {
      ids.remove(id);
    }
    _adminChanged();
  }

  /// Restore every built-in site to its shipped state (custom sites kept).
  void restoreBuiltInSites() {
    _siteEdits.removeWhere((id, _) => !_customOrder.contains(id));
    deletedIds.clear();
    hiddenIds.removeWhere((id) => !_customOrder.contains(id));
    _adminChanged();
  }

  void setReview(RestorationLog l, ReviewStatus r, {String? damage}) {
    l.review = r;
    if (damage != null) l.damageLevel = damage;
    _reviews[l.key] = (l.review, l.damageLevel);
    _adminChanged();
  }

  void setQuizItem(int i, String question, List<String> options) {
    quiz = [...quiz]..[i] = (question, options);
    _adminChanged();
  }

  void setPersonaSites(String persona, List<String> ids) {
    personaSites[persona] = ids;
    _adminChanged();
  }

  void setContent({
    String? newBannerAr,
    String? newBannerEn,
    bool? maintenance,
    bool? demo,
  }) {
    bannerAr = newBannerAr ?? bannerAr;
    bannerEn = newBannerEn ?? bannerEn;
    maintenanceNotice = maintenance ?? maintenanceNotice;
    demoNotice = demo ?? demoNotice;
    _adminChanged();
  }

  void resetContent() {
    quiz = [...kQuiz];
    personaSites = {
      for (final e in kPersonas.entries) e.key: [...e.value.ids]
    };
    bannerAr = 'رحلة عبر آلاف السنين من الحضارات';
    bannerEn = 'A journey through thousands of years of civilisation';
    maintenanceNotice = false;
    demoNotice = true;
    _adminChanged();
  }

  /// App Store 5.1.1(v) / Google Play account deletion: removes the server
  /// account (via the `delete_user` RPC when deployed) and every piece of
  /// personal data stored on this device, then returns to the login screen.
  Future<bool> deleteAccount() async {
    var serverDeleted = false;
    final c = _client;
    if (c != null && c.auth.currentSession != null) {
      try {
        await c.rpc('delete_user');
        serverDeleted = true;
      } catch (e) {
        debugPrint('[ERTH] delete_user RPC failed: $e');
      }
      try {
        await c.auth.signOut();
      } catch (_) {}
    }
    name = email = title = bio = license = city = specialization = '';
    persona = '';
    retakingQuiz = false;
    role = UserRole.tourist;
    loggedIn = false;
    tab = 0;
    try {
      final p = _prefs ??= await SharedPreferences.getInstance();
      for (final k in const [
        'loggedIn', 'role', 'name', 'email', 'title', 'bio', 'license',
        'city', 'specialization', 'quizPersona', 'notifications',
      ]) {
        await p.remove(k);
      }
    } catch (e) {
      debugPrint('[ERTH] local wipe failed: $e');
    }
    notifyListeners();
    return serverDeleted;
  }

  Future<void> _save() async {
    try {
      final p = _prefs ??= await SharedPreferences.getInstance();
      await p.setBool('dark', dark);
      await p.setBool('themeLight', light);
      await p.setString('lang', lang);
      await p.setBool('ar', ar);
      await p.setBool('notifications', notifications);
      await p.setBool('loggedIn', loggedIn);
      await p.setString('role', role.name);
      await p.setString('name', name);
      await p.setString('email', email);
      await p.setString('title', title);
      await p.setString('bio', bio);
      await p.setString('license', license);
      await p.setString('city', city);
      await p.setString('specialization', specialization);
      await p.setString('quizPersona', persona);
    } catch (e) {
      debugPrint('[ERTH] prefs save failed: $e');
    }
  }

  void toggleTheme() {
    light = !light;
    notifyListeners();
    _save();
  }

  void toggleDark() {
    dark = !dark;
    notifyListeners();
    _save();
  }

  void toggleLang() => setLang(ar ? 'en' : 'ar');

  void setLang(String code) {
    if (!kLangCodes.contains(code) || code == lang) return;
    lang = code;
    gLang = code;
    notifyListeners();
    _save();
  }

  /// Tourist quiz in the current language. Admin-edited questions (no longer
  /// matching the default) are shown exactly as the admin wrote them.
  List<(String, List<String>)> get localizedQuiz {
    final tq = kQuizI18n[lang];
    if (ar || tq == null) return quiz;
    return [
      for (var i = 0; i < quiz.length; i++)
        (i < kQuiz.length &&
                i < tq.length &&
                quiz[i].$1 == kQuiz[i].$1 &&
                quiz[i].$2.join('|') == kQuiz[i].$2.join('|'))
            ? tq[i]
            : quiz[i],
    ];
  }

  void setNotifications(bool v) {
    notifications = v;
    notifyListeners();
    _save();
  }

  /// True only the very first time (marks the install prompt as seen).
  Future<bool> consumeInstallPrompt() async {
    try {
      final p = _prefs ??= await SharedPreferences.getInstance();
      if (p.getBool('has_seen_install_prompt') ?? false) return false;
      await p.setBool('has_seen_install_prompt', true);
      return true;
    } catch (e) {
      debugPrint('[ERTH] install prompt flag failed: $e');
      return false;
    }
  }

  // ── auth ──
  /// Admin sign-in. Verifies against the real Supabase account for
  /// [kAdminEmail] when the backend is reachable; falls back to the local
  /// client-side credential check (see [kAdminEmail]) only when Supabase
  /// cannot be reached at all, so the demo/offline path keeps working.
  Future<String?> loginAdmin(String mail, String password) async {
    final c = _client;
    if (c != null) {
      try {
        final res =
            await c.auth.signInWithPassword(email: mail, password: password);
        if (mail.trim().toLowerCase() != kAdminEmail) {
          await c.auth.signOut();
          return t('هذا الحساب غير مخوّل كمدير نظام',
              'This account is not authorized as system admin');
        }
        final meta = res.user?.userMetadata ?? {};
        _enter(
          mail: mail,
          fullName: '${meta['full_name'] ?? t('مدير النظام', 'System admin')}',
          r: UserRole.admin,
          lic: '',
        );
        return null;
      } on AuthException catch (e) {
        return e.message;
      } catch (e) {
        debugPrint('[ERTH] admin login via Supabase unreachable, falling back: $e');
      }
    }
    if (!isAdminCredentials(mail, password)) {
      return t('بيانات مدير النظام غير صحيحة', 'Invalid administrator credentials');
    }
    _enterAdmin();
    return null;
  }

  void _enterAdmin() => _enter(
      mail: kAdminEmail,
      fullName: t('مدير النظام', 'System admin'),
      r: UserRole.admin,
      lic: '');

  Future<String?> login(String mail, String password, {String? username}) async {
    final uname = username?.trim() ?? '';
    final c = _client;
    if (c != null) {
      try {
        final res =
            await c.auth.signInWithPassword(email: mail, password: password);
        final meta = res.user?.userMetadata ?? {};
        _enter(
          mail: mail,
          fullName: uname.isNotEmpty
              ? uname
              : '${meta['full_name'] ?? mail.split('@').first}',
          r: meta['role'] == 'expert' ? UserRole.expert : UserRole.tourist,
          lic: '${meta['license'] ?? ''}',
          cityName: '${meta['city'] ?? city}',
          spec: '${meta['specialization'] ?? specialization}',
        );
        return null;
      } on AuthException catch (e) {
        return e.message;
      } catch (e) {
        debugPrint('[ERTH] login offline fallback: $e');
      }
    }
    _enter(
        mail: mail,
        fullName: uname.isNotEmpty
            ? uname
            : (name.isNotEmpty && email == mail ? name : mail.split('@').first),
        r: role,
        lic: license,
        cityName: city,
        spec: specialization);
    notice = t('تم الدخول محليًا (بدون اتصال بالخادم)',
        'Signed in locally (server unreachable)');
    return null;
  }

  Future<String?> signUp({
    required String mail,
    required String password,
    required String fullName,
    required UserRole r,
    required String lic,
    String cityName = '',
    String spec = '',
  }) async {
    final c = _client;
    if (c != null) {
      try {
        final res = await c.auth.signUp(
          email: mail,
          password: password,
          data: {
            'full_name': fullName,
            'role': r == UserRole.expert ? 'expert' : 'tourist',
            'license': lic,
            'city': cityName,
            'specialization': spec,
          },
        );
        _enter(
            mail: mail, fullName: fullName, r: r, lic: lic, cityName: cityName, spec: spec);
        if (res.session == null) {
          notice = t('تحقق من بريدك الإلكتروني لتأكيد الحساب',
              'Check your email to confirm your account');
        }
        return null;
      } on AuthException catch (e) {
        final limited = e.statusCode == '429' ||
            e.message.toLowerCase().contains('rate limit');
        if (!limited) return e.message;
        debugPrint('[ERTH] signup rate-limited, continuing locally: ${e.message}');
      } catch (e) {
        debugPrint('[ERTH] signup offline fallback: $e');
      }
    }
    _enter(
        mail: mail, fullName: fullName, r: r, lic: lic, cityName: cityName, spec: spec);
    notice = t('تم إنشاء الحساب محليًا (بدون اتصال بالخادم)',
        'Account created locally (server unreachable)');
    return null;
  }

  void quickDemo(UserRole r) {
    if (r == UserRole.admin) {
      _enterAdmin();
      return;
    }
    _enter(
      mail: r == UserRole.expert ? 'expert@erth.demo' : 'guest@erth.demo',
      fullName: r == UserRole.expert ? 'د. خبير مرمم' : 'زائر تجريبي',
      r: r,
      lic: r == UserRole.expert ? 'LY-CONS-0001' : '',
    );
  }

  void _enter({
    required String mail,
    required String fullName,
    required UserRole r,
    required String lic,
    String cityName = '',
    String spec = '',
  }) {
    city = cityName;
    specialization = spec;
    email = mail;
    name = fullName;
    role = r;
    license = lic;
    if (title.isEmpty || r == UserRole.admin || title == 'Administrator') {
      title = switch (r) {
        UserRole.expert => 'Conservator',
        UserRole.admin => 'Administrator',
        UserRole.tourist => 'Visitor',
      };
    }
    loggedIn = true;
    tab = 0;
    notifyListeners();
    _save();
    loadLogs();
  }

  /// Log out; optionally land on the Register tab (for "create another account").
  void logout({bool toSignup = false}) {
    startOnSignup = toSignup;
    try {
      _client?.auth.signOut();
    } catch (e) {
      debugPrint('[ERTH] signOut failed: $e');
    }
    loggedIn = false;
    tab = 0;
    notifyListeners();
    _save();
  }

  void updateProfile({
    required String newName,
    required String newEmail,
    required String newTitle,
    required String newBio,
    String? newCity,
    String? newSpec,
    String? newLicense,
  }) {
    city = newCity ?? city;
    specialization = newSpec ?? specialization;
    license = newLicense ?? license;
    name = newName;
    email = newEmail;
    title = newTitle;
    bio = newBio;
    notifyListeners();
    _save();
  }

  void setRole(UserRole r) {
    role = r;
    tab = 0;
    notifyListeners();
    _save();
  }

  Future<String?> changePassword(String newPassword) async {
    final c = _client;
    if (c == null || c.auth.currentSession == null) {
      return t('لا توجد جلسة نشطة على الخادم؛ سجّل الدخول بحساب حقيقي أولًا',
          'No active server session; sign in with a real account first');
    }
    try {
      await c.auth.updateUser(UserAttributes(password: newPassword));
      return null;
    } on AuthException catch (e) {
      return e.message;
    } catch (e) {
      debugPrint('[ERTH] change password failed: $e');
      return t('تعذر الاتصال بالخادم', 'Could not reach the server');
    }
  }

  // ── navigation / filters ──
  void setTab(int i) {
    tab = i;
    notifyListeners();
  }

  /// Bottom-nav index of the AI guide tab (the guide's only entry point).
  int get guideTab => role == UserRole.expert ? 5 : 2;

  /// Question to pre-send when the guide tab opens (e.g. from a site sheet).
  String? _guideQuestion;

  /// Switches to the guide tab, optionally asking [question] right away.
  void openGuide([String? question]) {
    _guideQuestion = question;
    setTab(guideTab);
  }

  /// Hands the pending question to the chat exactly once.
  String? takeGuideQuestion() {
    final q = _guideQuestion;
    _guideQuestion = null;
    return q;
  }

  void setQuery(String v) {
    query = v;
    notifyListeners();
  }

  void setCategory(String c) {
    category = c;
    notifyListeners();
  }

  void setSection(int v) {
    if (section == v) return;
    section = v;
    category = kAll;
    notifyListeners();
  }

  int sectionCount(int sec) =>
      sites.where((x) => x.isArtifact == (sec == 1)).length;

  List<HeritageSite> get filteredSites {
    final q = query.trim().toLowerCase();
    return sites.where((s) {
      if (s.isArtifact != (section == 1)) return false;
      final okCat = category == kAll || s.category == category;
      final okQ = q.isEmpty ||
          s.nameAr.contains(q) ||
          s.nameEn.toLowerCase().contains(q) ||
          s.regionAr.contains(q) ||
          s.regionEn.toLowerCase().contains(q);
      return okCat && okQ;
    }).toList();
  }

  int get approvedReports =>
      logs.where((l) => l.review == ReviewStatus.approved).length;
  int get pendingReports =>
      logs.where((l) => l.review == ReviewStatus.pending).length;
  int get activeReports =>
      logs.where((l) => l.review != ReviewStatus.archived).length;
  int get underTreatment =>
      sites.where((s) => s.status == Preservation.underTreatment).length;
  int get urgentAlerts =>
      sites.where((s) => s.status == Preservation.critical).length;

  // ── restoration logs (Supabase with local fallback) ──
  Future<void> loadLogs() async {
    final c = _client;
    if (c == null) {
      offline = true;
      notifyListeners();
      return;
    }
    loadingLogs = true;
    notifyListeners();
    try {
      final artifacts = await c.from('artifacts').select('id, name');
      final names = <String, String>{
        for (final a in (artifacts as List)) '${a['id']}': '${a['name']}',
      };
      final rows = await c
          .from('restoration_logs')
          .select()
          .order('created_at', ascending: false)
          .limit(50);
      final remote = (rows as List).map((r) {
        final en = names['${r['artifact_id']}'];
        final site = allSites.where((s) => s.nameEn == en).firstOrNull;
        return RestorationLog(
          siteName: site?.nameAr ?? en ?? 'موقع أثري',
          materials: '${r['chemical_materials'] ?? ''}',
          report: '${r['technical_report'] ?? ''}',
          createdAt:
              DateTime.tryParse('${r['created_at']}')?.toLocal() ?? DateTime.now(),
          synced: true,
        );
      }).toList();
      logs
        ..removeWhere((l) => l.synced)
        ..insertAll(0, remote);
      _applyReviews();
      offline = false;
    } catch (e) {
      debugPrint('[ERTH] fetch restoration_logs failed: $e');
      offline = true;
    }
    loadingLogs = false;
    notifyListeners();
  }

  Future<bool> addLog({
    required String siteName,
    required String materials,
    required String report,
  }) async {
    var synced = false;
    final c = _client;
    if (c != null) {
      try {
        String? artifactId;
        final needle = siteName.trim().toLowerCase();
        final match = allSites
            .where((s) =>
                s.nameAr == siteName.trim() || s.nameEn.toLowerCase() == needle)
            .firstOrNull;
        if (match != null) {
          final res = await c
              .from('artifacts')
              .select('id')
              .eq('name', match.nameEn)
              .limit(1);
          if ((res as List).isNotEmpty) artifactId = '${res.first['id']}';
        }
        await c.from('restoration_logs').insert({
          'artifact_id': artifactId,
          'expert_id': c.auth.currentUser?.id,
          'chemical_materials': materials,
          'technical_report': 'الموقع: $siteName\n$report',
        });
        synced = true;
      } catch (e) {
        debugPrint('[ERTH] insert restoration_logs failed: $e');
      }
    }
    logs.insert(
      0,
      RestorationLog(
        siteName: siteName,
        materials: materials,
        report: report,
        createdAt: DateTime.now(),
        synced: synced,
      ),
    );
    offline = !synced;
    notifyListeners();
    return synced;
  }
}

// ─────────────────────────────── App ────────────────────────────────────────

class ErthApp extends StatefulWidget {
  final AppState state;
  const ErthApp({super.key, required this.state});

  @override
  State<ErthApp> createState() => _ErthAppState();
}

class _ErthAppState extends State<ErthApp> {
  final _navKey = GlobalKey<NavigatorState>();
  Timer? _installTimer;

  AppState get state => widget.state;

  @override
  void initState() {
    super.initState();
    _installTimer = Timer(const Duration(milliseconds: 1500), _maybeShowInstall);
  }

  @override
  void dispose() {
    _installTimer?.cancel();
    super.dispose();
  }

  Future<void> _maybeShowInstall() async {
    if (pwaIsStandalone()) return;
    if (!await state.consumeInstallPrompt()) return;
    final ctx = _navKey.currentState?.overlay?.context;
    if (ctx == null || !ctx.mounted) return;
    showInstallSheet(ctx, state);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        gLight = state.light;
        gLang = state.lang;
        return MaterialApp(
        navigatorKey: _navKey,
        title: 'ERT',
        debugShowCheckedModeBanner: false,
        scrollBehavior: const _ErthScrollBehavior(),
        theme: buildTheme(),
        themeMode: ThemeMode.light,
        builder: (context, child) => Directionality(
          textDirection: state.ar ? TextDirection.rtl : TextDirection.ltr,
          child: HeritageBackdrop(child: child ?? const SizedBox.shrink()),
        ),
        home: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: state.loggedIn
              ? AppShell(key: const ValueKey('shell'), state: state)
              : AuthScreen(key: const ValueKey('auth'), state: state),
        ),
      );
      },
    );
  }
}

/// iOS-style bouncing scroll everywhere (also on Android and desktop web).
class _ErthScrollBehavior extends MaterialScrollBehavior {
  const _ErthScrollBehavior();

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) =>
      const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics());
}

// Language + theme controls shared by the AppBar and the auth screen.
List<Widget> topControls(BuildContext context, AppState s,
    {bool account = false}) {
  final narrow = MediaQuery.of(context).size.width < 720;
  final p = Pal.of(context);
  return [
    if (!pwaIsStandalone())
      narrow
          ? IconButton(
              tooltip: s.t('تنزيل التطبيق', 'Download app'),
              onPressed: () => installApp(context, s),
              icon: Icon(Icons.download_for_offline, color: p.accent),
            )
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: ActionChip(
                avatar: const Icon(Icons.download, size: 18, color: Colors.black),
                label: Text(s.t('تنزيل التطبيق', 'Download app'),
                    style: const TextStyle(
                        color: Colors.black, fontWeight: FontWeight.w700)),
                backgroundColor: p.accent,
                side: BorderSide.none,
                onPressed: () => installApp(context, s),
              ),
            ),
    ..._langTheme(s),
    if (account)
      PopupMenuButton<String>(
        tooltip: s.t('الحساب', 'Account'),
        icon: const Icon(Icons.account_circle),
        onSelected: (v) {
          if (v == 'register') {
            s.logout(toSignup: true);
          } else {
            s.logout();
          }
        },
        itemBuilder: (_) => [
          PopupMenuItem(
            enabled: false,
            child: Text(s.name.isEmpty ? s.email : s.name,
                style: const TextStyle(fontWeight: FontWeight.w800)),
          ),
          PopupMenuItem(
              value: 'switch',
              child: Text(s.t('تبديل الحساب', 'Switch account'))),
          PopupMenuItem(
              value: 'register',
              child: Text(s.t('إنشاء حساب جديد', 'Register new account'))),
          PopupMenuItem(
              value: 'logout', child: Text(s.t('تسجيل الخروج', 'Log out'))),
        ],
      ),
  ];
}

List<Widget> _langTheme(AppState s) => [
      LanguagePill(state: s),
      ThemeToggle(state: s),
    ];

/// Sun (in dark mode) / crescent moon (in light mode) pill.
class ThemeToggle extends StatelessWidget {
  final AppState state;
  final bool expanded;
  const ThemeToggle({super.key, required this.state, this.expanded = false});

  @override
  Widget build(BuildContext context) {
    final s = state;
    final toLight = !s.light;
    final label = toLight
        ? s.t('الوضع النهاري', 'Light mode')
        : s.t('الوضع الليلي', 'Dark mode');
    final wide = expanded || MediaQuery.of(context).size.width >= 720;
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 6),
      child: Tooltip(
        message: label,
        child: TapScale(
          onTap: s.toggleTheme,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: 34,
            padding: EdgeInsets.symmetric(horizontal: wide ? 12 : 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              gradient: toLight
                  ? const LinearGradient(colors: [Color(0xFFDFB142), kGold])
                  : const LinearGradient(colors: [Color(0xFF3A0D12), kWine]),
              border: Border.all(color: kGold.withValues(alpha: 0.7)),
              boxShadow: [
                BoxShadow(
                    color: kGold.withValues(alpha: 0.25), blurRadius: 10),
              ],
            ),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (c, a) => RotationTransition(
                    turns: Tween(begin: 0.6, end: 1.0).animate(a),
                    child: FadeTransition(opacity: a, child: c)),
                child: Icon(
                  toLight ? Icons.wb_sunny_rounded : Icons.dark_mode_rounded,
                  key: ValueKey(toLight),
                  size: 18,
                  color: toLight ? const Color(0xFF2B0805) : kGoldLight,
                ),
              ),
              if (wide) ...[
                const SizedBox(width: 6),
                Text(label,
                    style: appFont(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: toLight ? const Color(0xFF2B0805) : kGoldLight)),
              ],
            ]),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────── Auth ───────────────────────────────────────

class AuthScreen extends StatefulWidget {
  final AppState state;
  const AuthScreen({super.key, required this.state});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _pass = TextEditingController();
  final _license = TextEditingController();
  final _city = TextEditingController();
  final _confirm = TextEditingController();
  final _spec = TextEditingController();
  bool signup = false;
  bool busy = false;
  bool hide = true;
  UserRole role = UserRole.expert;
  String? error;

  AppState get s => widget.state;

  @override
  void initState() {
    super.initState();
    signup = s.startOnSignup;
    s.startOnSignup = false;
  }

  @override
  void dispose() {
    _city.dispose();
    _confirm.dispose();
    _spec.dispose();
    _name.dispose();
    _email.dispose();
    _pass.dispose();
    _license.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      busy = true;
      error = null;
    });
    final err = role == UserRole.admin
        ? await s.loginAdmin(_email.text.trim(), _pass.text)
        : signup
        ? await s.signUp(
            mail: _email.text.trim(),
            password: _pass.text,
            fullName: _name.text.trim(),
            r: role,
            lic: _license.text.trim(),
            cityName: _city.text.trim(),
            spec: _spec.text.trim(),
          )
        : await s.login(_email.text.trim(), _pass.text,
            username: _name.text.trim());
    if (!mounted) return;
    setState(() {
      busy = false;
      error = err;
    });
    if (err == null && s.notice != null) {
      final msg = s.notice!;
      s.notice = null;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    }
  }

  Widget _tab(String label, bool on, VoidCallback tap) {
    final p = Pal.of(context);
    return Expanded(
      child: InkWell(
        onTap: tap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            border: Border(
                bottom: BorderSide(
                    color: on ? p.primary : p.line, width: on ? 3 : 1)),
          ),
          child: Center(
            child: Text(label,
                style: TextStyle(
                    fontWeight: FontWeight.w800,
                    color: on ? p.primary : p.text2)),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    String? req(String? v) =>
        (v == null || v.trim().isEmpty) ? s.t('هذا الحقل مطلوب', 'Required') : null;
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Align(
              alignment: AlignmentDirectional.topEnd,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: topControls(context, s),
              ),
            ),
            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 460),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ErthLogo(
                        size: 96,
                        horizontal: false,
                        tagline: true,
                        onTap: () =>
                            Navigator.of(context).popUntil((r) => r.isFirst),
                      ),
                      const SizedBox(height: 28),
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: cardDeco(radius: 24).copyWith(
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black.withValues(alpha: 0.35),
                                blurRadius: 30,
                                offset: const Offset(0, 12)),
                          ],
                        ),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Row(children: [
                                _tab(s.t('تسجيل الدخول', 'Login'), !signup,
                                    () => setState(() => signup = false)),
                                if (role != UserRole.admin)
                                  _tab(s.t('إنشاء حساب جديد', 'Register'), signup,
                                      () => setState(() => signup = true)),
                              ]),
                              const SizedBox(height: 16),
                              SegmentedButton<UserRole>(
                                showSelectedIcon: false,
                                segments: [
                                  ButtonSegment(
                                      value: UserRole.expert,
                                      icon: const Icon(Icons.verified, size: 18),
                                      label: Text(
                                          s.t('خبير مرمم معتمد', 'Conservator'))),
                                  ButtonSegment(
                                      value: UserRole.admin,
                                      icon: const Icon(
                                          Icons.admin_panel_settings_outlined,
                                          size: 18),
                                      label: Text(s.t('مدير النظام', 'Admin'))),
                                ],
                                selected: {role},
                                onSelectionChanged: (v) => setState(() {
                                  role = v.first;
                                  error = null;
                                  if (role == UserRole.admin) signup = false;
                                }),
                              ),
                              if (role == UserRole.admin) ...[
                                const SizedBox(height: 12),
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: kGold.withValues(alpha: 0.10),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                        color: kGold.withValues(alpha: 0.4)),
                                  ),
                                  child: Row(children: [
                                    Icon(Icons.shield_outlined,
                                        color: inkGold, size: 20),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Text(
                                        s.t('أدخل بريد مدير النظام وكلمة المرور، أو استخدم زر الدخول السريع بالأسفل.',
                                            'Enter the administrator email and password, or use the quick login button below.'),
                                        style: captionStyle(12.5),
                                      ),
                                    ),
                                  ]),
                                ),
                              ],
                              const SizedBox(height: 14),
                              TextFormField(
                                controller: _name,
                                validator: signup ? req : null,
                                decoration: InputDecoration(
                                    labelText: s.t('اسم المستخدم', 'Username'),
                                    prefixIcon: const Icon(Icons.person_outline)),
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                controller: _email,
                                keyboardType: TextInputType.emailAddress,
                                validator: (v) =>
                                    (v == null || !v.contains('@') || !v.contains('.'))
                                        ? s.t('بريد إلكتروني غير صالح', 'Invalid email')
                                        : null,
                                decoration: InputDecoration(
                                    labelText: s.t('البريد الإلكتروني', 'Email'),
                                    prefixIcon: const Icon(Icons.mail_outline)),
                              ),
                              if (signup) ...[
                                const SizedBox(height: 12),
                                TextFormField(
                                  controller: _city,
                                  validator: req,
                                  decoration: InputDecoration(
                                      labelText: s.t('المدينة / الهاتف', 'City / phone'),
                                      prefixIcon: const Icon(Icons.location_city)),
                                ),
                              ],
                              const SizedBox(height: 12),
                              TextFormField(
                                controller: _pass,
                                obscureText: hide,
                                validator: (v) => (v == null || v.length < 6)
                                    ? s.t('6 أحرف على الأقل', 'At least 6 characters')
                                    : null,
                                decoration: InputDecoration(
                                  labelText: s.t('كلمة المرور', 'Password'),
                                  prefixIcon: const Icon(Icons.lock_outline),
                                  suffixIcon: IconButton(
                                    icon: Icon(hide
                                        ? Icons.visibility_off
                                        : Icons.visibility),
                                    onPressed: () => setState(() => hide = !hide),
                                  ),
                                ),
                              ),
                              if (signup) ...[
                                const SizedBox(height: 12),
                                TextFormField(
                                  controller: _confirm,
                                  obscureText: hide,
                                  validator: (v) => v != _pass.text
                                      ? s.t('كلمتا المرور غير متطابقتين',
                                          'Passwords do not match')
                                      : null,
                                  decoration: InputDecoration(
                                      labelText: s.t('تأكيد كلمة المرور', 'Confirm password'),
                                      prefixIcon: const Icon(Icons.lock_outline)),
                                ),
                              ],
                              if (signup && role == UserRole.expert) ...[
                                const SizedBox(height: 12),
                                TextFormField(
                                  controller: _spec,
                                  validator: req,
                                  decoration: InputDecoration(
                                      labelText: s.t('التخصص الدقيق', 'Academic specialization'),
                                      prefixIcon: const Icon(Icons.school_outlined)),
                                ),
                                const SizedBox(height: 12),
                                TextFormField(
                                  controller: _license,
                                  validator: req,
                                  decoration: InputDecoration(
                                      labelText: s.t('رقم العضوية / التصريح', 'Membership / license no.'),
                                      prefixIcon: const Icon(Icons.badge_outlined)),
                                ),
                              ],
                              if (error != null) ...[
                                const SizedBox(height: 10),
                                Text(error!,
                                    style: const TextStyle(color: Color(0xFFD64535))),
                              ],
                              const SizedBox(height: 18),
                              GoldButton(
                                  label: '',
                                  onPressed: busy ? null : _submit,
                                  child: busy
                                      ? const SizedBox(
                                          width: 22,
                                          height: 22,
                                          child: CircularProgressIndicator(
                                              strokeWidth: 2))
                                      : Text(
                                          signup
                                              ? s.t('إنشاء حساب', 'Create account')
                                              : s.t('دخول', 'Login'),
                                          style: appFont(
                                              color: kWine,
                                              fontWeight: FontWeight.w800,
                                              fontSize: 16)),
                              ),
                              const SizedBox(height: 10),
                              GlassButton(
                                onPressed: () => s.quickDemo(role),
                                icon: role == UserRole.admin
                                    ? Icons.admin_panel_settings
                                    : Icons.bolt,
                                label: role == UserRole.admin
                                    ? s.t('دخول سريع كمدير (لجنة التقييم)',
                                        'Demo admin quick login')
                                    : s.t('دخول سريع (تجريبي)', 'Quick demo access'),
                              ),
                              if (role != UserRole.admin) ...[
                                const SizedBox(height: 10),
                                // One-tap admin entry for the evaluation committee.
                                GlassButton(
                                  onPressed: () => s.quickDemo(UserRole.admin),
                                  icon: Icons.admin_panel_settings,
                                  label: s.t('دخول سريع: مدير النظام',
                                      'Quick login: System admin'),
                                ),
                              ],
                              const SizedBox(height: 12),
                              LegalLinks(state: s),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────── Shell ──────────────────────────────────────

class AppShell extends StatelessWidget {
  final AppState state;
  const AppShell({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final s = state;
    if (s.isAdmin) return AdminShell(state: s);
    final isExpert = s.role == UserRole.expert;
    final pages = isExpert
        ? <Widget>[
            HomeTab(state: s),
            SitesTab(state: s),
            ScannerTab(state: s),
            LogsTab(state: s),
            ForumTab(state: s),
            ChatSheet(state: s),
            AccountTab(state: s),
          ]
        : <Widget>[
            HomeTab(state: s),
            SitesTab(state: s),
            ChatSheet(state: s),
            ForumTab(state: s),
            AccountTab(state: s),
          ];
    final tabIndex = s.tab.clamp(0, pages.length - 1);
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 16,
        toolbarHeight: 68,
        title: ErthLogo(
          size: 40,
          onTap: () {
            // Close any open sheet/dialog and go back to the Home feed.
            Navigator.of(context).popUntil((r) => r.isFirst);
            s.setTab(0);
          },
        ),
        actions: topControls(context, s, account: true),
      ),
      body: SizedBox.expand(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1100),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 320),
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeInCubic,
              transitionBuilder: (child, anim) =>
                  FadeTransition(opacity: anim, child: child),
              child: KeyedSubtree(
                  key: ValueKey('${s.role.name}$tabIndex'), child: pages[tabIndex]),
            ),
          ),
        ),
      ),
      floatingActionButton: (isExpert && tabIndex == 3)
          ? SizedBox(
              width: 250,
              child: GoldButton(
                height: 50,
                label: s.t('إضافة تقرير ترميم فني', 'Add restoration report'),
                icon: Icons.add,
                onPressed: () => showAddLogSheet(context, s),
              ),
            )
          : null,
      bottomNavigationBar: GlossyNavFrame(
        child: NavigationBar(
        selectedIndex: tabIndex,
        onDestinationSelected: s.setTab,
        destinations: isExpert
            ? [
                NavigationDestination(
                    icon: const Icon(Icons.home_outlined),
                    selectedIcon: const Icon(Icons.home_outlined),
                    label: s.t('الرئيسية', 'Home')),
                NavigationDestination(
                    icon: const Icon(Icons.account_balance_outlined),
                    selectedIcon: const Icon(Icons.account_balance_outlined),
                    label: s.t('المواقع', 'Sites')),
                NavigationDestination(
                    icon: const Icon(Icons.crop_free),
                    selectedIcon: const Icon(Icons.crop_free),
                    label: s.t('التشخيص', 'Diagnosis')),
                NavigationDestination(
                    icon: const Icon(Icons.science_outlined),
                    selectedIcon: const Icon(Icons.science_outlined),
                    label: s.t('سجل الترميم', 'Logs')),
                NavigationDestination(
                    icon: forumNavIcon(s),
                    selectedIcon: forumNavIcon(s),
                    label: s.t('المنتدى', 'Forum')),
                NavigationDestination(
                    icon: const Icon(Icons.auto_awesome_outlined),
                    selectedIcon: const Icon(Icons.auto_awesome_outlined),
                    label: s.t('المرشد', 'Guide')),
                NavigationDestination(
                    icon: const Icon(Icons.person_outline),
                    selectedIcon: const Icon(Icons.person_outline),
                    label: s.t('الحساب', 'Account')),
              ]
            : [
                NavigationDestination(
                    icon: const Icon(Icons.home_outlined),
                    selectedIcon: const Icon(Icons.home_outlined),
                    label: s.t('الرئيسية', 'Home')),
                NavigationDestination(
                    icon: const Icon(Icons.account_balance_outlined),
                    selectedIcon: const Icon(Icons.account_balance_outlined),
                    label: s.t('المواقع', 'Explore')),
                NavigationDestination(
                    icon: const Icon(Icons.auto_awesome_outlined),
                    selectedIcon: const Icon(Icons.auto_awesome_outlined),
                    label: s.t('المرشد الذكي', 'AI guide')),
                NavigationDestination(
                    icon: forumNavIcon(s),
                    selectedIcon: forumNavIcon(s),
                    label: s.t('المنتدى', 'Forum')),
                NavigationDestination(
                    icon: const Icon(Icons.person_outline),
                    selectedIcon: const Icon(Icons.person_outline),
                    label: s.t('الحساب', 'Account')),
              ],
      ),
      ),
    );
  }
}

/// Bottom-nav frame: in light mode a frosted glossy-cream bar with a gold rule.
class GlossyNavFrame extends StatelessWidget {
  final Widget child;
  const GlossyNavFrame({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final bar = Container(
      decoration: BoxDecoration(
          border: Border(
              top: BorderSide(
                  color: gLight ? kGold : kGold.withValues(alpha: 0.25),
                  width: gLight ? 1.2 : 1))),
      child: child,
    );
    if (!gLight) return bar;
    // Solid translucent surface instead of a BackdropFilter blur: blurs over
    // scrolling content caused GPU memory spikes and crashes on iOS Safari.
    return ColoredBox(color: surfaceColor.withValues(alpha: 0.94), child: bar);
  }
}

/// Bottom scroll padding so the last card clears the bottom edge.
const double kFabClearance = 40;

// ─────────────────────────── Shared widgets ─────────────────────────────────

class _NoticeBanner extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String text;
  const _NoticeBanner(
      {required this.icon, required this.color, required this.text});

  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.45)),
        ),
        child: Row(children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: bodyStyle(13.5))),
        ]),
      );
}

class ReviewChip extends StatelessWidget {
  final ReviewStatus status;
  final bool ar;
  const ReviewChip(this.status, this.ar, {super.key});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: status.color.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: status.color.withValues(alpha: 0.6)),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(status.icon, size: 14, color: status.color),
          const SizedBox(width: 5),
          Text(status.label(ar),
              style: appFont(
                  fontSize: 12, fontWeight: FontWeight.w700, color: status.color)),
        ]),
      );
}

class _OfflineBanner extends StatelessWidget {
  final AppState s;
  const _OfflineBanner(this.s);

  @override
  Widget build(BuildContext context) {
    final p = Pal.of(context);
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: p.accent.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(children: [
        Icon(Icons.cloud_off, size: 18, color: p.accent),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
              s.t('وضع محلي: تُعرض بيانات تجريبية ولم تتم المزامنة مع الخادم.',
                  'Local mode: showing demo data, not synced with the server.'),
              style: const TextStyle(fontSize: 13)),
        ),
      ]),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final Preservation status;
  final bool ar;
  const _StatusBadge(this.status, this.ar);

  @override
  Widget build(BuildContext context) {
    final good = status == Preservation.good;
    return Pill(status.label(ar),
        border: good ? const Color(0xFF6FAF7A) : const Color(0xFFB8463A),
        textColor: good ? const Color(0xFFBFE3C4) : const Color(0xFFF2B3A9),
        fill: const Color(0xD91E0709));
  }
}

class _TouristTag extends StatelessWidget {
  final String text;
  const _TouristTag(this.text);

  @override
  Widget build(BuildContext context) => Pill.unesco(text);
}

class _Illustration extends StatelessWidget {
  final HeritageSite site;
  const _Illustration(this.site);

  @override
  Widget build(BuildContext context) {
    final p = Pal.of(context);
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [heroTop, p.bg],
        ),
      ),
      child: const Stack(
        alignment: Alignment.center,
        children: [
          Opacity(opacity: 0.8, child: ArchEmblem(size: 96)),
        ],
      ),
    );
  }
}

/// Scale-down physics on press, for immediate tactile feedback.
class TapScale extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double scale;
  const TapScale({super.key, required this.child, this.onTap, this.scale = 0.96});

  @override
  State<TapScale> createState() => _TapScaleState();
}

class _TapScaleState extends State<TapScale> {
  bool down = false;

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: (_) => setState(() => down = true),
      onPointerUp: (_) => setState(() => down = false),
      onPointerCancel: (_) => setState(() => down = false),
      child: AnimatedScale(
        scale: down ? widget.scale : 1,
        duration: const Duration(milliseconds: 110),
        curve: Curves.easeOut,
        child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.onTap,
            child: widget.child),
      ),
    );
  }
}

/// Fade + slide-up entrance, delayed by [index] for a staggered cascade.
class StaggerIn extends StatefulWidget {
  final int index;
  final Widget child;
  const StaggerIn({super.key, required this.index, required this.child});

  @override
  State<StaggerIn> createState() => _StaggerInState();
}

class _StaggerInState extends State<StaggerIn>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 520));
  Timer? _t;

  @override
  void initState() {
    super.initState();
    _t = Timer(Duration(milliseconds: 70 * math.min(widget.index, 10)), () {
      if (mounted) _c.forward();
    });
  }

  @override
  void dispose() {
    _t?.cancel();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final a = CurvedAnimation(parent: _c, curve: Curves.easeOutCubic);
    return FadeTransition(
      opacity: a,
      child: SlideTransition(
        position: Tween(begin: const Offset(0, 0.12), end: Offset.zero).animate(a),
        child: widget.child,
      ),
    );
  }
}

class SiteImage extends StatelessWidget {
  final HeritageSite site;

  /// Hero scope: must be unique per visible list so tags never collide.
  final String scope;

  /// Cards and lists use the 500px source; the site page uses 960px.
  final bool small;
  const SiteImage(this.site, {super.key, this.scope = '', this.small = false});

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'site-$scope${site.id}',
      child: NetPhoto(
        small ? smallPhoto(site.image) : site.image,
        cacheWidth: 700,
        placeholder: (_) => _Illustration(site),
      ),
    );
  }
}

class SiteCard extends StatefulWidget {
  final HeritageSite site;
  final AppState state;
  final String scope;
  const SiteCard(
      {super.key, required this.site, required this.state, this.scope = ''});

  @override
  State<SiteCard> createState() => _SiteCardState();
}

class _SiteCardState extends State<SiteCard> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    final p = Pal.of(context);
    final s = widget.site;
    final ar = widget.state.ar;
    return RepaintBoundary(
      child: MouseRegion(
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      child: AnimatedScale(
        scale: hover ? 1.02 : 1,
        duration: const Duration(milliseconds: 180),
        child: TapScale(
          scale: 0.97,
          onTap: () => showSiteSheet(context, widget.state, s, scope: widget.scope),
          child: Container(
            decoration: BoxDecoration(
              color: p.card,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                  color: kGold.withValues(alpha: hover ? 0.55 : 0.3)),
              // No blurred shadow at rest: it was repainted for every card
              // while scrolling on phones. Hover (desktop only) keeps it.
              boxShadow: hover
                  ? [
                      BoxShadow(
                          color: Colors.black.withValues(alpha: 0.22),
                          blurRadius: 18,
                          offset: const Offset(0, 6)),
                    ]
                  : null,
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Stack(fit: StackFit.expand, children: [
                    SiteImage(s, scope: widget.scope, small: true),
                    PositionedDirectional(
                        top: 10,
                        start: 10,
                        child: widget.state.isExpertRole
                            ? _StatusBadge(s.status, ar)
                            : _TouristTag(widget.state.touristTags(s).first)),
                    if (s.unesco && widget.state.isExpertRole)
                      PositionedDirectional(
                        top: 10,
                        end: 10,
                        child: Pill.unesco(ar ? 'اليونسكو' : L('UNESCO')),
                      ),
                  ]),
                ),
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.name(ar),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontSize: 17, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 2),
                      Text('${s.civ(ar)} • ${s.era(ar)}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: p.text2, fontSize: 12)),
                      const SizedBox(height: 8),
                      Row(children: [
                        Icon(Icons.place, size: 15, color: p.accent),
                        const SizedBox(width: 4),
                        Expanded(
                            child: Text(s.region(ar),
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 12))),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: p.primary.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                              catLabel(s.category, ar),
                              style: TextStyle(fontSize: 11, color: inkGold)),
                        ),
                      ]),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
    );
  }
}

void showSiteSheet(BuildContext context, AppState state, HeritageSite s,
    {String scope = ''}) {
  final p = Pal.of(context);
  final ar = state.ar;
  Navigator.of(context).push(PageRouteBuilder<void>(
    transitionDuration: const Duration(milliseconds: 450),
    reverseTransitionDuration: const Duration(milliseconds: 350),
    pageBuilder: (sheetCtx, _, __) => Scaffold(
      backgroundColor: p.bg,
      appBar: AppBar(
        backgroundColor: p.bg,
        title: Text(s.name(ar),
            style: const TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 820),
          child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: SizedBox(height: 260, child: SiteImage(s, scope: scope)),
          ),
          const SizedBox(height: 16),
          Row(children: [
            Expanded(
              child: Text(s.name(ar),
                  style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
            ),
            if (state.isExpertRole) _StatusBadge(s.status, ar),
          ]),
          const SizedBox(height: 10),
          Wrap(spacing: 8, runSpacing: 8, children: [
            if (!state.isExpertRole)
              for (final tg in state.touristTags(s))
                Chip(
                    avatar: Icon(Icons.verified, size: 16, color: p.accent),
                    label: Text(tg)),
            ActionChip(
                avatar: Icon(Icons.place, size: 16, color: p.accent),
                label: Text(s.region(ar)),
                onPressed: () => openSiteInMaps(context, s, ar)),
            Chip(label: Text(catLabel(s.category, ar))),
            Chip(
                avatar: Icon(Icons.schedule, size: 16, color: p.accent),
                label: Text(s.era(ar))),
            Chip(
                avatar: Icon(Icons.history_edu, size: 16, color: p.accent),
                label: Text(s.civ(ar))),
            Chip(
                avatar: Icon(Icons.explore_outlined, size: 16, color: p.accent),
                label: Text(s.zoneLabel(ar))),
            Chip(
                avatar: Icon(s.unesco ? Icons.public : Icons.flag_outlined,
                    size: 16, color: p.accent),
                label: Text(s.classification(ar))),
            ActionChip(
                avatar: Icon(Icons.my_location, size: 16, color: p.accent),
                label: Text(
                    '${s.lat.toStringAsFixed(4)}°N, ${s.lon.toStringAsFixed(4)}°E'),
                onPressed: () => openSiteInMaps(context, s, ar)),
          ]),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton.tonalIcon(
              onPressed: () => openSiteInMaps(context, s, ar),
              icon: const Icon(Icons.map_outlined),
              label: Text(ar ? 'الموقع' : 'Location'),
            ),
          ),
          if (s.zone == 1) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: p.accent.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: p.accent.withValues(alpha: 0.25)),
              ),
              child: Row(children: [
                Icon(Icons.info_outline, size: 18, color: p.accent),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    ar
                        ? 'ملاحظة: يُرجى التحقق محليًا من حالة الطرق وإمكانية الزيارة قبل السفر إلى مواقع الجنوب الليبي.'
                        : 'Note: please check road conditions and access locally before travelling to sites in southern Libya.',
                    style: TextStyle(fontSize: 12.5, height: 1.6, color: p.text2),
                  ),
                ),
              ]),
            ),
          ],
          const SizedBox(height: 16),
          _GalleryStrip(site: s, ar: ar),
          const SizedBox(height: 16),
          Text(ar ? 'القصة والتراث' : 'Story & heritage',
              style: TextStyle(
                  fontSize: 18, fontWeight: FontWeight.w800, color: inkGold)),
          const SizedBox(height: 8),
          if (kNarratives[s.id] case final n?)
            _NarrativeView(n: n, ar: ar)
          else
            Text(s.story(ar), style: const TextStyle(height: 1.8, fontSize: 15)),
          if (kRichStory[s.id] case final sections?)
            for (var i = 0; i < sections.length && i < kStoryHeadings.length; i++)
              Padding(
                padding: const EdgeInsets.only(top: 18),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Container(
                            width: 4,
                            height: 20,
                            decoration: BoxDecoration(
                                color: p.accent,
                                borderRadius: BorderRadius.circular(2))),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                              ar
                                  ? kStoryHeadings[i].$1
                                  : L(kStoryHeadings[i].$2),
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  color: inkGold)),
                        ),
                      ]),
                      const SizedBox(height: 6),
                      Text(ar ? sections[i].$1 : sections[i].$2,
                          style: const TextStyle(height: 1.8, fontSize: 15)),
                    ]),
              ),
          const SizedBox(height: 20),
          Text(
              state.isExpertRole
                  ? (ar ? 'تاريخ الموقع والترميم' : 'Site & restoration history')
                  : (ar ? 'تاريخ الموقع' : 'Site timeline'),
              style: TextStyle(
                  fontSize: 18, fontWeight: FontWeight.w800, color: inkGold)),
          const SizedBox(height: 12),
          for (final h in s.history)
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Column(children: [
                  Container(
                      width: 12,
                      height: 12,
                      decoration:
                          BoxDecoration(color: p.primary, shape: BoxShape.circle)),
                  Container(width: 2, height: 28, color: p.line),
                ]),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(h.$1,
                          style: TextStyle(
                              fontWeight: FontWeight.w700, color: p.accent)),
                      Text(ar ? h.$2 : h.$3),
                    ],
                  ),
                ),
              ]),
            ),
          const SizedBox(height: 8),
          _VideoSection(site: s, ar: ar),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () {
              Navigator.of(sheetCtx).pop();
              state.openGuide(ar
                    ? 'حدثني عن ${s.nameAr} وأهم ما يميزها'
                    : 'Tell me about ${s.nameEn} and what makes it special');
            },
            icon: const Icon(Icons.auto_awesome),
            label: Text(ar ? 'اسأل المرشد الذكي عن هذا الموقع' : 'Ask the AI guide about this site'),
          ),
        ],
      ),
        ),
      ),
    ),
    transitionsBuilder: (_, anim, __, child) =>
        FadeTransition(opacity: anim, child: child),
  ));
}

// ───────────────────── Gallery & videos (site sheet) ────────────────────────

/// Hook → story → what you'll see → surprising fact → visiting tips.
class _NarrativeView extends StatelessWidget {
  final SiteNarrative n;
  final bool ar;
  const _NarrativeView({required this.n, required this.ar});

  @override
  Widget build(BuildContext context) {
    String pick((String, String) x) => ar ? x.$1 : L(x.$2);
    const icons = [
      Icons.menu_book_outlined,
      Icons.visibility_outlined,
      Icons.auto_awesome,
      Icons.tips_and_updates_outlined,
    ];
    final beats = [n.story, n.see, n.fact, n.tips];
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(
        width: double.infinity,
        padding: const EdgeInsetsDirectional.fromSTEB(14, 10, 12, 10),
        decoration: BoxDecoration(
          border: BorderDirectional(start: BorderSide(color: kGold, width: 3)),
          color: kGold.withValues(alpha: 0.07),
        ),
        child: Text(pick(n.hook),
            style: titleStyle(16.5).copyWith(height: 1.7, color: inkGold)),
      ),
      for (var i = 0; i < beats.length; i++)
        Padding(
          padding: const EdgeInsets.only(top: 14),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Icon(icons[i], size: 18, color: inkGold),
              const SizedBox(width: 8),
              Text(ar ? kNarrativeHeadings[i].$1 : L(kNarrativeHeadings[i].$2),
                  style: titleStyle(15.5)),
            ]),
            const SizedBox(height: 4),
            Text(pick(beats[i]), style: bodyStyle(15).copyWith(height: 1.8)),
          ]),
        ),
    ]);
  }
}

class _GalleryStrip extends StatelessWidget {
  final HeritageSite site;
  final bool ar;
  const _GalleryStrip({required this.site, required this.ar});

  @override
  Widget build(BuildContext context) {
    final p = Pal.of(context);
    final photos = site.photos;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Icon(Icons.photo_library_outlined, size: 20, color: inkGold),
        const SizedBox(width: 8),
        Text(ar ? 'معرض الصور' : L('Photo gallery'),
            style: TextStyle(
                fontSize: 18, fontWeight: FontWeight.w800, color: inkGold)),
        const SizedBox(width: 8),
        Text('${photos.length}', style: TextStyle(color: p.text2)),
      ]),
      const SizedBox(height: 10),
      SizedBox(
        height: 150,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: photos.length,
          addAutomaticKeepAlives: false,
          separatorBuilder: (_, __) => const SizedBox(width: 10),
          itemBuilder: (ctx, i) => RepaintBoundary(
            child: InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () => _openLightbox(ctx, site, photos, i, ar),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: SizedBox(
                  width: 210,
                  child: Stack(fit: StackFit.expand, children: [
                    NetPhoto(smallPhoto(photos[i]),
                        cacheWidth: 320,
                        placeholder: (_) => _Illustration(site)),
                    PositionedDirectional(
                      start: 0,
                      end: 0,
                      bottom: 0,
                      child: DecoratedBox(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Color(0x00000000), Color(0xCC000000)],
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(8, 14, 8, 6),
                          child: Text(photoCaption(photos[i], site, ar),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700)),
                        ),
                      ),
                    ),
                  ]),
                ),
              ),
            ),
          ),
        ),
      ),
    ]);
  }
}

void _openLightbox(BuildContext context, HeritageSite site, List<String> photos,
    int start, bool ar) {
  showDialog<void>(
    context: context,
    barrierColor: Colors.black,
    builder: (ctx) => _PhotoLightbox(
        site: site, photos: photos, start: start, ar: ar),
  );
}

/// Full-screen swipeable viewer: one decoded page at a time (plus its
/// neighbours), each capped at 1000px wide, with caption and counter.
class _PhotoLightbox extends StatefulWidget {
  final HeritageSite site;
  final List<String> photos;
  final int start;
  final bool ar;
  const _PhotoLightbox(
      {required this.site,
      required this.photos,
      required this.start,
      required this.ar});

  @override
  State<_PhotoLightbox> createState() => _PhotoLightboxState();
}

class _PhotoLightboxState extends State<_PhotoLightbox> {
  late final PageController _ctrl = PageController(initialPage: widget.start);
  late int _i = widget.start;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _go(int d) {
    final n = (_i + d).clamp(0, widget.photos.length - 1);
    _ctrl.animateToPage(n,
        duration: const Duration(milliseconds: 280), curve: Curves.easeOut);
  }

  @override
  Widget build(BuildContext context) {
    final photos = widget.photos;
    final wide = MediaQuery.of(context).size.width > 700;
    return Dialog.fullscreen(
      backgroundColor: Colors.black,
      child: Stack(children: [
        PageView.builder(
          controller: _ctrl,
          itemCount: photos.length,
          allowImplicitScrolling: false,
          onPageChanged: (i) => setState(() => _i = i),
          itemBuilder: (_, i) => InteractiveViewer(
            minScale: 1,
            maxScale: 4,
            child: Center(
              child: NetPhoto(
                photos[i],
                cacheWidth: 1000,
                fit: BoxFit.contain,
                placeholder: (_) => const Center(
                    child: CircularProgressIndicator(color: kGold)),
                error: (_) => Column(mainAxisSize: MainAxisSize.min, children: [
                  SizedBox(
                      width: 220, height: 160, child: _Illustration(widget.site)),
                  const SizedBox(height: 10),
                  Text(widget.ar ? 'تعذّر تحميل الصورة' : 'Photo unavailable',
                      style: const TextStyle(color: Colors.white70)),
                ]),
              ),
            ),
          ),
        ),
        PositionedDirectional(
          start: 0,
          end: 0,
          bottom: 0,
          child: DecoratedBox(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x00000000), Color(0xE6000000)],
              ),
            ),
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 36, 20, 18),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Text(photoCaption(photos[_i], widget.site, widget.ar),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w800)),
                  const SizedBox(height: 4),
                  Text('${widget.site.name(widget.ar)} • ${_i + 1} / ${photos.length}',
                      style: const TextStyle(color: kGoldLight, fontSize: 12.5)),
                  const SizedBox(height: 4),
                  Text(photoCredit(photos[_i]),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.white54, fontSize: 10.5)),
                ]),
              ),
            ),
          ),
        ),
        if (wide && _i > 0)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: IconButton.filledTonal(
                  onPressed: () => _go(-1),
                  icon: const Icon(Icons.chevron_left)),
            ),
          ),
        if (wide && _i < photos.length - 1)
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: IconButton.filledTonal(
                  onPressed: () => _go(1),
                  icon: const Icon(Icons.chevron_right)),
            ),
          ),
        PositionedDirectional(
          top: 12,
          end: 12,
          child: SafeArea(
            child: IconButton.filledTonal(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.close),
            ),
          ),
        ),
      ]),
    );
  }
}

/// Opens Google Maps (native app on iOS/Android, new tab on desktop) at the
/// site's exact GPS coordinates.
Future<void> openSiteInMaps(BuildContext context, HeritageSite site, bool ar) async {
  final uri = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=${site.lat},${site.lon}');
  final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
  if (!ok && context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(ar ? 'تعذر فتح خرائط Google' : 'Could not open Google Maps')));
  }
}

class _VideoSection extends StatelessWidget {
  final HeritageSite site;
  final bool ar;
  const _VideoSection({required this.site, required this.ar});

  @override
  Widget build(BuildContext context) {
    final p = Pal.of(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Icon(Icons.smart_display_outlined, size: 20, color: inkGold),
        const SizedBox(width: 8),
        Text(ar ? 'فيديوهات وثائقية' : 'Documentary videos',
            style: TextStyle(
                fontSize: 18, fontWeight: FontWeight.w800, color: inkGold)),
      ]),
      const SizedBox(height: 10),
      for (final v in site.videos)
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Material(
            color: p.card,
            borderRadius: BorderRadius.circular(16),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () => openYouTube(context, v.$3, ar: ar, title: ar ? v.$1 : v.$2),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(color: p.line),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: p.primary,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(Icons.play_arrow_rounded, color: p.accent, size: 34),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(ar ? v.$1 : v.$2,
                              style: const TextStyle(
                                  fontWeight: FontWeight.w700, fontSize: 15)),
                          const SizedBox(height: 2),
                          Text('YouTube',
                              style: TextStyle(color: p.text2, fontSize: 12)),
                        ]),
                  ),
                  Icon(
                      youTubeVideoId(v.$3) != null
                          ? Icons.play_circle_outline
                          : Icons.open_in_new,
                      size: 18,
                      color: p.text2),
                ]),
              ),
            ),
          ),
        ),
    ]);
  }
}

// ─────────────────────────────── Home ───────────────────────────────────────

class HomeTab extends StatelessWidget {
  final AppState state;
  const HomeTab({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final s = state;
    final p = Pal.of(context);
    final isExpert = s.role == UserRole.expert;
    final unesco = s.sites.where((x) => x.unesco).length;
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: kGold.withValues(alpha: 0.35)),
            gradient: LinearGradient(
              begin: AlignmentDirectional.topStart,
              end: AlignmentDirectional.bottomEnd,
              colors: [heroTop, surfaceColor],
            ),
          ),
          child: Row(children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(s.t('مرحبًا', 'Welcome'), style: captionStyle(14)),
                Calligraphy(
                    s.name.isEmpty ? s.t('زائر', 'Guest') : s.name, size: 34),
                const SizedBox(height: 6),
                Text(
                    isExpert
                        ? s.t('لوحة متابعة أعمال الترميم',
                            'Restoration dashboard')
                        : s.t(s.bannerAr, s.bannerEn),
                    style: bodyStyle(14)),
              ]),
            ),
            const SizedBox(width: 12),
            const ArchEmblem(size: 70),
          ]),
        ),
        const SizedBox(height: 18),
        DailySpotlightCard(state: s),
        WisdomCard(state: s),
        if (s.maintenanceNotice)
          _NoticeBanner(
              icon: Icons.construction,
              color: const Color(0xFFD9772F),
              text: s.t('التطبيق في وضع الصيانة: قد تتأخر بعض التحديثات مؤقتًا.',
                  'Maintenance mode: some updates may be temporarily delayed.')),
        if (s.demoNotice)
          _NoticeBanner(
              icon: Icons.info_outline,
              color: kGold,
              text: s.t('نسخة تقييم تجريبية: بعض البيانات والنتائج للعرض فقط.',
                  'Evaluation build: some data and results are for demonstration only.')),
        if (s.offline) _OfflineBanner(s),
        if (!isExpert)
          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            alignment: Alignment.topCenter,
            child: s.showQuiz
                ? Padding(
                    padding: const EdgeInsets.only(bottom: 18),
                    child: HeritageQuizCard(state: s))
                : s.quizDone
                    ? Padding(
                        padding: const EdgeInsets.only(bottom: 18),
                        child: _Recommendations(state: s))
                    : const SizedBox.shrink(),
          ),
        if (!isExpert) DiscoveryEntryCard(state: s),
        LayoutBuilder(builder: (context, c) {
          final cards = isExpert
              ? [
                  _Kpi(s.t('تقارير معتمدة', 'Approved reports'),
                      '${s.approvedReports}', Icons.verified, p.accent),
                  _Kpi(s.t('مواقع قيد المعالجة', 'Sites in treatment'),
                      '${s.underTreatment}', Icons.construction, const Color(0xFFD9772F)),
                  _Kpi(s.t('تنبيهات طارئة', 'Urgent alerts'), '${s.urgentAlerts}',
                      Icons.warning_amber_rounded, const Color(0xFFD64535)),
                ]
              : [
                  _Kpi(s.t('موقعًا في الدليل', 'Sites in catalog'),
                      '${s.sites.length}', Icons.account_balance, p.primary),
                  _Kpi(s.t('مواقع اليونسكو', 'UNESCO sites'), '$unesco',
                      Icons.public, p.accent),
                  _Kpi(s.t('قصص وتواريخ', 'Stories'), '${s.sites.length}',
                      Icons.menu_book, const Color(0xFF4E9A5C)),
                ];
          return c.maxWidth > 640
              ? Row(children: [for (final k in cards) Expanded(child: k)])
              : Column(children: cards);
        }),
        if (isExpert) ...[
          const SizedBox(height: 8),
          FilledButton.icon(
            style: FilledButton.styleFrom(
                backgroundColor: p.accent,
                foregroundColor: Colors.black,
                minimumSize: const Size.fromHeight(50)),
            onPressed: () => s.setTab(2),
            icon: const Icon(Icons.document_scanner),
            label: Text(s.t('تشخيص حالة الأثر', 'Artifact diagnosis'),
                style: const TextStyle(fontWeight: FontWeight.w800)),
          ),
        ],
        const SizedBox(height: 22),
        Text(
            isExpert
                ? s.t('مواقع تحتاج اهتمامًا', 'Sites needing attention')
                : s.t('مواقع مميزة', 'Featured sites'),
            style: titleStyle(21)),
        const SizedBox(height: 12),
        SizedBox(
          height: 300,
          child: Builder(builder: (context) {
            final featured = (isExpert
                    ? s.sites.where((x) =>
                        x.status == Preservation.critical ||
                        x.status == Preservation.underTreatment)
                    : s.sites.where((x) => x.unesco))
                .toList();
            // Lazy: cards (and their photos) build only when scrolled in.
            return ListView.builder(
              scrollDirection: Axis.horizontal,
              addAutomaticKeepAlives: false,
              itemExtent: 270,
              itemCount: featured.length,
              itemBuilder: (_, i) => Padding(
                padding: const EdgeInsetsDirectional.only(end: 14),
                child: SiteCard(site: featured[i], state: s, scope: 'f'),
              ),
            );
          }),
        ),
        const SizedBox(height: 14),
        FilledButton.tonalIcon(
          onPressed: () => s.setTab(1),
          icon: const Icon(Icons.search),
          label: Text(s
              .t('استعرض جميع المواقع الـ {n}', 'Browse all {n} sites')
              .replaceAll('{n}', '${s.sites.length}')),
        ),
        const SizedBox(height: kFabClearance),
      ],
    );
  }
}

class HeritageQuizCard extends StatefulWidget {
  final AppState state;
  const HeritageQuizCard({super.key, required this.state});

  @override
  State<HeritageQuizCard> createState() => _HeritageQuizCardState();
}

class _HeritageQuizCardState extends State<HeritageQuizCard> {
  int q = 0;
  final List<String> answers = [];

  void _pick(String letter) {
    if (q + 1 < widget.state.quiz.length) {
      setState(() {
        answers.add(letter);
        q++;
      });
    } else {
      widget.state.completeQuiz([...answers, letter]);
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = Pal.of(context);
    final s = widget.state;
    final quiz = s.localizedQuiz;
    final item = quiz[q];
    const letters = ['A', 'B', 'C', 'D'];
    final marks = s.ar ? const ['أ', 'ب', 'ج', 'د'] : letters;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: p.card,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: p.accent.withValues(alpha: 0.6), width: 1.5),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 14,
              offset: const Offset(0, 6)),
        ],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(Icons.quiz, color: p.accent),
          const SizedBox(width: 8),
          Expanded(
            child: Text(s.t('استبيان الاهتمامات الأثرية', 'Heritage interests quiz'),
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.w800, color: inkGold)),
          ),
          if (widget.state.retakingQuiz)
            TextButton(
                onPressed: s.cancelQuiz, child: Text(s.t('إلغاء', 'Cancel'))),
        ]),
        const SizedBox(height: 10),
        Row(children: [
          Text(
              s
                  .t('السؤال {q} من {n}', 'Question {q} of {n}')
                  .replaceAll('{q}', '${q + 1}')
                  .replaceAll('{n}', '${quiz.length}'),
              style: TextStyle(color: p.text2, fontSize: 12)),
          const SizedBox(width: 12),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: TweenAnimationBuilder<double>(
                tween: Tween(end: (q + 1) / quiz.length),
                duration: const Duration(milliseconds: 350),
                builder: (_, v, __) => LinearProgressIndicator(
                    value: v, minHeight: 7, color: p.accent, backgroundColor: p.line),
              ),
            ),
          ),
        ]),
        const SizedBox(height: 16),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          transitionBuilder: (c, a) => FadeTransition(
              opacity: a,
              child: SlideTransition(
                  position: Tween(begin: const Offset(0.06, 0), end: Offset.zero)
                      .animate(a),
                  child: c)),
          child: Column(
            key: ValueKey(q),
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                  '${s.t('س{q}', 'Q{q}').replaceAll('{q}', '${q + 1}')}: ${item.$1}',
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w800, height: 1.5)),
              const SizedBox(height: 12),
              for (var i = 0; i < 4; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: TapScale(
                    scale: 0.97,
                    onTap: () => _pick(letters[i]),
                    child: Material(
                      color: p.bg,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                          side: BorderSide(color: p.line)),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () => _pick(letters[i]),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 14),
                          child: Row(children: [
                      CircleAvatar(
                          radius: 13,
                          backgroundColor: p.primary.withValues(alpha: 0.12),
                          child: Text(marks[i],
                              style: TextStyle(
                                  fontSize: 12,
                                  color: inkGold,
                                  fontWeight: FontWeight.w800))),
                      const SizedBox(width: 10),
                      Expanded(
                          child: Text(item.$2[i],
                              style: TextStyle(color: p.text, height: 1.4))),
                    ]),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ]),
    );
  }
}

class _Recommendations extends StatelessWidget {
  final AppState state;
  const _Recommendations({required this.state});

  @override
  Widget build(BuildContext context) {
    final p = Pal.of(context);
    final per = kPersonas[state.persona]!;
    final sites = [
      for (final id in state.personaSites[state.persona] ?? const <String>[])
        if (state.siteById(id) case final x?) x
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: p.accent.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(children: [
          Icon(per.icon, color: p.primary, size: 30),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(
                  '${state.t('شخصيتك الأثرية: ', 'Your heritage persona: ')}${personaName(state.persona)}',
                  style: const TextStyle(fontWeight: FontWeight.w800)),
              TextButton.icon(
                style: TextButton.styleFrom(
                    padding: EdgeInsets.zero, minimumSize: const Size(0, 30)),
                onPressed: state.resetQuiz,
                icon: const Icon(Icons.refresh, size: 16),
                label: Text(state.t('إعادة تحديد اهتماماتي', 'Retake my interests')),
              ),
            ]),
          ),
        ]),
      ),
      const SizedBox(height: 16),
      Text(state.t('موصى به لك', 'Recommended for You'),
          style: TextStyle(
              fontSize: 12, fontWeight: FontWeight.w700, color: p.accent)),
      const SizedBox(height: 2),
      Text(personaTitle(state.persona),
          style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800)),
      const SizedBox(height: 12),
      SizedBox(
        height: 300,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          addAutomaticKeepAlives: false,
          itemExtent: 270,
          itemCount: sites.length,
          itemBuilder: (_, i) => Padding(
            padding: const EdgeInsetsDirectional.only(end: 14),
            child: SiteCard(site: sites[i], state: state, scope: 'r'),
          ),
        ),
      ),
    ]);
  }
}

class _Kpi extends StatelessWidget {
  final String label, value;
  final IconData icon;
  final Color color;
  const _Kpi(this.label, this.value, this.icon, this.color);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, left: 6, right: 6),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        decoration: cardDeco(),
        child: Column(children: [
          GoldNumber(value),
          const SizedBox(height: 6),
          Text(label, textAlign: TextAlign.center, style: captionStyle(13)),
        ]),
      ),
    );
  }
}

// ─────────────────────────────── Sites ──────────────────────────────────────

class SitesTab extends StatelessWidget {
  final AppState state;
  const SitesTab({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final s = state;
    final p = Pal.of(context);
    final sites = s.filteredSites;
    final art = s.section == 1;
    final cats = [kAll, ...(art ? kArtifactCats : kSiteCats)];
    return Column(children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
        child: SizedBox(
          width: double.infinity,
          child: SegmentedButton<int>(
            showSelectedIcon: false,
            segments: [
              ButtonSegment(
                  value: 0,
                  icon: const Icon(Icons.account_balance),
                  label: Text(
                      '${s.t('المواقع الأثرية', 'Sites')} (${s.sectionCount(0)})')),
              ButtonSegment(
                  value: 1,
                  icon: const Icon(Icons.diamond_outlined),
                  label: Text(
                      '${s.t('القطع الأثرية', 'Artifacts')} (${s.sectionCount(1)})')),
            ],
            selected: {s.section},
            onSelectionChanged: (v) => s.setSection(v.first),
            style: ButtonStyle(
              backgroundColor: WidgetStateProperty.resolveWith((st) =>
                  st.contains(WidgetState.selected) ? p.primary : p.card),
              foregroundColor: WidgetStateProperty.resolveWith((st) =>
                  st.contains(WidgetState.selected) ? Colors.white : p.text),
              side: WidgetStatePropertyAll(BorderSide(color: p.accent)),
              textStyle: const WidgetStatePropertyAll(
                  TextStyle(fontWeight: FontWeight.w700)),
            ),
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
        child: TextField(
          onChanged: s.setQuery,
          decoration: InputDecoration(
            hintText: art
                ? s.t('ابحث عن قطعة أثرية...', 'Search artifacts...')
                : s.t('ابحث عن موقع أثري...', 'Search heritage sites...'),
            prefixIcon: const Icon(Icons.search),
          ),
        ),
      ),
      SizedBox(
        height: 54,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          itemCount: cats.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (_, i) {
            final c = cats[i];
            final on = s.category == c;
            return ChoiceChip(
              label: Text(s.ar ? c : kCategoryEn[c]!),
              selected: on,
              showCheckmark: false,
              elevation: on ? 3 : 0,
              pressElevation: 5,
              backgroundColor: p.card,
              selectedColor: p.primary,
              labelStyle: TextStyle(
                  color: on ? Colors.white : p.text, fontWeight: FontWeight.w600),
              side: BorderSide(color: on ? p.accent : p.line),
              onSelected: (_) => s.setCategory(c),
            );
          },
        ),
      ),
      Expanded(
        child: sites.isEmpty
            ? Center(
                child: Text(art ? s.t('لا توجد قطع مطابقة', 'No matching artifacts') : s.t('لا توجد مواقع مطابقة', 'No matching sites'),
                    style: TextStyle(color: p.text2)))
            : LayoutBuilder(builder: (context, c) {
                final cols = c.maxWidth > 900 ? 3 : (c.maxWidth > 560 ? 2 : 1);
                return GridView.builder(
                  addAutomaticKeepAlives: false,
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, kFabClearance),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: cols,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    mainAxisExtent: 330,
                  ),
                  itemCount: sites.length,
                  itemBuilder: (_, i) => StaggerIn(
                      key: ValueKey('${s.section}-${s.category}-${sites[i].id}'),
                      index: i,
                      child: SiteCard(site: sites[i], state: s, scope: 'e')),
                );
              }),
      ),
    ]);
  }
}

// ─────────────────────────────── Scanner ────────────────────────────────────

enum _ScanPhase { idle, loading, result, unclear, error }

class ScannerTab extends StatefulWidget {
  final AppState state;
  const ScannerTab({super.key, required this.state});

  @override
  State<ScannerTab> createState() => _ScannerTabState();
}

/// One job: photograph (or upload) an artifact and get an AI condition report.
class _ScannerTabState extends State<ScannerTab>
    with SingleTickerProviderStateMixin {
  late final AnimationController _laser = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 1600));
  final _picker = ImagePicker();
  Uint8List? image;
  String _mime = 'image/jpeg';
  _ScanPhase phase = _ScanPhase.idle;
  DiagnosisReport? report;
  String _errorText = '';

  AppState get s => widget.state;
  bool get busy => phase == _ScanPhase.loading;

  @override
  void dispose() {
    _laser.dispose();
    super.dispose();
  }

  Future<void> _pick(ImageSource src) async {
    try {
      final f = await _picker.pickImage(
          source: src, maxWidth: 1600, maxHeight: 1600, imageQuality: 85);
      if (f == null) return; // user cancelled
      final bytes = await f.readAsBytes();
      if (!mounted) return;
      final m = f.mimeType ?? '';
      setState(() {
        image = bytes;
        _mime = const {'image/png', 'image/webp'}.contains(m) ? m : 'image/jpeg';
      });
      await _diagnose();
    } catch (e) {
      debugPrint('[ERTH] image pick failed: $e');
      if (!mounted) return;
      final msg = '$e'.toLowerCase();
      final denied = (e is PlatformException && e.code.contains('denied')) ||
          msg.contains('denied') ||
          msg.contains('notallowed') ||
          msg.contains('permission');
      _fail(denied
          ? s.t('لم يُسمح بالوصول إلى الكاميرا. فعّل الإذن من إعدادات المتصفح أو الجهاز، أو ارفع صورة من المعرض بدلًا من ذلك.',
              'Camera access was denied. Allow it in your browser or device settings, or upload a photo from your gallery instead.')
          : s.t('تعذّر فتح الكاميرا أو الملفات. حاول مرة أخرى.',
              'Could not open the camera or files. Please try again.'));
    }
  }

  void _fail(String text) => setState(() {
        phase = _ScanPhase.error;
        _errorText = text;
        _laser.stop();
      });

  Future<void> _diagnose() async {
    final bytes = image;
    if (bytes == null) return;
    setState(() {
      phase = _ScanPhase.loading;
      report = null;
    });
    _laser.repeat(reverse: true);
    try {
      final r = await diagnoseArtifact(bytes, mime: _mime, lang: s.ar ? 'ar' : 'en');
      if (!mounted) return;
      _laser.stop();
      setState(() {
        report = r;
        phase = r.usable ? _ScanPhase.result : _ScanPhase.unclear;
      });
    } on DiagnosisException catch (e) {
      if (!mounted) return;
      _fail(switch (e.kind) {
        DiagError.network => s.t('لا يوجد اتصال بالإنترنت أو تعذّر الوصول إلى الخادم. تحقّق من الشبكة ثم أعد المحاولة.',
            'No internet connection or the server is unreachable. Check your network and retry.'),
        DiagError.timeout => s.t('استغرق التحليل وقتًا أطول من المتوقع. أعد المحاولة بعد قليل.',
            'The analysis took too long. Please retry in a moment.'),
        DiagError.notConfigured => s.t('خدمة التشخيص غير مفعّلة حاليًا على الخادم.',
            'The diagnosis service is not enabled on the server yet.'),
        DiagError.tooLarge => s.t('الصورة كبيرة جدًا. جرّب صورة أصغر.',
            'The image is too large. Try a smaller photo.'),
        DiagError.service => s.t('تعذّر إكمال التحليل الآن. أعد المحاولة.',
            'The analysis could not be completed right now. Please retry.'),
      });
    }
  }

  void _reset() => setState(() {
        image = null;
        report = null;
        phase = _ScanPhase.idle;
        _laser.stop();
      });

  Color _sevColor(DiagSeverity v) => switch (v) {
        DiagSeverity.low => const Color(0xFF4E9A5C),
        DiagSeverity.medium => const Color(0xFFD9772F),
        DiagSeverity.critical => const Color(0xFFD64535),
      };

  String _sevLabel(DiagSeverity v) => switch (v) {
        DiagSeverity.low => s.t('منخفضة', 'Low'),
        DiagSeverity.medium => s.t('متوسطة', 'Medium'),
        DiagSeverity.critical => s.t('حرجة', 'Critical'),
      };

  String _damageType(String t) => switch (t) {
        'cracks' => s.t('تشققات', 'Cracks'),
        'erosion' => s.t('تآكل', 'Erosion'),
        'salt' => s.t('أملاح', 'Salts'),
        'missing_parts' => s.t('أجزاء مفقودة', 'Missing parts'),
        'biological_growth' => s.t('نمو حيوي', 'Biological growth'),
        'discoloration' => s.t('تغيّر اللون', 'Discoloration'),
        _ => s.t('ضرر آخر', 'Other damage'),
      };

  String _pct(double v) => '${(v * 100).round()}%';

  @override
  Widget build(BuildContext context) {
    final isExpert = s.role == UserRole.expert;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, kFabClearance),
      children: [
        Text(s.t('تشخيص حالة الأثر', 'Artifact condition diagnosis'),
            style: titleStyle(24)),
        const SizedBox(height: 6),
        Text(
            s.t('صوّر القطعة أو ارفع صورتها، وسيحلّل الذكاء الاصطناعي المادة والأضرار ويقترح إسعافًا أوليًا آمنًا.',
                'Photograph or upload the artifact; AI analyses its material and damage and suggests safe first aid.'),
            style: captionStyle(13.5)),
        const SizedBox(height: 16),
        AspectRatio(
          aspectRatio: 1,
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFF0C0203),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: kGold.withValues(alpha: 0.25)),
            ),
            clipBehavior: Clip.antiAlias,
            child: Stack(fit: StackFit.expand, children: [
              if (image != null)
                RepaintBoundary(
                    child: Image.memory(image!, fit: BoxFit.cover, cacheWidth: 900))
              else
                Center(
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    Icon(Icons.center_focus_weak,
                        size: 84, color: kMuted.withValues(alpha: 0.3)),
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 30),
                      child: Text(
                          s.t('ضوء جيد، مسافة قريبة، والسطح المتضرر في المنتصف',
                              'Good light, close up, damaged surface centred'),
                          textAlign: TextAlign.center,
                          style: captionStyle(13).copyWith(color: kMuted)),
                    ),
                  ]),
                ),
              CustomPaint(painter: _BracketPainter(kGoldLight)),
              if (busy) ...[
                AnimatedBuilder(
                  animation: _laser,
                  builder: (_, __) => Align(
                    alignment: Alignment(0, _laser.value * 1.6 - 0.8),
                    child: Container(
                      height: 3,
                      margin: const EdgeInsets.symmetric(horizontal: 34),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(3),
                        gradient: const LinearGradient(colors: [
                          Color(0x00DFB85C),
                          kGoldLight,
                          kGoldPale,
                          kGoldLight,
                          Color(0x00DFB85C),
                        ]),
                        boxShadow: [
                          BoxShadow(
                              color: kGoldLight.withValues(alpha: 0.8),
                              blurRadius: 18,
                              spreadRadius: 2),
                        ],
                      ),
                    ),
                  ),
                ),
                Container(
                  color: Colors.black38,
                  alignment: Alignment.bottomCenter,
                  padding: const EdgeInsets.all(14),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2, color: kGoldLight)),
                    const SizedBox(width: 10),
                    Text(s.t('جارٍ تحليل الصورة…', 'Analysing the photo…'),
                        style: bodyStyle(14).copyWith(color: kBeige)),
                  ]),
                ),
              ],
            ]),
          ),
        ),
        const SizedBox(height: 16),
        Row(children: [
          Expanded(
            child: GoldButton(
              label: s.t('التقاط صورة', 'Take photo'),
              icon: Icons.photo_camera_outlined,
              onPressed: busy ? null : () => _pick(ImageSource.camera),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: GlassButton(
              label: s.t('رفع صورة', 'Upload photo'),
              onPressed: busy ? null : () => _pick(ImageSource.gallery),
            ),
          ),
        ]),
        const SizedBox(height: 18),
        if (phase == _ScanPhase.error) _errorCard(),
        if (phase == _ScanPhase.unclear) _unclearCard(),
        if (phase == _ScanPhase.result && report != null) _reportCard(report!, isExpert),
        const SizedBox(height: 14),
        _disclaimer(),
      ],
    );
  }

  Widget _card(List<Widget> children) => Container(
        padding: const EdgeInsets.all(18),
        decoration: cardDeco(),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: children),
      );

  Widget _errorCard() => _card([
        Row(children: [
          const Icon(Icons.wifi_off_rounded, color: Color(0xFFD9772F)),
          const SizedBox(width: 10),
          Expanded(child: Text(s.t('تعذّر التحليل', 'Analysis failed'), style: titleStyle(18))),
        ]),
        const SizedBox(height: 8),
        Text(_errorText, style: bodyStyle(14.5).copyWith(height: 1.7)),
        if (image != null) ...[
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _diagnose,
            icon: const Icon(Icons.refresh),
            label: Text(s.t('أعد المحاولة', 'Retry')),
          ),
        ],
      ]);

  Widget _unclearCard() {
    final r = report!;
    final notArtifact = r.status == 'not_artifact';
    return _card([
      Row(children: [
        const Icon(Icons.blur_on_rounded, color: Color(0xFFD9772F)),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
              notArtifact
                  ? s.t('لم نتعرّف على أثرٍ في الصورة', 'No artifact recognised')
                  : s.t('الصورة غير واضحة', 'The photo is unclear'),
              style: titleStyle(18)),
        ),
      ]),
      if (r.unclearReason.isNotEmpty) ...[
        const SizedBox(height: 8),
        Text(r.unclearReason, style: bodyStyle(14.5)),
      ],
      const SizedBox(height: 10),
      Text(
          s.t('نصائح: صوّر في ضوء النهار دون فلاش، اقترب حتى يملأ السطح المتضرر الإطار، وثبّت الهاتف لتجنّب الاهتزاز.',
              'Tips: shoot in daylight without flash, get close so the damaged surface fills the frame, and hold steady.'),
          style: captionStyle(13.5).copyWith(height: 1.6)),
      const SizedBox(height: 12),
      OutlinedButton.icon(
        onPressed: _reset,
        icon: const Icon(Icons.photo_camera_outlined),
        label: Text(s.t('صورة جديدة', 'New photo')),
      ),
    ]);
  }

  Widget _section(String title, IconData icon, Color color) => Padding(
        padding: const EdgeInsets.only(top: 16, bottom: 6),
        child: Row(children: [
          Icon(icon, size: 19, color: color),
          const SizedBox(width: 8),
          Text(title, style: titleStyle(16).copyWith(color: color)),
        ]),
      );

  Widget _reportCard(DiagnosisReport r, bool isExpert) {
    final sc = _sevColor(r.severity);
    return _card([
      Row(children: [
        Expanded(child: Text(s.t('تقرير الحالة', 'Condition report'), style: titleStyle(20))),
        Chip(
          label: Text(_sevLabel(r.severity),
              style: buttonStyle(13).copyWith(color: sc)),
          side: BorderSide(color: sc),
        ),
      ]),
      Text(
          s
              .t('درجة الثقة: {c}', 'Confidence: {c}')
              .replaceAll('{c}', _pct(r.confidence)),
          style: captionStyle(12.5)),
      if (r.summary.isNotEmpty) ...[
        const SizedBox(height: 10),
        Text(r.summary, style: bodyStyle(14.5).copyWith(height: 1.7)),
      ],
      _section(s.t('المادة المرجّحة', 'Likely material'), Icons.category_outlined, inkGold),
      Text(
          r.material.isEmpty
              ? s.t('غير محددة', 'Undetermined')
              : '${r.material}  ·  ${_pct(r.materialConfidence)}',
          style: bodyStyle(15)),
      _section(s.t('الأضرار المرصودة', 'Observed damage'), Icons.report_gmailerrorred,
          inkGold),
      if (r.damages.isEmpty)
        Text(s.t('لم تُرصد أضرار واضحة في الصورة.', 'No clear damage visible.'),
            style: bodyStyle(14.5))
      else
        for (final d in r.damages)
          Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: _sevColor(d.severity).withValues(alpha: 0.6)),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Expanded(
                  child: Text(d.label.isEmpty ? _damageType(d.type) : d.label,
                      style: titleStyle(15)),
                ),
                Text(_sevLabel(d.severity),
                    style: buttonStyle(12.5).copyWith(color: _sevColor(d.severity))),
              ]),
              const SizedBox(height: 4),
              Text(
                  '${_damageType(d.type)}'
                  '${d.location.isEmpty ? '' : ' · ${d.location}'}'
                  ' · ${s.t('ثقة', 'confidence')} ${_pct(d.confidence)}',
                  style: captionStyle(12.5)),
            ]),
          ),
      if (r.firstAid.isNotEmpty) ...[
        _section(s.t('إسعاف أولي مقترح', 'Suggested first aid'), Icons.healing_outlined,
            const Color(0xFF4E9A5C)),
        for (final t in r.firstAid) _bullet(t, Icons.check_rounded, const Color(0xFF4E9A5C)),
      ],
      if (r.avoid.isNotEmpty) ...[
        _section(s.t('تجنّب', 'Avoid'), Icons.block, const Color(0xFFD64535)),
        for (final t in r.avoid) _bullet(t, Icons.close_rounded, const Color(0xFFD64535)),
      ],
      if (isExpert) ...[
        const SizedBox(height: 14),
        FilledButton.icon(
          onPressed: () => showAddLogSheet(
            context,
            s,
            materials: r.material,
            report: [
              r.summary,
              for (final d in r.damages)
                '- ${d.label.isEmpty ? _damageType(d.type) : d.label} (${_sevLabel(d.severity)})',
              if (r.firstAid.isNotEmpty) s.t('الإسعاف الأولي:', 'First aid:'),
              for (final t in r.firstAid) '- $t',
            ].where((x) => x.isNotEmpty).join('\n'),
          ),
          icon: const Icon(Icons.note_add),
          label: Text(s.t('إنشاء تقرير من التشخيص', 'Create report from diagnosis')),
        ),
      ],
    ]);
  }

  Widget _bullet(String t, IconData icon, Color c) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(
            padding: const EdgeInsets.only(top: 3),
            child: Icon(icon, size: 17, color: c),
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(t, style: bodyStyle(14.5).copyWith(height: 1.6))),
        ]),
      );

  Widget _disclaimer() => Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: kGold.withValues(alpha: 0.08),
          border: Border.all(color: kGold.withValues(alpha: 0.3)),
        ),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(Icons.info_outline, size: 18, color: inkGold),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
                s.t('تنبيه: هذا التقرير استرشادي فقط، ينتجه الذكاء الاصطناعي من صورة واحدة، ولا يغني عن فحص مرمّم مختص. لا تُجرِ أي معالجة كيميائية أو تدخل غير قابل للعكس قبل استشارة خبير.',
                    'Notice: this report is advisory only, generated by AI from a single photo, and does not replace inspection by a qualified conservator. Do not apply chemical or irreversible treatments without expert advice.'),
                style: captionStyle(12.5).copyWith(height: 1.6)),
          ),
        ]),
      );
}

class _BracketPainter extends CustomPainter {
  final Color color;
  _BracketPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round;
    const m = 22.0, l = 44.0;
    final r = Rect.fromLTRB(m, m, size.width - m, size.height - m);
    void corner(Offset o, double dx, double dy) {
      canvas.drawLine(o, o + Offset(dx * l, 0), paint);
      canvas.drawLine(o, o + Offset(0, dy * l), paint);
    }

    corner(r.topLeft, 1, 1);
    corner(r.topRight, -1, 1);
    corner(r.bottomLeft, 1, -1);
    corner(r.bottomRight, -1, -1);
  }

  @override
  bool shouldRepaint(covariant _BracketPainter old) => old.color != color;
}

// ─────────────────────────────── Logs ───────────────────────────────────────

class LogsTab extends StatelessWidget {
  final AppState state;
  const LogsTab({super.key, required this.state});

  String _fmt(DateTime d) =>
      '${d.year}/${d.month.toString().padLeft(2, '0')}/${d.day.toString().padLeft(2, '0')}';

  Widget _logCard(RestorationLog l, bool ar) {
    // Split "… الضرر: تآكل متوسط." into the action text and a damage pill.
    final (action, damage) = l.split;
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
      decoration: cardDeco(radius: 24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(child: Text(l.siteName, style: titleStyle(19))),
          if (!l.synced)
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 8),
              child: Icon(Icons.cloud_off, size: 14, color: inkMuted),
            ),
          Text(_fmt(l.createdAt),
              textDirection: TextDirection.ltr, style: captionStyle(13)),
        ]),
        const SizedBox(height: 10),
        Text(action, style: bodyStyle(15).copyWith(height: 1.7)),
        const SizedBox(height: 14),
        Wrap(spacing: 8, runSpacing: 10, children: [
          if (l.materials.trim().isNotEmpty) Pill.formula(l.materials),
          if (damage != null) Pill.damage(damage),
          ReviewChip(l.review, ar),
        ]),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = state;
    final p = Pal.of(context);
    return RefreshIndicator(
      onRefresh: s.loadLogs,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, kFabClearance + 64),
        children: [
          Text(s.t('سجل الترميم', 'Restoration log'), style: titleStyle(24)),
          const SizedBox(height: 4),
          Text(s.t('{n} تقرير فني', '{n} technical reports')
                  .replaceAll('{n}', '${s.logs.length}'),
              style: captionStyle(13)),
          const SizedBox(height: 16),
          if (s.offline) _OfflineBanner(s),
          if (s.loadingLogs) LinearProgressIndicator(color: p.accent),
          if (s.logs.isEmpty)
            Padding(
              padding: const EdgeInsets.all(40),
              child: Center(
                  child: Text(s.t('لا توجد تقارير بعد', 'No reports yet'),
                      style: TextStyle(color: p.text2))),
            ),
          for (final l in s.logs.where((l) => l.review != ReviewStatus.archived))
            _logCard(l, s.ar),
        ],
      ),
    );
  }
}

void showAddLogSheet(BuildContext context, AppState state,
    {String site = '', String materials = '', String report = ''}) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Pal.of(context).bg,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
    builder: (_) => _AddLogForm(
        state: state, site: site, materials: materials, report: report),
  );
}

class _AddLogForm extends StatefulWidget {
  final AppState state;
  final String site, materials, report;
  const _AddLogForm({
    required this.state,
    required this.site,
    required this.materials,
    required this.report,
  });

  @override
  State<_AddLogForm> createState() => _AddLogFormState();
}

class _AddLogFormState extends State<_AddLogForm> {
  final _formKey = GlobalKey<FormState>();
  late final _site = TextEditingController(text: widget.site);
  late final _materials = TextEditingController(text: widget.materials);
  late final _report = TextEditingController(text: widget.report);
  bool saving = false;

  AppState get s => widget.state;

  @override
  void dispose() {
    _site.dispose();
    _materials.dispose();
    _report.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => saving = true);
    final synced = await s.addLog(
      siteName: _site.text.trim(),
      materials: _materials.text.trim(),
      report: _report.text.trim(),
    );
    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    Navigator.of(context).pop();
    messenger.showSnackBar(SnackBar(
      content: Text(synced
          ? s.t('تم حفظ التقرير ومزامنته بنجاح', 'Report saved and synced')
          : s.t('تم حفظ التقرير محليًا (بدون اتصال بالخادم)',
              'Report saved locally (server unreachable)')),
    ));
  }

  @override
  Widget build(BuildContext context) {
    String? req(String? v) =>
        (v == null || v.trim().isEmpty) ? s.t('هذا الحقل مطلوب', 'Required') : null;
    return Padding(
      padding: EdgeInsets.fromLTRB(
          20, 0, 20, MediaQuery.of(context).viewInsets.bottom + 24),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(s.t('إضافة تقرير ترميم فني', 'Add restoration report'),
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
              const SizedBox(height: 16),
              Autocomplete<String>(
                initialValue: TextEditingValue(text: widget.site),
                optionsBuilder: (v) => s.sites
                    .map((x) => s.ar ? x.nameAr : x.nameEn)
                    .where((n) => n.toLowerCase().contains(v.text.toLowerCase())),
                onSelected: (v) => _site.text = v,
                fieldViewBuilder: (context, controller, focus, onSubmit) {
                  controller.addListener(() => _site.text = controller.text);
                  return TextFormField(
                    controller: controller,
                    focusNode: focus,
                    validator: req,
                    decoration: InputDecoration(
                        labelText: s.t('اسم المعلم الأثري', 'Monument name'),
                        prefixIcon: const Icon(Icons.account_balance)),
                  );
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _materials,
                validator: req,
                decoration: InputDecoration(
                    labelText: s.t('المواد الكيميائية المستخدمة', 'Chemical materials used'),
                    prefixIcon: const Icon(Icons.science)),
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _report,
                validator: req,
                minLines: 4,
                maxLines: 6,
                decoration: InputDecoration(
                    labelText: s.t('التقرير الفني وحالة الضرر', 'Technical report & damage state'),
                    alignLabelWithHint: true),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton(
                  onPressed: saving ? null : _submit,
                  child: saving
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(strokeWidth: 2))
                      : Text(s.t('حفظ التقرير', 'Save report'),
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w700)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────── Account ────────────────────────────────────

class AccountTab extends StatefulWidget {
  final AppState state;
  const AccountTab({super.key, required this.state});

  @override
  State<AccountTab> createState() => _AccountTabState();
}

class _AccountTabState extends State<AccountTab> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: s.name);
  late final _email = TextEditingController(text: s.email);
  late final _title = TextEditingController(text: s.title);
  late final _bio = TextEditingController(text: s.bio);
  late final _city = TextEditingController(text: s.city);
  late final _spec = TextEditingController(text: s.specialization);
  late final _lic = TextEditingController(text: s.license);

  AppState get s => widget.state;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _title.dispose();
    _bio.dispose();
    _city.dispose();
    _spec.dispose();
    _lic.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    s.updateProfile(
      newName: _name.text.trim(),
      newEmail: _email.text.trim(),
      newTitle: _title.text.trim(),
      newBio: _bio.text.trim(),
      newCity: _city.text.trim(),
      newSpec: _spec.text.trim(),
      newLicense: _lic.text.trim(),
    );
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(s.t('تم حفظ الملف الشخصي', 'Profile saved'))));
  }

  Future<void> _passwordDialog() async {
    final pass = TextEditingController();
    final confirm = TextEditingController();
    final key = GlobalKey<FormState>();
    String? serverError;
    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setD) => AlertDialog(
          title: Text(s.t('تغيير كلمة المرور', 'Change password')),
          content: Form(
            key: key,
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              TextFormField(
                controller: pass,
                obscureText: true,
                validator: (v) => (v == null || v.length < 6)
                    ? s.t('6 أحرف على الأقل', 'At least 6 characters')
                    : null,
                decoration:
                    InputDecoration(labelText: s.t('كلمة المرور الجديدة', 'New password')),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: confirm,
                obscureText: true,
                validator: (v) => v != pass.text
                    ? s.t('كلمتا المرور غير متطابقتين', 'Passwords do not match')
                    : null,
                decoration:
                    InputDecoration(labelText: s.t('تأكيد كلمة المرور', 'Confirm password')),
              ),
              if (serverError != null) ...[
                const SizedBox(height: 10),
                Text(serverError!, style: const TextStyle(color: Color(0xFFD64535))),
              ],
            ]),
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: Text(s.t('إلغاء', 'Cancel'))),
            FilledButton(
              onPressed: () async {
                if (!key.currentState!.validate()) return;
                final err = await s.changePassword(pass.text);
                if (err == null) {
                  if (ctx.mounted) Navigator.of(ctx).pop();
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text(s.t('تم تغيير كلمة المرور', 'Password changed'))));
                  }
                } else {
                  setD(() => serverError = err);
                }
              },
              child: Text(s.t('حفظ', 'Save')),
            ),
          ],
        ),
      ),
    );
    pass.dispose();
    confirm.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = Pal.of(context);
    final isExpert = s.role == UserRole.expert;
    Widget section(String t) => Padding(
          padding: const EdgeInsets.only(top: 22, bottom: 10),
          child: Text(t, style: titleStyle(17).copyWith(color: inkGold)),
        );
    Widget field(String label, TextEditingController c,
            {String? Function(String?)? validator, int lines = 1}) =>
        Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label, style: captionStyle(13)),
            const SizedBox(height: 8),
            TextFormField(
              controller: c,
              validator: validator,
              minLines: lines,
              maxLines: lines == 1 ? 1 : lines + 2,
              style: bodyStyle(16).copyWith(color: inkTitle),
              decoration: InputDecoration(hintText: label),
            ),
          ]),
        );
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, kFabClearance),
      children: [
        Row(children: [
          Container(
            width: 92,
            height: 92,
            decoration: BoxDecoration(
              gradient: kRedGradient,
              shape: BoxShape.circle,
              border: Border.all(color: kGoldLight, width: 2.5),
              boxShadow: [
                BoxShadow(
                    color: kRed.withValues(alpha: 0.45), blurRadius: 24),
              ],
            ),
            child: Icon(isExpert ? Icons.verified_user_outlined : Icons.person_outline,
                size: 46, color: Colors.white),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Calligraphy(
                  s.name.isEmpty ? s.t('زائر', 'Guest') : s.name, size: 32),
              Text(s.email,
                  textDirection: TextDirection.ltr, style: captionStyle(14)),
            ]),
          ),
        ]),
        const SizedBox(height: 18),
        Form(
          key: _formKey,
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            field(s.t('الاسم', 'Name'), _name,
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? s.t('هذا الحقل مطلوب', 'Required')
                    : null),
            field(s.t('البريد الإلكتروني', 'Email'), _email,
                validator: (v) => (v == null || !v.contains('@'))
                    ? s.t('بريد إلكتروني غير صالح', 'Invalid email')
                    : null),
            field(s.t('المسمى / التخصص', 'Title / specialty'), _title),
            field(s.t('المدينة / الهاتف', 'City / phone'), _city),
            if (isExpert) ...[
              field(s.t('التخصص الدقيق', 'Academic specialization'), _spec),
              field(s.t('رقم العضوية / التصريح', 'Membership / license no.'), _lic),
              field(s.t('نبذة', 'Bio'), _bio, lines: 3),
            ],
            const SizedBox(height: 4),
            GoldButton(
              label: s.t('حفظ التغييرات', 'Save changes'),
              onPressed: _save,
            ),
          ]),
        ),
        if (!s.isAdmin) section(s.t('نوع الحساب', 'Account type')),
        if (!s.isAdmin) SegmentedButton<UserRole>(
          showSelectedIcon: false,
          segments: [
            ButtonSegment(
                value: UserRole.tourist,
                icon: const Icon(Icons.hiking, size: 18),
                label: Text(s.t('زائر / سائح', 'Visitor'))),
            ButtonSegment(
                value: UserRole.expert,
                icon: const Icon(Icons.verified, size: 18),
                label: Text(s.t('خبير مرمم معتمد', 'Conservator'))),
          ],
          selected: {s.role},
          onSelectionChanged: (v) => s.setRole(v.first),
        ),
        if (isExpert && s.license.isNotEmpty) ...[
          const SizedBox(height: 10),
          Text('${s.t('رقم الترخيص', 'License ID')}: ${s.license}',
              style: TextStyle(color: p.text2)),
        ],
        if (!isExpert && !s.isAdmin) ...[
          section(s.t('اهتماماتي الأثرية', 'My heritage interests')),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: p.card,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: p.line),
            ),
            child: Row(children: [
              Icon(
                  s.quizDone ? kPersonas[s.persona]!.icon : Icons.quiz_outlined,
                  color: p.accent),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                    s.quizDone
                        ? personaName(s.persona)
                        : s.t('لم تُجرِ الاستبيان بعد',
                            'You have not taken the quiz yet'),
                    style: const TextStyle(fontWeight: FontWeight.w700)),
              ),
              OutlinedButton(
                onPressed: s.resetQuiz,
                child: Text(s.quizDone
                    ? s.t('إعادة تحديد اهتماماتي', 'Retake my interests')
                    : s.t('ابدأ الاستبيان', 'Start the quiz')),
              ),
            ]),
          ),
        ],
        section(s.t('التفضيلات', 'Preferences')),
        Container(
          decoration: BoxDecoration(
            color: p.card,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: p.line),
          ),
          child: Material(
            type: MaterialType.transparency,
            child: Column(children: [
            SwitchListTile(
              value: s.notifications,
              onChanged: s.setNotifications,
              secondary: const Icon(Icons.notifications_outlined),
              title: Text(s.t('الإشعارات', 'Notifications')),
            ),
            SwitchListTile(
              value: s.light,
              onChanged: (_) => s.toggleTheme(),
              secondary: Icon(
                  s.light ? Icons.dark_mode_rounded : Icons.wb_sunny_rounded),
              title: Text(s.t('الوضع النهاري (البيج اللامع)',
                  'Light mode (glossy beige)')),
            ),
            ListTile(
              leading: const Icon(Icons.language),
              title: Text(s.t('اللغات', 'Languages')),
              subtitle: Text(langNative(s.lang)),
              trailing: const Icon(Icons.expand_more),
              onTap: () => showLanguagePicker(context, s),
            ),
          ]),
          ),
        ),
        section(s.t('تثبيت التطبيق', 'Install app')),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: p.card,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: p.line),
          ),
          child: Row(children: [
            Icon(Icons.install_mobile, color: p.accent, size: 30),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                  s.t('ثبّت ERT على شاشتك الرئيسية لوصول أسرع بدون متصفح.',
                      'Install ERT on your home screen for faster access without a browser.'),
                  style: TextStyle(color: p.text2, height: 1.5)),
            ),
            const SizedBox(width: 10),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                  backgroundColor: p.accent, foregroundColor: Colors.black),
              onPressed: () => installApp(context, s),
              icon: const Icon(Icons.download),
              label: Text(s.t('تنزيل التطبيق', 'Download app')),
            ),
          ]),
        ),
        section(s.t('الأمان', 'Security')),
        OutlinedButton.icon(
          style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
          onPressed: _passwordDialog,
          icon: const Icon(Icons.lock_reset),
          label: Text(s.t('تغيير كلمة المرور', 'Change password')),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
          onPressed: s.logout,
          icon: const Icon(Icons.switch_account),
          label: Text(s.t('تبديل الحساب', 'Switch account')),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
          onPressed: () => s.logout(toSignup: true),
          icon: const Icon(Icons.person_add_alt),
          label: Text(s.t('إنشاء حساب جديد', 'Register new account')),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFFD64535),
              side: const BorderSide(color: Color(0xFFD64535)),
              minimumSize: const Size.fromHeight(48)),
          onPressed: s.logout,
          icon: const Icon(Icons.logout),
          label: Text(s.t('تسجيل الخروج', 'Log out')),
        ),
        section(s.t('الخصوصية والبيانات', 'Privacy & data')),
        OutlinedButton.icon(
          style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
          onPressed: () => showLegalSheet(context, s),
          icon: const Icon(Icons.privacy_tip_outlined),
          label: Text(s.t('سياسة الخصوصية وشروط الاستخدام',
              'Privacy Policy & Terms of Use')),
        ),
        const SizedBox(height: 10),
        if (!s.isAdmin)
          TextButton.icon(
            style: TextButton.styleFrom(
                foregroundColor: const Color(0xFFE0675A),
                backgroundColor: const Color(0xFF8B261D).withValues(alpha: 0.12),
                minimumSize: const Size.fromHeight(48),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: BorderSide(
                        color: const Color(0xFFD64535).withValues(alpha: 0.35)))),
            onPressed: () => confirmDeleteAccount(context, s),
            icon: const Icon(Icons.delete_forever_outlined),
            label: Text(s.t('حذف الحساب والبيانات نهائيًا', 'Delete account & data')),
          ),
      ],
    );
  }
}

// ─────────────────────────────── AI chat ────────────────────────────────────

class _Msg {
  final bool user;
  final String text;
  final bool local;

  /// The historical guide who wrote a bot message.
  final GuideId? guide;

  /// Persona greetings are shown but never sent to the model as history.
  final bool greeting;

  /// Why the AI guide could not answer (shown in Arabic/English under the
  /// local fallback reply), and the question to resend on "Retry".
  final String? error;
  final String? question;
  const _Msg(this.user, this.text,
      {this.local = false, this.guide, this.greeting = false, this.error, this.question});
}

class ChatSheet extends StatefulWidget {
  final AppState state;
  final String? initial;
  const ChatSheet({super.key, required this.state, this.initial});

  @override
  State<ChatSheet> createState() => _ChatSheetState();
}

class _ChatSheetState extends State<ChatSheet> {
  final _input = TextEditingController();
  final _scroll = ScrollController();
  final List<_Msg> msgs = [];
  bool sending = false;

  /// Selected historical guide; null shows the persona selection screen.
  GuideId? guide;
  bool voiceOn = true;
  bool speaking = false;

  /// Index in [msgs] of the message being read aloud (for its stop button).
  int? _speakingIdx;
  Timer? _speakPoll;
  String? _pendingInitial;

  AppState get s => widget.state;
  GuideProfile get profile => kGuides[guide ?? GuideId.severus]!;

  @override
  void initState() {
    super.initState();
    _pendingInitial = widget.initial ?? s.takeGuideQuestion();
    ttsPreload(); // picker is showing: load the browser's voices now
  }

  @override
  void dispose() {
    _speakPoll?.cancel();
    ttsStop();
    _input.dispose();
    _scroll.dispose();
    super.dispose();
  }

  /// Called synchronously from the persona card / switcher tap, so the
  /// greeting starts speaking inside the user gesture.
  void _pick(GuideId id) {
    if (guide == id) return;
    _stopSpeaking();
    final g = kGuides[id]!;
    final greeting = g.greeting(s);
    setState(() {
      guide = id;
      msgs.add(_Msg(false, greeting, guide: id, greeting: true));
    });
    if (voiceOn) _speak(greeting, id, idx: msgs.length - 1, quiet: true);
    _toEnd();
    final q = _pendingInitial;
    _pendingInitial = null;
    if (q != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _send(q));
    }
  }

  // ── Voice narration (التعليق الصوتي) ──
  /// [quiet]: automatic narration stays silent when unsupported; a tap on
  /// the listen button explains why nothing plays.
  void _speak(String text, GuideId id, {int? idx, bool quiet = false}) {
    if (!ttsSpeak(text, lang: s.lang, persona: id.name)) {
      if (!quiet && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(s.t('النطق الصوتي غير متاح في هذا المتصفح.',
                'Voice narration is not available in this browser.'))));
      }
      return;
    }
    setState(() {
      speaking = true;
      _speakingIdx = idx;
    });
    _speakPoll?.cancel();
    var grace = 4; // the speech engine may need a moment to start.
    _speakPoll = Timer.periodic(const Duration(milliseconds: 300), (t) {
      if (ttsIsSpeaking()) {
        grace = 0;
        return;
      }
      if (grace-- > 0) return;
      t.cancel();
      if (mounted) {
        setState(() {
          speaking = false;
          _speakingIdx = null;
        });
      }
    });
  }

  void _stopSpeaking() {
    _speakPoll?.cancel();
    ttsStop();
    if (speaking && mounted) {
      setState(() {
        speaking = false;
        _speakingIdx = null;
      });
    }
  }

  void _toEnd() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        // Exact end: overshooting with bouncing physics left the list
        // stuck past its content, hiding the newest bubble.
        _scroll.animateTo(_scroll.position.maxScrollExtent,
            duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
      }
    });
  }

  Future<void> _send(String text) async {
    final q = text.trim();
    if (q.isEmpty || sending || guide == null) return;
    _input.clear();
    _stopSpeaking();
    final asked = guide!;
    setState(() {
      msgs.add(_Msg(true, q));
      sending = true;
    });
    _toEnd();
    final reply = await _ask(q, asked);
    if (!mounted) return;
    setState(() {
      msgs.add(reply);
      sending = false;
    });
    _toEnd();
    if (voiceOn && reply.error == null) {
      _speak(reply.text, asked, idx: msgs.length - 1, quiet: true);
    }
  }

  Future<_Msg> _ask(String q, GuideId id) async {
    // Grounded: the model may only use the app's own text about the sites
    // the question names (plus conservation notes for those questions).
    final hits = guideSources(q, s.sites);
    final local = _localAnswer(q);
    final generic =
        local.startsWith('يمكنني الحديث عن') || local.startsWith('I can talk about');
    final conservation = hits.isEmpty && !generic ? local : '';
    final system = groundedSystemPrompt(
      guideName: kGuides[id]!.name(s),
      reference: guideReference(hits, s.ar, extra: conservation),
      ar: s.ar,
      langName: langNative(s.lang),
    );
    final history = msgs
        .where((m) => !m.greeting)
        .toList()
        .reversed
        .take(8)
        .toList()
        .reversed
        .map((m) => {'role': m.user ? 'user' : 'assistant', 'content': m.text})
        .toList();
    final body = [
      {'role': 'system', 'content': system},
      ...history,
    ];
    String error;
    if (!kBackendConfigured) {
      error = s.t('المرشد الذكي غير مفعّل في هذه النسخة، لذلك يظهر رد محلي.',
          'The AI guide is not enabled in this build, so a local reply is shown.');
    } else if (!deviceOnline()) {
      error = s.t('لا يوجد اتصال بالإنترنت. تحقّق من الشبكة ثم أعد المحاولة.',
          'No internet connection. Check your network and try again.');
    } else {
      try {
        final r = await http
            .post(Uri.parse(_fnUrl('chat')),
                headers: _fnHeaders, body: jsonEncode({'messages': body}))
            .timeout(const Duration(seconds: 55));
        if (r.statusCode == 200) {
          final c = jsonDecode(utf8.decode(r.bodyBytes))['content'];
          if (c is String && c.trim().isNotEmpty) {
            return _Msg(false, c.trim(), guide: id);
          }
        }
        debugPrint('[ERTH] chat function -> ${r.statusCode} ${r.body}');
        error = switch (r.statusCode) {
          503 => s.t('خدمة المرشد الذكي غير مهيّأة على الخادم حاليًا.',
              'The AI guide service is not configured on the server.'),
          429 || 502 => s.t('نماذج الذكاء الاصطناعي مشغولة الآن. انتظر قليلًا ثم أعد المحاولة.',
              'The AI models are busy right now. Wait a moment and try again.'),
          _ => s.t('تعذّر الحصول على رد من المرشد الذكي (رمز ${r.statusCode}).',
              'The AI guide did not answer (code ${r.statusCode}).'),
        };
      } on TimeoutException {
        error = s.t('استغرق المرشد الذكي وقتًا أطول من المعتاد. أعد المحاولة.',
            'The AI guide took too long to answer. Please try again.');
      } catch (e) {
        debugPrint('[ERTH] chat function failed: $e');
        error = s.t('تعذّر الاتصال بخادم المرشد الذكي. تحقّق من الاتصال ثم أعد المحاولة.',
            'Could not reach the AI guide server. Check your connection and try again.');
      }
    }
    return _Msg(false, _localAnswer(q), local: true, guide: id, error: error, question: q);
  }

  String _localAnswer(String q) {
    final l = q.toLowerCase();
    final ar = s.ar;
    for (final x in s.sites) {
      if (l.contains(x.nameEn.toLowerCase().split(' ').first.toLowerCase()) ||
          q.contains(x.nameAr.split(' ').first)) {
        return '${x.name(ar)} — ${x.era(ar)}\n${x.story(ar)}'
            '${x.unesco ? (ar ? '\nمُدرج في قائمة اليونسكو للتراث العالمي.' : '\nA UNESCO World Heritage Site.') : ''}';
      }
    }
    bool has(List<String> k) => k.any((w) => l.contains(w) || q.contains(w));
    if (has(['paraloid', 'بارالويد', 'باراويد', 'acrylic'])) {
      return ar
          ? 'Paraloid B-72 راتنج أكريليكي قابل للعكس، يُذاب عادةً بنسبة 3–10% في الأسيتون أو الإيثانول لتثبيت الحجر والسيراميك وكغراء.'
          : 'Paraloid B-72 is a reversible acrylic resin, typically dissolved at 3–10% in acetone or ethanol to consolidate stone and ceramics or to act as an adhesive.';
    }
    if (has(['lime', 'جير', 'نانو'])) {
      return ar
          ? 'الجير النانوي (Ca(OH)₂) معلق من جسيمات هيدروكسيد الكالسيوم الدقيقة في الكحول؛ يتغلغل في الحجر الجيري المتفتت ويتحول بالكربنة إلى كربونات الكالسيوم فيعيد تماسكه.'
          : 'Nano-lime (Ca(OH)₂) is a suspension of tiny calcium hydroxide particles in alcohol; it penetrates friable limestone and carbonates to CaCO₃, restoring cohesion.';
    }
    if (has(['silicate', 'سيليكات'])) {
      return ar
          ? 'سيليكات الإيثيل تتحلل مائيًا داخل مسام الحجر الرملي مكونةً هلام السيليكا الذي يقوّي الحبيبات. تُجرى اختبارات صغيرة أولًا.'
          : 'Ethyl silicate hydrolyses inside sandstone pores to form silica gel that binds the grains. Always test a small area first.';
    }
    if (has(['wax', 'شمع'])) {
      return ar
          ? 'الشمع دقيق التبلور طبقة حماية نهائية تقاوم الرطوبة وتُستخدم على المعادن والحجر، ويمكن إزالتها بمذيبات هيدروكربونية.'
          : 'Micro-crystalline wax is a final protective layer that resists moisture on metal and stone and can be removed with hydrocarbon solvents.';
    }
    if (has(['salt', 'ملح', 'أملاح', 'efflorescence', 'تزهر'])) {
      return ar
          ? 'لإزالة الأملاح: استخدم كمادات الورق أو الطين المبللة بماء منزوع الأيونات، وكرّرها حتى تنخفض الموصلية، وعالج مصدر الرطوبة أولًا.'
          : 'To desalinate: apply poultices of paper pulp or clay with deionised water, repeat until conductivity drops, and fix the moisture source first.';
    }
    if (has(['crack', 'شق', 'تشقق'])) {
      return ar
          ? 'ابدأ برصد حركة الشقوق بمقاييس مخصصة، ثم حقن ملاط جيري مرن ودعم مؤقت قبل أي تدخل دائم.'
          : 'Start by monitoring crack movement with gauges, then inject flexible lime grout and add temporary support before any permanent intervention.';
    }
    return ar
        ? 'يمكنني الحديث عن 14 موقعًا أثريًا ليبيًا (مثل لبدة الكبرى وقورينا وغدامس) وعن مواد الترميم مثل Paraloid B-72 والجير النانوي. (رد محلي: تعذر الاتصال بالنموذج الذكي حاليًا.)'
        : 'I can talk about 14 Libyan heritage sites (Leptis Magna, Cyrene, Ghadames…) and conservation materials like Paraloid B-72 and nano-lime. (Local reply: the AI model is unreachable right now.)';
  }

  @override
  Widget build(BuildContext context) {
    if (guide == null) {
      return GuidePicker(state: s, onPick: _pick);
    }
    final p = Pal.of(context);
    final g = profile;
    final active = sending || speaking;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Column(children: [
        // Header: 1-tap persona switcher + voice narration toggle.
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 4, 10, 0),
          child: Row(children: [
            Expanded(
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: _PersonaSwitch(state: s, value: guide!, onChanged: _pick),
              ),
            ),
            const SizedBox(width: 6),
            Tooltip(
              message: s.t('نطق صوتي', 'Voice'),
              child: Semantics(
                button: true,
                toggled: voiceOn,
                label: s.t('نطق صوتي', 'Voice'),
                child: TapScale(
                  onTap: () {
                    setState(() => voiceOn = !voiceOn);
                    if (!voiceOn) _stopSpeaking();
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: voiceOn ? kGold.withValues(alpha: 0.18) : Colors.transparent,
                      border: Border.all(
                          color: voiceOn ? kGoldLight : kGold.withValues(alpha: 0.4)),
                    ),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      Icon(voiceOn ? Icons.volume_up_rounded : Icons.volume_off_rounded,
                          size: 18, color: voiceOn ? inkGold : inkMuted),
                      const SizedBox(width: 6),
                      Text(s.t('نطق صوتي', 'Voice'),
                          style: appFont(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: voiceOn ? inkGold : inkMuted)),
                    ]),
                  ),
                ),
              ),
            ),
          ]),
        ),
        // Animated talking bust stage.
        Container(
          margin: const EdgeInsets.fromLTRB(14, 10, 14, 4),
          padding: const EdgeInsets.fromLTRB(12, 10, 14, 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: kGold.withValues(alpha: active ? 0.7 : 0.35)),
            gradient: LinearGradient(
              begin: AlignmentDirectional.topStart,
              end: AlignmentDirectional.bottomEnd,
              colors: [heroTop, surfaceColor],
            ),
          ),
          child: Row(children: [
            GuideBust(
                key: ValueKey(guide),
                id: guide!,
                size: 92,
                active: active,
                wave: true,
                breathe: true,
                onTap: () => showGuidePortrait(context, g, s)),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(g.name(s),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: titleStyle(17)),
                const SizedBox(height: 4),
                Text(g.badge(s),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: captionStyle(12).copyWith(color: inkGold)),
                const SizedBox(height: 8),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  child: active
                      ? Row(
                          key: const ValueKey('on'),
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(speaking ? Icons.graphic_eq : Icons.more_horiz,
                                size: 16, color: inkGold),
                            const SizedBox(width: 6),
                            Text(speaking ? g.speaking(s) : g.thinking(s),
                                style: captionStyle(12.5).copyWith(
                                    color: inkGold, fontWeight: FontWeight.w700)),
                            if (speaking) ...[
                              const SizedBox(width: 4),
                              InkWell(
                                onTap: _stopSpeaking,
                                borderRadius: BorderRadius.circular(20),
                                child: Padding(
                                  padding: const EdgeInsets.all(4),
                                  child: Icon(Icons.stop_circle_outlined,
                                      size: 20,
                                      color: inkGold,
                                      semanticLabel: s.t('إيقاف', 'Stop')),
                                ),
                              ),
                            ],
                          ])
                      : Text(
                          s.t('محاكاة بالذكاء الاصطناعي مستوحاة من التاريخ — تحقّق من المعلومات المهمة.',
                              'AI role-play inspired by history — verify key facts.'),
                          key: const ValueKey('off'),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: captionStyle(11)),
                ),
              ]),
            ),
          ]),
        ),
        Expanded(
          child: ListView.builder(
            controller: _scroll,
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
            itemCount: msgs.length + (sending ? 1 : 0),
            itemBuilder: (_, i) {
              if (i == msgs.length) {
                return Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(strokeWidth: 2, color: p.accent)),
                  ),
                );
              }
              final m = msgs[i];
              final mg = m.guide;
              return Align(
                alignment: m.user
                    ? AlignmentDirectional.centerEnd
                    : AlignmentDirectional.centerStart,
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 520),
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: EdgeInsets.fromLTRB(14, 12, 14, m.user ? 12 : 4),
                  decoration: BoxDecoration(
                    color: m.user ? p.primary : p.card,
                    borderRadius: BorderRadius.circular(18),
                    border: m.user ? null : Border.all(color: p.line),
                  ),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    if (!m.user && mg != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(mainAxisSize: MainAxisSize.min, children: [
                          GuideAvatar(id: mg, size: 24),
                          const SizedBox(width: 7),
                          Text(kGuides[mg]!.short(s),
                              style: captionStyle(11.5).copyWith(
                                  color: inkGold, fontWeight: FontWeight.w800)),
                        ]),
                      ),
                    SelectableText(m.text,
                        style: TextStyle(
                            height: 1.7, color: m.user ? Colors.white : p.text)),
                    if (!m.user) ...[
                      if (m.local && m.error == null)
                        Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(s.t('رد محلي (غير متصل)', 'Local reply (offline)'),
                              style: TextStyle(fontSize: 11, color: p.text2)),
                        ),
                      if (m.error != null)
                        Container(
                          margin: const EdgeInsets.only(top: 8),
                          padding: const EdgeInsets.fromLTRB(10, 8, 6, 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: Colors.red.withValues(alpha: 0.08),
                            border: Border.all(color: Colors.red.withValues(alpha: 0.35)),
                          ),
                          child: Row(children: [
                            Icon(Icons.error_outline, size: 18, color: Colors.red.shade300),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(m.error!,
                                  style: TextStyle(fontSize: 12.5, height: 1.5, color: p.text)),
                            ),
                            if (m.question != null && kBackendConfigured)
                              TextButton(
                                onPressed: sending ? null : () => _send(m.question!),
                                child: Text(s.t('إعادة المحاولة', 'Retry')),
                              ),
                          ]),
                        ),
                      Padding(
                          padding: const EdgeInsets.only(top: 8, bottom: 8),
                          child: _ListenButton(
                            playing: speaking && _speakingIdx == i,
                            label: speaking && _speakingIdx == i
                                ? s.t('⏹ إيقاف الصوت', '⏹ Stop audio')
                                : s.t('🔊 استمع للرد', '🔊 Listen'),
                            // Speaks synchronously inside this tap.
                            onTap: () => speaking && _speakingIdx == i
                                ? _stopSpeaking()
                                : _speak(m.text, mg ?? guide!, idx: i),
                          ),
                        ),
                    ],
                  ]),
                ),
              );
            },
          ),
        ),
        SizedBox(
          height: 44,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              for (final q in g.chips(s))
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 8),
                  child: ActionChip(label: Text(q), onPressed: () => _send(q)),
                ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Row(children: [
            Expanded(
              child: TextField(
                controller: _input,
                textInputAction: TextInputAction.send,
                onSubmitted: _send,
                decoration: InputDecoration(
                    hintText: s.t('اكتب سؤالك...', 'Type your question...')),
              ),
            ),
            const SizedBox(width: 8),
            IconButton.filled(
              onPressed: sending ? null : () => _send(_input.text),
              icon: const Icon(Icons.send),
            ),
          ]),
        ),
      ]),
    );
  }
}

/// Large, clear per-message play / stop button (voice narration).
class _ListenButton extends StatelessWidget {
  final bool playing;
  final String label;
  final VoidCallback onTap;
  const _ListenButton({required this.playing, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(30),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            constraints: const BoxConstraints(minHeight: 44),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              gradient: playing ? kRedGradient : null,
              color: playing ? null : kGold.withValues(alpha: 0.14),
              border: Border.all(color: playing ? kGoldLight : kGold.withValues(alpha: 0.6)),
            ),
            child: Text(label,
                style: appFont(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w800,
                    color: playing ? kBeige : inkGold)),
          ),
        ),
      ),
    );
  }
}

/// Compact two-segment pill: tap to switch between Severus and Medusa.
class _PersonaSwitch extends StatelessWidget {
  final AppState state;
  final GuideId value;
  final ValueChanged<GuideId> onChanged;
  const _PersonaSwitch({required this.state, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: state.t('تغيير المرشد', 'Change guide'),
      child: Container(
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: kGold.withValues(alpha: 0.55)),
          color: surfaceColor,
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          for (final g in kGuides.values)
            GestureDetector(
              onTap: () => onChanged(g.id),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(26),
                  gradient: g.id == value
                      ? (g.id == GuideId.severus ? kGoldGradient : kRedGradient)
                      : null,
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  AnimatedOpacity(
                    opacity: g.id == value ? 1 : 0.6,
                    duration: const Duration(milliseconds: 220),
                    child: GuideAvatar(id: g.id, size: 20, ring: g.id == value),
                  ),
                  const SizedBox(width: 6),
                  Text(g.short(state),
                      style: appFont(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w800,
                          color: g.id == value
                              ? (g.id == GuideId.severus ? Colors.black : kBeige)
                              : inkMuted)),
                ]),
              ),
            ),
        ]),
      ),
    );
  }
}

// ─────────────────────────────── Install (PWA) ──────────────────────────────

Future<void> installApp(BuildContext context, AppState s) async {
  if (pwaIsStandalone()) {
    _showInstallGuide(context, s, installed: true);
    return;
  }
  if (pwaCanInstall()) {
    final r = await pwaInstall();
    if (!context.mounted) return;
    if (r == 'accepted') {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(s.t('جارٍ تثبيت التطبيق...', 'Installing the app...'))));
      return;
    }
    if (r == 'dismissed') return;
  }
  if (!context.mounted) return;
  _showInstallGuide(context, s);
}

void _showInstallGuide(BuildContext context, AppState s, {bool installed = false}) {
  final ios = pwaIsIOS();
  final steps = ios
      ? [
          (Icons.ios_share, s.t('اضغط زر المشاركة في أسفل Safari', 'Tap the Share button in Safari')),
          (Icons.add_box_outlined, s.t('اختر «إضافة إلى الشاشة الرئيسية»', 'Choose “Add to Home Screen”')),
          (Icons.check_circle_outline, s.t('اضغط «إضافة» وسيظهر ERT بين تطبيقاتك', 'Tap “Add” and ERT appears with your apps')),
        ]
      : [
          (Icons.more_vert, s.t('افتح قائمة المتصفح (⋮)', 'Open the browser menu (⋮)')),
          (Icons.install_desktop, s.t('اختر «تثبيت التطبيق» أو «إضافة إلى الشاشة الرئيسية»', 'Choose “Install app” or “Add to Home screen”')),
          (Icons.check_circle_outline, s.t('أكّد التثبيت وافتح ERT من شاشتك الرئيسية', 'Confirm, then open ERT from your home screen')),
        ];
  showDialog<void>(
    context: context,
    builder: (ctx) {
      final p = Pal.of(ctx);
      return AlertDialog(
        backgroundColor: p.card,
        title: Text(installed
            ? s.t('التطبيق مثبّت بالفعل', 'App already installed')
            : s.t('طريقة تثبيت ERT', 'How to install ERT')),
        content: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            if (installed)
              Text(s.t('أنت تستخدم ERT كتطبيق مثبّت على جهازك.',
                  'You are already running ERT as an installed app.'))
            else
              for (var i = 0; i < steps.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: Row(children: [
                    CircleAvatar(
                        radius: 16,
                        backgroundColor: p.primary,
                        child: Text('${i + 1}',
                            style: const TextStyle(color: Colors.white))),
                    const SizedBox(width: 12),
                    Icon(steps[i].$1, color: p.accent, size: 28),
                    const SizedBox(width: 12),
                    Expanded(child: Text(steps[i].$2)),
                  ]),
                ),
          ]),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(s.t('حسنًا', 'Got it'))),
        ],
      );
    },
  );
}

void showInstallSheet(BuildContext context, AppState s) {
  const bronze = Color(0xFFC59B27);
  const beige = Color(0xFFF5F1E6);
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: kWine,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
    builder: (ctx) => SafeArea(
      child: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              const ErthLogo(size: 64),
              const SizedBox(height: 16),
              Text(s.t('حمّل تطبيق ERT على جهازك', 'Install ERT App'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      color: beige, fontSize: 22, fontWeight: FontWeight.w800)),
              const SizedBox(height: 10),
              Text(
                  s.t(
                      'استمتع بتجربة أسرع، وصول فوري للمعالم الأثرية والماسح الضوئي، وتثبيت مباشر على الشاشة الرئيسية بدون متصفح.',
                      'Enjoy a faster experience, instant access to heritage sites and the scanner, and install straight to your home screen — no browser needed.'),
                  textAlign: TextAlign.center,
                  style: TextStyle(color: beige.withValues(alpha: 0.85), height: 1.7)),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                      backgroundColor: bronze, foregroundColor: Colors.black),
                  onPressed: () {
                    Navigator.of(ctx).pop();
                    installApp(context, s);
                  },
                  icon: const Icon(Icons.download),
                  label: Text(s.t('تنزيل وتثبيت التطبيق الآن', 'Download & install now'),
                      style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                ),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: Text(s.t('تصفح عبر الويب حالياً', 'Continue on the web for now'),
                    style: const TextStyle(color: beige)),
              ),
            ]),
          ),
        ),
      ),
    ),
  );
}
