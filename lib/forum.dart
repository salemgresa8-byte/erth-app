part of 'main.dart';

// ─────────────────────── "المنتدى" — Coming-soon preview (UI only) ──────────

class ForumTab extends StatelessWidget {
  final AppState state;
  const ForumTab({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final s = state;
    final features = [
      (Icons.amp_stories_outlined, s.t('الستوريات', 'Stories'),
          s.t('لحظات قصيرة من رحلاتك إلى المواقع الأثرية تختفي بعد 24 ساعة.',
              'Short moments from your heritage trips that vanish after 24 hours.')),
      (Icons.slow_motion_video_outlined, s.t('الريلز', 'Reels'),
          s.t('مقاطع فيديو قصيرة تحكي التاريخ بأسلوب ممتع وسريع.',
              'Short videos that tell history in a fun, fast format.')),
      (Icons.public, s.t('مجتمع عالمي', 'Global Community'),
          s.t('تواصل مع عشاق التراث والباحثين من مختلف أنحاء العالم.',
              'Connect with heritage lovers and researchers worldwide.')),
    ];
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: kGold.withValues(alpha: 0.45)),
            gradient: LinearGradient(
              begin: AlignmentDirectional.topStart,
              end: AlignmentDirectional.bottomEnd,
              colors: [heroTop, surfaceColor.withValues(alpha: 0.9)],
            ),
            boxShadow: [BoxShadow(color: kGold.withValues(alpha: 0.14), blurRadius: 24)],
          ),
          child: Column(children: [
            const Icon(Icons.forum_outlined, size: 46, color: kGold),
            const SizedBox(height: 12),
            Text(s.t('منتدى ERT العالمي', 'ERT Global Forum'),
                textAlign: TextAlign.center, style: titleStyle(26)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                gradient: kGoldGradient,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Text(
                  s.t('قريباً • اشتراك مدفوع عند الإطلاق',
                      'Coming soon • Paid subscription at launch'),
                  textAlign: TextAlign.center,
                  style: GoogleFonts.tajawal(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF2B0805))),
            ),
          ]),
        ),
        const SizedBox(height: 18),
        for (final f in features)
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: surfaceColor.withValues(alpha: 0.75),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: kGold.withValues(alpha: 0.28)),
            ),
            child: Row(children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: kGold.withValues(alpha: 0.12),
                  border: Border.all(color: kGold.withValues(alpha: 0.4)),
                ),
                child: Icon(f.$1, color: inkGold),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(f.$2, style: titleStyle(17)),
                  const SizedBox(height: 4),
                  Text(f.$3, style: captionStyle(13.5)),
                ]),
              ),
              Icon(Icons.lock_outline, size: 18, color: inkMuted),
            ]),
          ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: kGold.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: kGold.withValues(alpha: 0.5)),
          ),
          child: Row(children: [
            Icon(Icons.workspace_premium_outlined, color: inkGold),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                  s.t('ستكون هذه الميزة متاحة بنظام الاشتراك المدفوع فور افتتاحها رسمياً.',
                      'This feature will be available as a paid subscription once it officially launches.'),
                  style: subStyle(14)),
            ),
          ]),
        ),
      ],
    );
  }
}

/// Nav icon with a small gold "قريباً" badge.
Widget forumNavIcon(AppState s) => Badge(
      backgroundColor: kGold,
      textColor: const Color(0xFF2B0805),
      offset: const Offset(14, -6),
      label: Text(s.t('قريباً', 'Soon'),
          style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w800)),
      child: const Icon(Icons.forum_outlined),
    );
