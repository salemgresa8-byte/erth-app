part of 'main.dart';

// ─────────────────────── "اكتشاف اليوم" Daily Heritage Spotlight ────────────

const kErtUrl = 'https://ert.ly';

String _spotlightShareText(AppState s, DailyHeritage h) => s.ar
    ? '🏛️ اكتشاف اليوم على منصة ERT:\n${h.titleAr} (${h.eraAr})\n${h.teaserAr}\n\nاكتشف المزيد عبر: $kErtUrl'
    : '🏛️ ${s.t('اكتشاف اليوم', "Today's discovery")} — ERT:\n${h.titleEn} (${h.eraEn})\n${h.teaserEn}\n\n${s.t('اكتشف المزيد عبر', 'Discover more at')}: $kErtUrl';

/// Web Share API, falling back to the clipboard + snackbar.
Future<void> shareSpotlight(BuildContext context, AppState s, DailyHeritage h) async {
  final text = _spotlightShareText(s, h);
  final r = await pwaShare(text);
  if (r != 'unavailable') return; // shared or user cancelled
  await Clipboard.setData(ClipboardData(text: text));
  if (!context.mounted) return;
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(s.t('تم نسخ النص للمشاركة!', 'Text copied for sharing!'))));
}

Future<void> _openSpotlightMaps(BuildContext context, AppState s, DailyHeritage h) async {
  final ok = await launchUrl(
      Uri.parse('https://www.google.com/maps/search/?api=1&query=${h.lat},${h.lon}'),
      mode: LaunchMode.externalApplication);
  if (!ok && context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(s.t('تعذر فتح خرائط Google', 'Could not open Google Maps'))));
  }
}

class _SpotlightBadge extends StatelessWidget {
  final String label;
  final IconData icon;
  const _SpotlightBadge(this.label, this.icon);

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          gradient: kGoldGradient,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, size: 14, color: const Color(0xFF2B0805)),
          const SizedBox(width: 4),
          Text(label,
              style: GoogleFonts.tajawal(
                  fontSize: 12, fontWeight: FontWeight.w800, color: const Color(0xFF2B0805))),
        ]),
      );
}

/// Home-screen card for today's entry.
class DailySpotlightCard extends StatelessWidget {
  final AppState state;
  const DailySpotlightCard({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final s = state;
    final h = todaysHeritage();
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: () => showSpotlightSheet(context, s, h),
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: kGold.withValues(alpha: 0.45)),
              gradient: LinearGradient(
                begin: AlignmentDirectional.topStart,
                end: AlignmentDirectional.bottomEnd,
                colors: [surfaceColor, heroTop.withValues(alpha: 0.85)],
              ),
              boxShadow: [
                BoxShadow(color: kGold.withValues(alpha: 0.12), blurRadius: 18),
              ],
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                _SpotlightBadge(s.t('اكتشاف اليوم', "Today's discovery"),
                    Icons.auto_awesome),
                const Spacer(),
                Icon(h.isLandmark ? Icons.account_balance_outlined : Icons.person_outline,
                    color: inkGold, size: 20),
              ]),
              const SizedBox(height: 12),
              Text(s.ar ? h.titleAr : s.t(h.titleAr, h.titleEn), style: titleStyle(21)),
              const SizedBox(height: 2),
              Text(s.ar ? h.eraAr : h.eraEn,
                  style: GoogleFonts.tajawal(fontSize: 13, color: inkGold)),
              const SizedBox(height: 8),
              Text(s.ar ? h.teaserAr : s.t(h.teaserAr, h.teaserEn), style: subStyle(14)),
              const SizedBox(height: 12),
              Row(children: [
                TextButton.icon(
                  onPressed: () => showSpotlightSheet(context, s, h),
                  icon: const Icon(Icons.menu_book_outlined, size: 18),
                  label: Text(s.t('اقرأ المزيد', 'Read more')),
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: () => shareSpotlight(context, s, h),
                  icon: const Icon(Icons.ios_share, size: 18),
                  label: Text(s.t('مشاركة', 'Share')),
                ),
              ]),
            ]),
          ),
        ),
      ),
    );
  }
}

void showSpotlightSheet(BuildContext context, AppState s, DailyHeritage h) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: surfaceColor,
    shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(26))),
    builder: (ctx) => SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 14, 22, 22),
        child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                    width: 44,
                    height: 4,
                    decoration: BoxDecoration(
                        color: kGold.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(4))),
              ),
              const SizedBox(height: 16),
              _SpotlightBadge(
                  h.isLandmark ? s.t('معلم', 'Landmark') : s.t('شخصية تاريخية', 'Historical figure'),
                  h.isLandmark ? Icons.account_balance_outlined : Icons.person_outline),
              const SizedBox(height: 12),
              Text(s.ar ? h.titleAr : s.t(h.titleAr, h.titleEn), style: titleStyle(24)),
              Text(s.ar ? h.eraAr : h.eraEn,
                  style: GoogleFonts.tajawal(fontSize: 14, color: inkGold)),
              const SizedBox(height: 14),
              Text(s.ar ? h.bodyAr : s.t(h.bodyAr, h.bodyEn),
                  style: subStyle(15).copyWith(height: 1.7)),
              const SizedBox(height: 22),
              if (h.isLandmark) ...[
                GlassButton(
                  height: 50,
                  label: s.t('افتح في خرائط Google', 'Open in Google Maps'),
                  icon: Icons.map_outlined,
                  onPressed: () => _openSpotlightMaps(ctx, s, h),
                ),
                const SizedBox(height: 12),
              ],
              GoldButton(
                height: 50,
                label: s.t('مشاركة', 'Share'),
                icon: Icons.ios_share,
                onPressed: () => shareSpotlight(ctx, s, h),
              ),
            ]),
      ),
    ),
  );
}
