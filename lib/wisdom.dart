part of 'main.dart';

// ─────────────────────── "حكمة اليوم" Wisdom of the Day ─────────────────────
// One short maxim per day: index = dayOfYear % count, cached per date so the
// card never changes when the app is reopened the same day.

class Wisdom {
  final String ar, en;
  const Wisdom(this.ar, this.en);
}

const _wm = 'https://upload.wikimedia.org/wikipedia/commons/thumb';

/// Monochrome statue photos, cycled under the quotes.
const _kWisdomImages = <String>[
  '$_wm/d/da/Vista_de_la_Estatua_Ecuestre_de_Carlos_IV_%28El_Caballito%29_de_Tols%C3%A1_%28CDMX%29_1.JPG/960px-Vista_de_la_Estatua_Ecuestre_de_Carlos_IV_%28El_Caballito%29_de_Tols%C3%A1_%28CDMX%29_1.JPG',
  '$_wm/8/89/Nero_1.JPG/960px-Nero_1.JPG',
  '$_wm/7/7c/Marble_head_of_Alexander_the_Great%2C_tough_type._Roman_copy_%282nd_century_CE%29_of_an_original_%28c._330_BCE%29._Altes_Museum%2C_Berlin.jpg/960px-Marble_head_of_Alexander_the_Great%2C_tough_type._Roman_copy_%282nd_century_CE%29_of_an_original_%28c._330_BCE%29._Altes_Museum%2C_Berlin.jpg',
  '$_wm/d/d5/Augustus_Prima_Porta_BM_GR1812.6-15.1_%28head%29.jpg/960px-Augustus_Prima_Porta_BM_GR1812.6-15.1_%28head%29.jpg',
  '$_wm/b/b1/Leonidas_Statue.jpg/960px-Leonidas_Statue.jpg',
  '$_wm/5/52/A_statue_of_Emperor_Septimius_Severus_2.jpg/960px-A_statue_of_Emperor_Septimius_Severus_2.jpg',
  '$_wm/0/0d/Marcus_Aurelius_Glyptothek_M%C3%BCnchen_%283x4_cropped%29.jpg/960px-Marcus_Aurelius_Glyptothek_M%C3%BCnchen_%283x4_cropped%29.jpg',
  '$_wm/2/24/Agamemnon_mask_NAMA_Athens_Greece.jpg/960px-Agamemnon_mask_NAMA_Athens_Greece.jpg',
  '$_wm/b/ba/Epictetus_portrait_from_Les_Morales_de_Plutarque%2C_S%C3%A9n%C3%A8que%2C_Socrate_et_Epict%C3%A8te%2C_1653%2C_Indian_ink.png/960px-Epictetus_portrait_from_Les_Morales_de_Plutarque%2C_S%C3%A9n%C3%A8que%2C_Socrate_et_Epict%C3%A8te%2C_1653%2C_Indian_ink.png',
  '$_wm/7/75/Ares_Ludovisi_Altemps_Inv8602_n2.jpg/960px-Ares_Ludovisi_Altemps_Inv8602_n2.jpg',
];

/// Original ERT maxims (proofread; each ≤ 25 words).
const kWisdom = <Wisdom>[
  Wisdom('الحجر لا ينسى من نحته؛ نحن من ننسى.',
      'Stone never forgets who carved it; we are the ones who forget.'),
  Wisdom('من لا يعرف جذوره تقتلعه أول ريح.',
      'Whoever does not know their roots is uprooted by the first wind.'),
  Wisdom('الأثر الذي لا نحرسه اليوم سنبكي عليه غدًا.',
      'The monument we fail to guard today, we will mourn tomorrow.'),
  Wisdom('كل شقٍّ في جدارٍ قديم سؤالٌ ينتظر من يصغي إليه.',
      'Every crack in an old wall is a question waiting for someone to listen.'),
  Wisdom('الحضارة لا تُورَث كاملة؛ كل جيلٍ يرمّم نصيبه منها.',
      'Civilization is never inherited whole; each generation restores its share.'),
  Wisdom('لبدة لم تُبنَ في يوم، ولن تُحفظ بنيّةٍ عابرة.',
      'Leptis was not built in a day, and a passing intention will not save it.'),
  Wisdom('المرمّم الماهر يضيف القليل ويحفظ الكثير.',
      'A skilled restorer adds little and preserves much.'),
  Wisdom('ما تصنعه بيدك قد يزول، وما تصنعه بإتقان يبقى.',
      'What you make by hand may fade; what you make with mastery endures.'),
  Wisdom('التاريخ لا يعيد نفسه، لكنه يترك لنا خريطة.',
      'History does not repeat itself, but it leaves us a map.'),
  Wisdom('أطلال اليوم كانت يومًا حلمَ أحدهم.',
      'Today\'s ruins were once someone\'s dream.'),
  Wisdom('من يحفظ الماضي يمنح المستقبل ذاكرة.',
      'Whoever preserves the past gives the future a memory.'),
  Wisdom('الصبر أداة المرمّم الأولى، قبل الفرشاة والإزميل.',
      'Patience is the restorer\'s first tool, before brush and chisel.'),
  Wisdom('لا تُقاس الأمم بأبراجها، بل بما تحفظه من أطلالها.',
      'Nations are measured not by their towers but by the ruins they keep.'),
  Wisdom('الصحراء تخفي أكثر مما تُظهر، وكذلك المعرفة.',
      'The desert hides more than it shows, and so does knowledge.'),
  Wisdom('نقوش أكاكوس تقول: كنّا هنا. فماذا ستقولون أنتم؟',
      'The Acacus engravings say: we were here. What will you say?'),
  Wisdom('أخذ البحر نصف أبولونيا، فلا تدع الإهمال يأخذ نصفها الآخر.',
      'The sea took half of Apollonia; don\'t let neglect take the other half.'),
  Wisdom('الأعمدة لا تقف وحدها؛ تقف لأن أساسها عميق.',
      'Columns don\'t stand alone; they stand because their foundations run deep.'),
  Wisdom('كِسرةُ فخارٍ تحكي عن بيتٍ أكثر مما يحكي قصرٌ صامت.',
      'A single shard says more about a home than a silent palace.'),
  Wisdom('لا تلمس الأثر بيدك، بل المسه بفضولك.',
      'Don\'t touch the artifact with your hand; touch it with your curiosity.'),
  Wisdom('حين تزور موقعًا أثريًا، لا تترك وراءك إلا خطاك.',
      'When you visit an ancient site, leave nothing behind but footsteps.'),
  Wisdom('الإزميل المتعجّل يكسر ما بناه قرن.',
      'A hasty chisel breaks what a century built.'),
  Wisdom('الهوية ليست ما نرثه، بل ما نختار أن نحرسه.',
      'Identity is not what we inherit, but what we choose to guard.'),
  Wisdom('كل حجرٍ في غدامس شاهدٌ على صبر من سكنوها.',
      'Every stone in Ghadames bears witness to the patience of its people.'),
  Wisdom('الماضي ليس عبئًا نحمله، بل أرضٌ نقف عليها.',
      'The past is not a burden we carry, but ground we stand on.'),
  Wisdom('التراث الذي لا يُروى يموت مرتين.',
      'Heritage left untold dies twice.'),
  Wisdom('الفسيفساء تعلّمنا أن القطع الصغيرة تصنع الصورة الكبيرة.',
      'Mosaics teach us that small pieces make the big picture.'),
  Wisdom('ابدأ بسؤال، وسيدلّك الأثر على الباقي.',
      'Start with a question; the artifact will show you the rest.'),
  Wisdom('الحِرفيّ القديم لم يوقّع عمله؛ كان إتقانه توقيعه.',
      'The ancient craftsman never signed the work; mastery was the signature.'),
  Wisdom('الرمال تدفن المدن، لكنها تحفظها أيضًا.',
      'Sand buries cities, but it also preserves them.'),
  Wisdom('لا ترمّم ما لا تفهمه؛ الفهم أولًا.',
      'Never restore what you don\'t understand. Understanding comes first.'),
  Wisdom('أصدق الترميم ما يمكن التراجع عنه.',
      'The most honest restoration is one that can be undone.'),
  Wisdom('علّمت قورينا العالم أن العلم والجمال جاران.',
      'Cyrene taught the world that science and beauty are neighbors.'),
  Wisdom('نحن ضيوفٌ عابرون في بيوتٍ بناها أجدادنا.',
      'We are passing guests in houses our ancestors built.'),
  Wisdom('الزمن نحّاتٌ لا يستريح، فاحرس ما ترك لنا.',
      'Time is a sculptor that never rests; guard what it has left us.'),
  Wisdom('من يقرأ النقوش يسمع أصواتًا عمرها آلاف السنين.',
      'Whoever reads inscriptions hears voices thousands of years old.'),
  Wisdom('صورةٌ لأثرٍ قبل تلفه قد تكون كل ما يبقى منه.',
      'A photo of an artifact before it decays may be all that remains of it.'),
  Wisdom('الأسوار القديمة لم تحمِ المدن فقط، بل حمت حكاياتها.',
      'Old walls protected not only cities but their stories.'),
  Wisdom('تعلّم من الأطلال: لا يبقى إلا ما نعتني به.',
      'Learn from ruins: only what we care for survives.'),
  Wisdom('جمالٌ صمد ألفي عام يستحق دقيقةً من تأمّلك.',
      'Beauty that has stood for two thousand years deserves a minute of yours.'),
  Wisdom('الأثر لا يتكلم، لكنه لا يكذب.',
      'An artifact does not speak, but it never lies.'),
  Wisdom('كل جيلٍ يكتب سطرًا في كتاب المكان.',
      'Every generation writes one line in the book of a place.'),
  Wisdom('حماية التراث ليست مهنة النخبة، بل واجب كل عابر.',
      'Protecting heritage is not an elite profession; it is every visitor\'s duty.'),
  Wisdom('الطريق إلى المستقبل يمرّ عبر المتحف.',
      'The road to the future runs through the museum.'),
  Wisdom('لا تنتظر أن يصير الأثر أطلالًا كي تقدّره.',
      'Don\'t wait for a monument to become a ruin before you value it.'),
  Wisdom('الملح عدوّ الحجر الصامت، والإهمال عدوّ الذاكرة الصامت.',
      'Salt is the silent enemy of stone; neglect is the silent enemy of memory.'),
  Wisdom('الطين الذي شكّله أجدادنا ما زال يحمل بصماتهم.',
      'The clay our ancestors shaped still holds their fingerprints.'),
  Wisdom('البناء القديم يعلّمنا أن التوازن أقوى من الضخامة.',
      'Old buildings teach us that balance is stronger than size.'),
  Wisdom('اسأل الحجر من أين جاء، تعرف من أنت.',
      'Ask the stone where it came from, and you will learn who you are.'),
  Wisdom('ما نهمله اليوم سيبحث عنه أحفادنا في الكتب.',
      'What we neglect today, our grandchildren will search for in books.'),
  Wisdom('تسقط الحضارات حين تنسى ما بنته.',
      'Civilizations fall when they forget what they built.'),
  Wisdom('الريح في المسرح الروماني ما زالت تؤدي العرض.',
      'The wind in the Roman theater is still performing.'),
  Wisdom('دقّة التوثيق نصف الترميم.',
      'Precise documentation is half of restoration.'),
  Wisdom('التراث ليس ماضيًا ميتًا، بل حياةٌ تنتظر من يوقظها.',
      'Heritage is not a dead past but a life waiting to be woken.'),
  Wisdom('مرّت القوافل ورحلت، وبقيت الدروب تحكي عنها.',
      'The caravans came and went; the roads still tell their story.'),
  Wisdom('الأيدي التي تحفظ أعظم من الأيدي التي تهدم.',
      'Hands that preserve are greater than hands that destroy.'),
  Wisdom('كل أثرٍ يُسرق جرحٌ في ذاكرة شعبٍ كامل.',
      'Every stolen artifact is a wound in a whole people\'s memory.'),
  Wisdom('أطِل النظر؛ فالتفاصيل الصغيرة تحمل أكبر الأسرار.',
      'Look longer; the smallest details hold the biggest secrets.'),
  Wisdom('الأرض تبوح بأسرارها لمن يحفر بصبر.',
      'The earth reveals its secrets to those who dig with patience.'),
  Wisdom('ما بُني بالصبر لا يهدمه إلا النسيان.',
      'What was built with patience can only be destroyed by forgetting.'),
  Wisdom('التراث مرآة؛ كلما اعتنيت بها رأيت نفسك أوضح.',
      'Heritage is a mirror: the more you care for it, the clearer you see yourself.'),
  Wisdom('لا يُقاس عمر الأثر بالسنين، بل بمن حفظوه.',
      'An artifact\'s age is measured not in years but in those who kept it.'),
  Wisdom('خطوةٌ واحدة في موقعٍ أثري قد تغيّر نظرتك إلى العالم.',
      'One step into an ancient site can change how you see the world.'),
  Wisdom('الضوء على حجرٍ قديم يكشف ما لا تقوله الكتب.',
      'Light on an old stone reveals what books cannot say.'),
];

String wisdomImage(int i) => _kWisdomImages[i % _kWisdomImages.length];

int _dayOfYear(DateTime d) =>
    DateTime.utc(d.year, d.month, d.day).difference(DateTime.utc(d.year)).inDays + 1;

/// Today's quote index, cached by date in SharedPreferences.
Future<int> todayWisdomIndex() async {
  final now = DateTime.now();
  final today = '${now.year}-${now.month}-${now.day}';
  final fresh = _dayOfYear(now) % kWisdom.length;
  try {
    final p = await SharedPreferences.getInstance();
    final cached = p.getInt('wisdomIdx');
    if (p.getString('wisdomDate') == today &&
        cached != null &&
        cached >= 0 &&
        cached < kWisdom.length) {
      return cached;
    }
    await p.setString('wisdomDate', today);
    await p.setInt('wisdomIdx', fresh);
  } catch (e) {
    debugPrint('[ERTH] wisdom cache unavailable: $e');
  }
  return fresh;
}

/// Grayscale (Rec. 709 luma) with ~1.4x contrast around mid-grey.
const _kMonoContrast = ColorFilter.matrix(<double>[
  0.2977, 1.0013, 0.1011, 0, -51.2, //
  0.2977, 1.0013, 0.1011, 0, -51.2, //
  0.2977, 1.0013, 0.1011, 0, -51.2, //
  0, 0, 0, 1, 0,
]);

class WisdomCard extends StatefulWidget {
  final AppState state;
  const WisdomCard({super.key, required this.state});

  @override
  State<WisdomCard> createState() => _WisdomCardState();
}

class _WisdomCardState extends State<WisdomCard> {
  late int _i = _dayOfYear(DateTime.now()) % kWisdom.length;

  @override
  void initState() {
    super.initState();
    todayWisdomIndex().then((i) {
      if (mounted && i != _i) setState(() => _i = i);
    });
  }

  Future<void> _copy() async {
    final w = kWisdom[_i];
    await Clipboard.setData(ClipboardData(text: '${w.ar}\n${w.en}\n\n— ERT · $kErtUrl'));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(widget.state.t('تم نسخ الحكمة', 'Wisdom copied'))));
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.state;
    final light = gLight;
    final surface = light ? Colors.white : const Color(0xFF141416);
    final ink = light ? const Color(0xFF1A1A1A) : const Color(0xFFECE8E1);
    final muted = light ? const Color(0xFF6B6B6B) : const Color(0xFF9A958C);
    final w = kWisdom[_i];
    final primary = s.ar ? w.ar : w.en;
    final secondary = s.ar ? w.en : w.ar;

    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: surface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: kGold.withValues(alpha: light ? 0.35 : 0.28)),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withValues(alpha: light ? 0.08 : 0.35),
                blurRadius: 22,
                offset: const Offset(0, 8)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _photo(_i),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Icon(Icons.format_quote_rounded, size: 20, color: inkGold),
                  const SizedBox(width: 6),
                  Text(s.t('حكمة اليوم', 'Wisdom of the day'),
                      style: titleStyle(15).copyWith(color: inkGold)),
                ]),
                const SizedBox(height: 10),
                Text(primary,
                    textDirection: s.ar ? TextDirection.rtl : TextDirection.ltr,
                    style: titleStyle(19).copyWith(height: 1.6, color: ink)),
                const SizedBox(height: 6),
                Text(secondary,
                    textDirection: s.ar ? TextDirection.ltr : TextDirection.rtl,
                    textAlign: TextAlign.start,
                    style: captionStyle(13).copyWith(color: muted, height: 1.5)),
              ]),
            ),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 0, 10, 8),
                child: TextButton.icon(
                  onPressed: _copy,
                  icon: Icon(Icons.copy_rounded, size: 16, color: inkGold),
                  label: Text(s.t('نسخ الحكمة', 'Copy'),
                      style: buttonStyle(13).copyWith(color: inkGold)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _photo(int i) {
    return AspectRatio(
      aspectRatio: 16 / 7,
      child: Stack(fit: StackFit.expand, children: [
        const ColoredBox(color: Color(0xFF111111)),
        ColorFiltered(
          colorFilter: _kMonoContrast,
          child: Image.network(
            wisdomImage(i),
            fit: BoxFit.cover,
            alignment: const Alignment(0, -0.35),
            filterQuality: FilterQuality.medium,
            frameBuilder: (_, child, frame, sync) => AnimatedOpacity(
              opacity: sync || frame != null ? 1 : 0,
              duration: const Duration(milliseconds: 400),
              child: child,
            ),
            errorBuilder: (_, __, ___) => const Center(
                child: Icon(Icons.account_balance, color: Colors.white24, size: 40)),
          ),
        ),
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              radius: 0.95,
              colors: [Color(0x00000000), Color(0x8C000000)],
              stops: [0.55, 1],
            ),
          ),
        ),
      ]),
    );
  }
}
