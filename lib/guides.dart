part of 'main.dart';

// ───────────────────── Historical AI guides (personas) ──────────────────────
// The Smart Guide chat can be led by Emperor Septimius Severus or by Medusa of
// Leptis Magna. Each guide has its own greeting, tone (system prompt), quick
// questions and animated portrait (web/assets/guides/). Text chat only.

enum GuideId { severus, medusa }

class GuideProfile {
  final GuideId id;
  final bool male;
  const GuideProfile(this.id, {required this.male});

  String name(AppState s) => id == GuideId.severus
      ? s.t('الإمبراطور سيبتيموس سيفيروس', 'Emperor Septimius Severus')
      : s.t('ميدوسا', 'Medusa');

  String short(AppState s) =>
      id == GuideId.severus ? s.t('سيفيروس', 'Severus') : s.t('ميدوسا', 'Medusa');

  String badge(AppState s) => id == GuideId.severus
      ? s.t('إمبراطور روما وابن لبدة الكبرى', 'Emperor of Rome and son of Leptis Magna')
      : s.t('حارسة الفنون وأسرار الحضارة', 'Guardian of the arts and the secrets of civilization');

  String desc(AppState s) => id == GuideId.severus
      ? s.t('جولة استراتيجية ومعمارية في تاريخ الإمبراطوريات، المسارح، الأقواس، والحصون الليبية.',
          'A strategic, architectural journey through the history of empires, theatres, arches and Libyan fortresses.')
      : s.t('رحلة شاعرية في روائع الفسيفساء، المنحوتات، الفلسفة القورينائية، وتراث الواحات.',
          'A poetic journey through masterpiece mosaics, sculpture, Cyrenaic philosophy and oasis heritage.');

  String cta(AppState s) => id == GuideId.severus
      ? s.t('تحدث مع سيفيروس', 'Talk with Severus')
      : s.t('تحدث مع ميدوسا', 'Talk with Medusa');

  String greeting(AppState s) => id == GuideId.severus
      ? s.t('أهلاً بك في رحاب إرث. أنا الإمبراطور سيبتيموس سيفيروس، ابن لبدة الكبرى. سلني عما شئت من أسرار العمارة وتاريخ الحضارات الليبية.',
          'Salve, traveller! I am Septimius Severus, son of Leptis Magna and emperor of Rome. Ask me about the arches, theatres, forts and strategies that shaped Libya.')
      : s.t('مرحباً بك في عالم الجمال والتاريخ. أنا ميدوسا، حارسة الفنون وأسرار لبدة وقورينا. دعنا نستكشف معاً روائع الفسيفساء والآثار الخالدة.',
          'Welcome, seeker of beauty. I am Medusa, guardian of the Severan Forum of Leptis Magna. Ask me about mosaics, sculpture, Cyrenaic philosophy and the secrets of the oases.');

  String speaking(AppState s) => id == GuideId.severus
      ? s.t('يتحدث الآن…', 'Speaking…')
      : s.t('تتحدث الآن…', 'Speaking…');

  String thinking(AppState s) =>
      id == GuideId.severus ? s.t('يفكر…', 'Thinking…') : s.t('تفكر…', 'Thinking…');

  List<String> chips(AppState s) => id == GuideId.severus
      ? [
          s.t('حدثني عن قوسك في لبدة الكبرى', 'Tell me about your arch in Leptis Magna'),
          s.t('كيف بُني مسرح لبدة الكبرى؟', 'How was the Leptis Magna theatre built?'),
          s.t('ما الحصون الرومانية التي حرست ليبيا؟', 'Which Roman forts guarded Libya?'),
          if (s.isExpertRole) s.t('ما هو Paraloid B-72؟', 'What is Paraloid B-72?'),
        ]
      : [
          s.t('حدثيني عن فسيفساء زليتن', 'Tell me about the Zliten mosaics'),
          s.t('من هم فلاسفة المدرسة القورينائية؟', 'Who were the Cyrenaic philosophers?'),
          s.t('ما أسرار غدامس؟', 'What secrets does Ghadames hold?'),
          if (s.isExpertRole) s.t('كيف أعالج تزهر الأملاح؟', 'How do I treat salt efflorescence?'),
        ];

  /// How the guide speaks (the facts themselves come only from the app's
  /// own text, see guide_grounding.dart).
  String voiceStyle(AppState s) => id == GuideId.severus
      ? s.t('تحدّث بصيغة المتكلم بوقار إمبراطور وقائد وبانٍ، بجمل واضحة قوية.',
          'Speak in the first person with the calm authority of an emperor, general and builder, in clear, strong sentences.')
      : s.t('تحدّثي بصيغة المتكلمة المؤنثة بصوت دافئ شاعري حكيم، فأنتِ روح حارسة للفن لا وحش.',
          'Speak in the first person as a woman, with a warm, poetic, wise voice: you are a guardian spirit of art, not a monster.');
}

const kGuides = {
  GuideId.severus: GuideProfile(GuideId.severus, male: true),
  GuideId.medusa: GuideProfile(GuideId.medusa, male: false),
};

// Columns: it, fr, tr, zh, ru, ja (merged into kI18n).
const _guideRows = <String, List<String>>{
  'Choose your historical guide for this journey': ['Scegli la tua guida storica per questo viaggio', 'Choisissez votre guide historique pour ce voyage', 'Bu yolculuk için tarihi rehberinizi seçin', '为这次旅程选择您的历史向导', 'Выберите исторического гида для этого путешествия', 'この旅の歴史ガイドを選んでください'],
  'Emperor Septimius Severus': ['Imperatore Settimio Severo', 'Empereur Septime Sévère', 'İmparator Septimius Severus', '塞普蒂米乌斯·塞维鲁皇帝', 'Император Септимий Север', 'セプティミウス・セウェルス帝'],
  'Emperor of Rome and son of Leptis Magna': ['Imperatore di Roma e figlio di Leptis Magna', 'Empereur de Rome et fils de Leptis Magna', 'Roma İmparatoru ve Leptis Magna\'nın oğlu', '罗马皇帝，大莱普提斯之子', 'Император Рима и сын Лептис-Магны', 'ローマ皇帝にしてレプティス・マグナの子'],
  'A strategic, architectural journey through the history of empires, theatres, arches and Libyan fortresses.': ['Un viaggio strategico e architettonico nella storia degli imperi, dei teatri, degli archi e delle fortezze libiche.', 'Un voyage stratégique et architectural à travers l\'histoire des empires, des théâtres, des arcs et des forteresses libyennes.', 'İmparatorlukların, tiyatroların, takların ve Libya kalelerinin tarihinde stratejik ve mimari bir yolculuk.', '一场穿越帝国、剧场、凯旋门与利比亚要塞历史的战略与建筑之旅。', 'Стратегическое и архитектурное путешествие по истории империй, театров, арок и ливийских крепостей.', '帝国、劇場、凱旋門、リビアの要塞の歴史をめぐる戦略と建築の旅。'],
  'Talk with Severus': ['Parla con Severo', 'Parler avec Sévère', 'Severus ile konuş', '与塞维鲁对话', 'Поговорить с Севером', 'セウェルスと話す'],
  'Medusa of Leptis Magna': ['Medusa di Leptis Magna', 'Méduse de Leptis Magna', 'Leptis Magna Medusası', '大莱普提斯的美杜莎', 'Медуза из Лептис-Магны', 'レプティス・マグナのメドゥーサ'],
  'Guardian of the arts and the secrets of civilization': ['Custode delle arti e dei segreti della civiltà', 'Gardienne des arts et des secrets de la civilisation', 'Sanatların ve medeniyetin sırlarının koruyucusu', '艺术与文明奥秘的守护者', 'Хранительница искусств и тайн цивилизации', '芸術と文明の秘密の守護者'],
  'A poetic journey through masterpiece mosaics, sculpture, Cyrenaic philosophy and oasis heritage.': ['Un viaggio poetico tra capolavori di mosaico, scultura, filosofia cirenaica e patrimonio delle oasi.', 'Un voyage poétique parmi les chefs-d\'œuvre de la mosaïque, la sculpture, la philosophie cyrénaïque et le patrimoine des oasis.', 'Mozaik şaheserleri, heykeller, Kirene felsefesi ve vaha mirası arasında şiirsel bir yolculuk.', '一场穿越马赛克杰作、雕塑、昔兰尼学派哲学与绿洲遗产的诗意之旅。', 'Поэтическое путешествие по шедеврам мозаики, скульптуре, киренской философии и наследию оазисов.', 'モザイクの傑作、彫刻、キュレネ派哲学、オアシスの遺産をめぐる詩的な旅。'],
  'Talk with Medusa': ['Parla con Medusa', 'Parler avec Méduse', 'Medusa ile konuş', '与美杜莎对话', 'Поговорить с Медузой', 'メドゥーサと話す'],
  'Severus': ['Severo', 'Sévère', 'Severus', '塞维鲁', 'Север', 'セウェルス'],
  'Medusa': ['Medusa', 'Méduse', 'Medusa', '美杜莎', 'Медуза', 'メドゥーサ'],
  'Salve, traveller! I am Septimius Severus, son of Leptis Magna and emperor of Rome. Ask me about the arches, theatres, forts and strategies that shaped Libya.': ['Salve, viaggiatore! Sono Settimio Severo, figlio di Leptis Magna e imperatore di Roma. Chiedimi degli archi, dei teatri, delle fortezze e delle strategie che hanno plasmato la Libia.', 'Salve, voyageur ! Je suis Septime Sévère, fils de Leptis Magna et empereur de Rome. Interroge-moi sur les arcs, les théâtres, les forts et les stratégies qui ont façonné la Libye.', 'Salve, yolcu! Ben Septimius Severus, Leptis Magna\'nın oğlu ve Roma imparatoruyum. Bana Libya\'yı şekillendiren takları, tiyatroları, kaleleri ve stratejileri sor.', '你好，旅人！我是塞普蒂米乌斯·塞维鲁，大莱普提斯之子、罗马皇帝。问我关于塑造利比亚的凯旋门、剧场、要塞与战略吧。', 'Salve, путник! Я Септимий Север, сын Лептис-Магны и император Рима. Спрашивай меня об арках, театрах, крепостях и стратегиях, создавших Ливию.', 'ようこそ、旅人よ！我はセプティミウス・セウェルス、レプティス・マグナの子にしてローマ皇帝である。リビアを形づくった凱旋門、劇場、要塞、戦略について尋ねよ。'],
  'Welcome, seeker of beauty. I am Medusa, guardian of the Severan Forum of Leptis Magna. Ask me about mosaics, sculpture, Cyrenaic philosophy and the secrets of the oases.': ['Benvenuto, cercatore di bellezza. Sono Medusa, custode del Foro Severiano di Leptis Magna. Chiedimi dei mosaici, della scultura, della filosofia cirenaica e dei segreti delle oasi.', 'Bienvenue, chercheur de beauté. Je suis Méduse, gardienne du Forum sévérien de Leptis Magna. Interroge-moi sur les mosaïques, la sculpture, la philosophie cyrénaïque et les secrets des oasis.', 'Hoş geldin, güzellik arayıcısı. Ben Medusa, Leptis Magna\'daki Severus Forumu\'nun koruyucusuyum. Bana mozaikleri, heykelleri, Kirene felsefesini ve vahaların sırlarını sor.', '欢迎你，追寻美的人。我是美杜莎，大莱普提斯塞维鲁广场的守护者。问我关于马赛克、雕塑、昔兰尼学派哲学和绿洲的秘密吧。', 'Добро пожаловать, искатель красоты. Я Медуза, хранительница Северова форума Лептис-Магны. Спрашивай меня о мозаиках, скульптуре, киренской философии и тайнах оазисов.', 'ようこそ、美を求める人よ。私はメドゥーサ、レプティス・マグナのセウェルス広場の守護者。モザイク、彫刻、キュレネ派哲学、オアシスの秘密について聞いてください。'],
  'Tell me about your arch in Leptis Magna': ['Parlami del tuo arco a Leptis Magna', 'Parle-moi de ton arc à Leptis Magna', 'Bana Leptis Magna\'daki takından bahset', '讲讲你在大莱普提斯的凯旋门', 'Расскажи о своей арке в Лептис-Магне', 'レプティス・マグナのあなたの凱旋門について教えて'],
  'How was the Leptis Magna theatre built?': ['Come fu costruito il teatro di Leptis Magna?', 'Comment le théâtre de Leptis Magna a-t-il été construit ?', 'Leptis Magna tiyatrosu nasıl inşa edildi?', '大莱普提斯剧场是如何建造的？', 'Как был построен театр Лептис-Магны?', 'レプティス・マグナの劇場はどのように建てられたの？'],
  'Which Roman forts guarded Libya?': ['Quali forti romani difendevano la Libia?', 'Quels forts romains gardaient la Libye ?', 'Libya\'yı hangi Roma kaleleri korudu?', '哪些罗马要塞守卫着利比亚？', 'Какие римские крепости охраняли Ливию?', 'どのローマの砦がリビアを守っていたの？'],
  'Tell me about the Zliten mosaics': ['Parlami dei mosaici di Zliten', 'Parle-moi des mosaïques de Zliten', 'Bana Zliten mozaiklerinden bahset', '讲讲兹利坦马赛克', 'Расскажи о мозаиках Злитена', 'ズリテンのモザイクについて教えて'],
  'Who were the Cyrenaic philosophers?': ['Chi erano i filosofi cirenaici?', 'Qui étaient les philosophes cyrénaïques ?', 'Kirene filozofları kimlerdi?', '昔兰尼学派的哲学家是谁？', 'Кто такие киренские философы?', 'キュレネ派の哲学者とは誰？'],
  'What secrets does Ghadames hold?': ['Quali segreti custodisce Ghadames?', 'Quels secrets recèle Ghadamès ?', 'Gadames hangi sırları saklıyor?', '古达米斯藏着哪些秘密？', 'Какие тайны хранит Гадамес?', 'ガダメスにはどんな秘密があるの？'],
  'Stop': ['Ferma', 'Arrêter', 'Durdur', '停止', 'Стоп', '停止'],
  'Voice': ['Voce', 'Voix', 'Ses', '语音', 'Голос', '音声'],
  '⏹ Stop audio': ['⏹ Ferma audio', '⏹ Arrêter l’audio', '⏹ Sesi durdur', '⏹ 停止语音', '⏹ Остановить звук', '⏹ 音声を停止'],
  '🔊 Listen': ['🔊 Ascolta la risposta', '🔊 Écouter la réponse', '🔊 Yanıtı dinle', '🔊 收听回复', '🔊 Прослушать ответ', '🔊 返答を聞く'],
  'Speaking…': ['Sta parlando…', 'Parle…', 'Konuşuyor…', '正在讲述…', 'Говорит…', '話しています…'],
  'Retry': ['Riprova', 'Réessayer', 'Tekrar dene', '重试', 'Повторить', '再試行'],
  'Voice narration is not available in this browser.': ['La narrazione vocale non è disponibile in questo browser.', 'La narration vocale n’est pas disponible dans ce navigateur.', 'Sesli anlatım bu tarayıcıda kullanılamıyor.', '此浏览器不支持语音朗读。', 'Озвучивание недоступно в этом браузере.', 'このブラウザでは音声読み上げを利用できません。'],
  'Guide': ['Guida', 'Guide', 'Rehber', '向导', 'Гид', 'ガイド'],
  'Thinking…': ['Sta pensando…', 'Réfléchit…', 'Düşünüyor…', '正在思考…', 'Думает…', '考えています…'],
  'Change guide': ['Cambia guida', 'Changer de guide', 'Rehberi değiştir', '更换向导', 'Сменить гида', 'ガイドを変更'],
  'AI role-play inspired by history — verify key facts.': ['Interpretazione IA ispirata alla storia: verifica i fatti principali.', 'Incarnation IA inspirée de l\'histoire — vérifiez les faits clés.', 'Tarihten esinlenen yapay zekâ canlandırması — önemli bilgileri doğrulayın.', '受历史启发的AI角色扮演——请核实关键事实。', 'ИИ-образ по мотивам истории — проверяйте ключевые факты.', '歴史に着想を得たAIロールプレイです。重要な事実は確認してください。'],
};

// ───────────────────────── Character portraits ──────────────────────────────

/// Cinematic portraits, served from web/assets/guides/ (512px WebP, ~50 KB
/// each) and precached at start-up ([precacheGuidePortraits]).
String guidePortraitUrl(GuideId id) =>
    id == GuideId.severus ? 'assets/guides/severus.webp' : 'assets/guides/medusa.webp';

/// Starts downloading and decoding both portraits right after the first
/// frame, so opening the guide shows them at once.
void precacheGuidePortraits(BuildContext context) {
  for (final id in GuideId.values) {
    precacheImage(NetworkImage(guidePortraitUrl(id)), context, onError: (_, __) {});
  }
}

/// Plain wine-and-gold disc with the guide's initial, shown only while the
/// portrait is still loading or if it cannot be fetched.
class _PortraitPlaceholder extends StatelessWidget {
  final GuideId id;
  final double size;
  const _PortraitPlaceholder({required this.id, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        gradient: RadialGradient(
            colors: [Color(0xFF4A1218), kWine, kObsidian], stops: [0, 0.7, 1]),
      ),
      child: Text(
        id == GuideId.severus ? 'S' : 'M',
        style: TextStyle(
          color: kGoldLight.withValues(alpha: 0.7),
          fontSize: size * 0.38,
          fontWeight: FontWeight.w700,
          height: 1,
        ),
      ),
    );
  }
}

/// Circular portrait that fades in once decoded. Painted inside its own
/// RepaintBoundary so the bust's breathing transform only re-composites it.
class GuidePortrait extends StatelessWidget {
  final GuideId id;
  final double size;
  const GuidePortrait({super.key, required this.id, required this.size});

  @override
  Widget build(BuildContext context) {
    final fallback = _PortraitPlaceholder(id: id, size: size);
    return RepaintBoundary(
      child: SizedBox.square(
        dimension: size,
        child: Image.network(
          guidePortraitUrl(id),
          width: size,
          height: size,
          fit: BoxFit.cover,
          filterQuality: FilterQuality.medium,
          gaplessPlayback: true,
          semanticLabel: id == GuideId.severus ? 'Septimius Severus' : 'Medusa',
          frameBuilder: (context, child, frame, sync) {
            if (sync) return child; // already cached: no fade
            return Stack(fit: StackFit.expand, children: [
              if (frame == null) fallback,
              AnimatedOpacity(
                opacity: frame == null ? 0 : 1,
                duration: const Duration(milliseconds: 450),
                curve: Curves.easeOut,
                child: child,
              ),
            ]);
          },
          errorBuilder: (context, _, __) => fallback,
        ),
      ),
    );
  }
}

/// Small circular avatar indicator (persona switch, chat bubbles).
class GuideAvatar extends StatelessWidget {
  final GuideId id;
  final double size;
  final bool ring;
  const GuideAvatar({super.key, required this.id, this.size = 22, this.ring = true});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: kWine,
        border: ring ? Border.all(color: kGoldLight, width: size > 30 ? 1.6 : 1.1) : null,
      ),
      child: ClipOval(child: GuidePortrait(id: id, size: size)),
    );
  }
}

/// Full-screen portrait overlay with a composited fade/scale-in.
Future<void> showGuidePortrait(BuildContext context, GuideProfile g, AppState s) {
  return showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: s.t('إغلاق', 'Close'),
    barrierColor: Colors.black.withValues(alpha: 0.78),
    transitionDuration: const Duration(milliseconds: 320),
    pageBuilder: (ctx, _, __) {
      final side = math.min(MediaQuery.of(ctx).size.shortestSide * 0.78, 420.0);
      return SafeArea(
        child: Center(
          child: GestureDetector(
            onTap: () => Navigator.of(ctx).pop(),
            child: Material(
              type: MaterialType.transparency,
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Container(
                  width: side,
                  height: side,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: kWine,
                    border: Border.all(color: kGoldLight, width: 3),
                  ),
                  child: ClipOval(child: GuidePortrait(id: g.id, size: side)),
                ),
                const SizedBox(height: 16),
                Text(g.name(s),
                    textAlign: TextAlign.center,
                    style: titleStyle(22).copyWith(color: kBeige)),
                const SizedBox(height: 6),
                Text(g.badge(s),
                    textAlign: TextAlign.center,
                    style: captionStyle(13).copyWith(color: kGoldLight)),
              ]),
            ),
          ),
        ),
      );
    },
    transitionBuilder: (ctx, anim, _, child) {
      final c = CurvedAnimation(parent: anim, curve: Curves.easeOutCubic);
      return FadeTransition(
        opacity: c,
        child: ScaleTransition(scale: Tween(begin: 0.94, end: 1.0).animate(c), child: child),
      );
    },
  );
}

/// One-shot fade-in (opacity only, so it stays on the compositor).
class FadeInOnce extends StatefulWidget {
  final Widget child;
  final Duration delay;
  final Duration duration;
  const FadeInOnce(
      {super.key,
      required this.child,
      this.delay = Duration.zero,
      this.duration = const Duration(milliseconds: 420)});

  @override
  State<FadeInOnce> createState() => _FadeInOnceState();
}

class _FadeInOnceState extends State<FadeInOnce> with SingleTickerProviderStateMixin {
  late final AnimationController _a = AnimationController(vsync: this, duration: widget.duration);
  Timer? _t;

  @override
  void initState() {
    super.initState();
    _t = Timer(widget.delay, () {
      if (mounted) _a.forward();
    });
  }

  @override
  void dispose() {
    _t?.cancel();
    _a.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      FadeTransition(opacity: CurvedAnimation(parent: _a, curve: Curves.easeOut), child: widget.child);
}

// ───────────────────────── Animated talking bust ────────────────────────────

/// Character portrait in a gold medallion frame. It breathes gently when
/// idle; while [active] it breathes deeper, the gold aura pulses, golden
/// soundwave rings ripple outwards and (with [wave]) a gold equalizer
/// animates underneath.
class GuideBust extends StatefulWidget {
  final GuideId id;
  final double size;
  final bool active;
  final bool wave;
  /// Gentle breathing while idle (the chat stage). Picker cards stay still.
  final bool breathe;
  final VoidCallback? onTap;
  const GuideBust(
      {super.key,
      required this.id,
      this.size = 120,
      this.active = false,
      this.wave = false,
      this.breathe = false,
      this.onTap});

  @override
  State<GuideBust> createState() => _GuideBustState();
}

class _GuideBustState extends State<GuideBust> {
  // Animation phase 0..1 over a 4.8s cycle, driven by a Timer instead of
  // vsync: 25fps while speaking, 10fps for idle breathing on the chat stage
  // (its motion is sub-pixel per step, so the low rate is invisible), and no
  // ticking at all for still busts such as the picker cards. The portrait itself sits in a RepaintBoundary, so each tick
  // only re-composites a transform. Ticking pauses when the bust is offstage.
  static const _cycleMs = 4800;
  final _c = ValueNotifier<double>(0);
  final _clock = Stopwatch()..start();
  Timer? _timer;
  int _period = 0;
  bool _visible = true;

  void _schedule() {
    final want = !_visible ? 0 : (widget.active ? 40 : (widget.breathe ? 100 : 0));
    if (want == _period) return;
    _timer?.cancel();
    _timer = null;
    _period = want;
    if (want == 0) return;
    _timer = Timer.periodic(Duration(milliseconds: want), (_) {
      _c.value = (_clock.elapsedMilliseconds % _cycleMs) / _cycleMs;
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _visible = TickerMode.valuesOf(context).enabled;
    _schedule();
  }

  @override
  void didUpdateWidget(GuideBust old) {
    super.didUpdateWidget(old);
    _schedule();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sz = widget.size;
    final portrait = GuidePortrait(id: widget.id, size: sz * 0.9);
    final body = RepaintBoundary(
      child: AnimatedBuilder(
        animation: _c,
        child: portrait,
        builder: (context, portrait) {
          final t = _c.value;
          final a = widget.active;
          final breathe = math.sin(t * 2 * math.pi * 2);
          final glow = a ? 0.55 + 0.25 * math.sin(t * 2 * math.pi * 6) : 0.18;
          final bust = SizedBox(
            width: sz,
            height: sz,
            child: Stack(alignment: Alignment.center, children: [
              // Aura.
              Container(
                width: sz,
                height: sz,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  // Glow is a plain radial gradient: an animated blurred
                  // BoxShadow here was re-blurred every frame while speaking.
                  gradient: RadialGradient(colors: [
                    kGoldLight.withValues(alpha: 0.42 * glow),
                    kGold.withValues(alpha: 0.18 * glow),
                    Colors.transparent,
                  ], stops: const [0.5, 0.78, 1]),
                ),
              ),
              // Medallion with the bust.
              Container(
                width: sz * 0.9,
                height: sz * 0.9,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const RadialGradient(
                      colors: [Color(0xFF4A1218), kWine, kObsidian],
                      stops: [0, 0.7, 1]),
                  border: Border.all(
                      color: kGoldLight.withValues(alpha: a ? 1 : 0.75),
                      width: sz * 0.022),
                ),
                child: ClipOval(
                  child: Transform.translate(
                    offset: Offset(0, -breathe * sz * (a ? 0.010 : 0.005)),
                    child: Transform.scale(
                      scale: 1.03 + breathe * (a ? 0.016 : 0.008),
                      alignment: Alignment.bottomCenter,
                      child: portrait,
                    ),
                  ),
                ),
              ),
              // Golden soundwave rings rippling out while speaking.
              if (a)
                for (final ph in const [0.0, 0.5])
                  Builder(builder: (_) {
                    final r = (t * 6 + ph) % 1;
                    return Container(
                      width: sz * (0.92 + 0.08 * r),
                      height: sz * (0.92 + 0.08 * r),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: kGoldLight.withValues(alpha: 0.65 * (1 - r)),
                            width: 1.6),
                      ),
                    );
                  }),
            ]),
          );
          if (!widget.wave) return bust;
          return Column(mainAxisSize: MainAxisSize.min, children: [
            bust,
            const SizedBox(height: 6),
            GoldWaveform(t: t, active: a, width: sz),
          ]);
        },
      ),
    );
    if (widget.onTap == null) return body;
    return GestureDetector(onTap: widget.onTap, child: body);
  }
}

/// Gold equalizer bars ("موجات صوتية ذهبية"), driven by the bust's clock.
class GoldWaveform extends StatelessWidget {
  final double t;
  final bool active;
  final double width;
  final int bars;
  const GoldWaveform(
      {super.key, required this.t, required this.active, this.width = 110, this.bars = 13});

  @override
  Widget build(BuildContext context) {
    final bw = width / (bars * 1.8);
    return SizedBox(
      width: width,
      height: 22,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          for (var i = 0; i < bars; i++)
            Container(
              width: bw,
              height: active
                  ? 4 +
                      17 *
                          (math.sin(t * 2 * math.pi * (9 + i % 4) + i * 0.9).abs() *
                              (1 - (i - bars / 2).abs() / bars))
                  : 3,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(bw),
                gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [kGoldPale, kGoldLight, kGold]),
              ),
            ),
        ],
      ),
    );
  }
}

// ───────────────────────── Persona selection screen ─────────────────────────

class GuidePicker extends StatelessWidget {
  final AppState state;
  final ValueChanged<GuideId> onPick;
  const GuidePicker({super.key, required this.state, required this.onPick});

  @override
  Widget build(BuildContext context) {
    final s = state;
    final cards = [
      for (final (i, g) in kGuides.values.indexed)
        FadeInOnce(
          delay: Duration(milliseconds: 60 + 140 * i),
          child: _GuideCard(state: s, guide: g, onPick: onPick, ctaDelay: 260 + 140 * i),
        ),
    ];
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
      children: [
        const Center(child: ArchEmblem(size: 44)),
        const SizedBox(height: 10),
        Text(s.t('اختر مرشدك التاريخي في هذه الجولة', 'Choose your historical guide for this journey'),
            textAlign: TextAlign.center, style: titleStyle(21)),
        const SizedBox(height: 6),
        Text(s.t('المرشد الأثري الذكي', 'AI Heritage Guide'),
            textAlign: TextAlign.center,
            style: captionStyle(13).copyWith(color: inkGold)),
        const SizedBox(height: 18),
        LayoutBuilder(builder: (context, c) {
          if (c.maxWidth >= 640) {
            return IntrinsicHeight(
              child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Expanded(child: cards[0]),
                const SizedBox(width: 16),
                Expanded(child: cards[1]),
              ]),
            );
          }
          return Column(children: [cards[0], const SizedBox(height: 16), cards[1]]);
        }),
        const SizedBox(height: 14),
        Text(
            s.t('محاكاة بالذكاء الاصطناعي مستوحاة من التاريخ — تحقّق من المعلومات المهمة.',
                'AI role-play inspired by history — verify key facts.'),
            textAlign: TextAlign.center,
            style: captionStyle(11.5)),
      ],
    );
  }
}

class _GuideCard extends StatelessWidget {
  final AppState state;
  final GuideProfile guide;
  final ValueChanged<GuideId> onPick;
  final int ctaDelay;
  const _GuideCard(
      {required this.state, required this.guide, required this.onPick, this.ctaDelay = 0});

  @override
  Widget build(BuildContext context) {
    final s = state;
    final sev = guide.id == GuideId.severus;
    return Semantics(
      button: true,
      label: guide.cta(s),
      child: TapScale(
        onTap: () => onPick(guide.id),
        child: Container(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: kGold.withValues(alpha: 0.55), width: 1.2),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [heroTop, surfaceColor],
            ),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withValues(alpha: gLight ? 0.08 : 0.35),
                  blurRadius: 18,
                  offset: const Offset(0, 8)),
            ],
          ),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            GuideBust(id: guide.id, size: 132),
            const SizedBox(height: 12),
            Text(guide.name(s), textAlign: TextAlign.center, style: titleStyle(19)),
            const SizedBox(height: 8),
            Pill(guide.badge(s),
                icon: sev ? Icons.military_tech_outlined : Icons.auto_awesome_outlined),
            const SizedBox(height: 10),
            Text(guide.desc(s),
                textAlign: TextAlign.center, style: bodyStyle(14).copyWith(height: 1.6)),
            const SizedBox(height: 14),
            // "تحدث مع سيفيروس / ميدوسا": opacity-only fade (compositor).
            FadeInOnce(
              delay: Duration(milliseconds: ctaDelay),
              duration: const Duration(milliseconds: 360),
              child: GoldButton(
                height: 48,
                red: !sev,
                icon: Icons.forum_outlined,
                label: guide.cta(s),
                onPressed: () => onPick(guide.id),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
