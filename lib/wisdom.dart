part of 'main.dart';

// ─────────────────────── "حكمة اليوم" Wisdom of the Day ─────────────────────
// Editorial split card: condensed English quote on ivory | monochrome statue,
// with the Arabic reflection below. Today's card = day-of-month % count;
// arrows browse the rest.

class Wisdom {
  final String en, ar, image;
  const Wisdom(this.en, this.ar, this.image);
}

const _wm = 'https://upload.wikimedia.org/wikipedia/commons/thumb';

const kWisdom = <Wisdom>[
  Wisdom(
    'Mindset is what separates the best from the rest',
    '"إل كابايتو" هي تمثال الفروسية البرونزي الشهير الذي يعود إلى عام 1803 والمقام في مدينة مكسيكو، من تصميم المعماري مانويل تولسا تكريمًا للملك كارلوس الرابع من إسبانيا. في سياق تحفيزي، تُعد "إل كابايتو" القصة الأسمى للصمود الذي لا ينكسر: تسقط الإمبراطوريات، وتتلاشى الألقاب، وتأتي العواصف السياسية وتذهب، لكن القوة الحقيقية والحِرفة الخالدة ستدومان دائمًا أطول من كل الضجيج وتظلّان شامختين عبر التاريخ.',
    '$_wm/d/da/Vista_de_la_Estatua_Ecuestre_de_Carlos_IV_%28El_Caballito%29_de_Tols%C3%A1_%28CDMX%29_1.JPG/960px-Vista_de_la_Estatua_Ecuestre_de_Carlos_IV_%28El_Caballito%29_de_Tols%C3%A1_%28CDMX%29_1.JPG',
  ),
  Wisdom(
    'Let your success make all the noise you never had to',
    'تخيّل أن تُسلّم مفاتيح أعظم إمبراطورية في العالم وأنت في السابعة عشرة فقط من عمرك. هذا ما حدث مع نيرون، الإمبراطور الروماني الذي أصبح اسمه الرمز الأبرز للسلطة المطلقة. يُعَدّ نيرون من أشدّ التحذيرات ظلمةً في التاريخ: فالثروة العارية من القيود والطموح الجامح قد يجعلان منك إلهًا بين الناس، لكن من دون انضباط من حديد، فالنار التي تشعلها ستلتهمك في النهاية أنت أيضًا.',
    '$_wm/8/89/Nero_1.JPG/960px-Nero_1.JPG',
  ),
  Wisdom(
    "You don't have to be great to start, but you have to start to be great",
    'قبل أن تكتفي بالمستوى العادي، تذكّر اسم الإسكندر الأكبر. بحلول عيد ميلاده الثلاثين، لم يكن قد ورث مملكة فحسب، بل كان قد غزا العالم المعروف كله من دون أن يخسر معركة واحدة. لم يُسمَّ «العظيم» لأنه كان محظوظًا، بل لأن طموحه كان قوة لا يمكن إيقافها ترفض الاعتراف بأي حدود. توقّف عن انتظار اللحظة المثالية، واستثمر ذلك الدافع الذي لا يلين، واذهب اليوم لتغزو واقعك أنت.',
    '$_wm/7/7c/Marble_head_of_Alexander_the_Great%2C_tough_type._Roman_copy_%282nd_century_CE%29_of_an_original_%28c._330_BCE%29._Altes_Museum%2C_Berlin.jpg/960px-Marble_head_of_Alexander_the_Great%2C_tough_type._Roman_copy_%282nd_century_CE%29_of_an_original_%28c._330_BCE%29._Altes_Museum%2C_Berlin.jpg',
  ),
  Wisdom(
    "Don't stop now bro, imagine where you'll be next summer",
    'انظر إلى هذا الوجه؛ إنه تجسيدٌ للرواقية، لعقلية الأباطرة الرومان والمحاربين القدماء الذين أتقنوا فن التحلّي بالصلابة الذهنية. لم يكن يكترث بالفوضى من حوله، لأنه كان قد قهر الفوضى في داخله. عندما قذف به العالم إلى خيانةٍ وحربٍ وألم، لم ينكسر، بل صاغ عقله من حديد. إن أردت أن تُخضع أهدافك لإرادتك، فتوقّف عن السماح لمشاعرك بالتحكّم في أفعالك، انهض، واصنع روحًا لا تُقهر.',
    '$_wm/d/d5/Augustus_Prima_Porta_BM_GR1812.6-15.1_%28head%29.jpg/960px-Augustus_Prima_Porta_BM_GR1812.6-15.1_%28head%29.jpg',
  ),
  Wisdom(
    'Nobody is coming to save you, get up and do it yourself',
    'السبارطي ليس مجرد محارب في كتب التاريخ — السبارطي هو عقلية. هو أقصى درجات الرفض للاستسلام حين ينهار كل ما حولك. بينما يبحث الآخرون عن الراحة، يبحث السبارطي عن التحدي، عالمًا أن الألم ليس سوى فرن يصهر منه قوة لا تنكسر. عندما يقول لك العالم أن تتراجع، تنهض أنت. هذا هو معنى أن تكون سبارطيًا.',
    '$_wm/b/b1/Leonidas_Statue.jpg/960px-Leonidas_Statue.jpg',
  ),
  Wisdom(
    'How it felt looking at the mirror and seeing a completely different person for the first time',
    'انظر إلى هذا التمثال. بينما تتجمع خلفه سحب عاصفة هائلة وتنفجر الفوضى من حوله، لا يطرف له جفن، لا يهرب، ولا يفقد رباطة جأشه. القوة الحقيقية لا تكمن في تجنّب العاصفة؛ بل في أن تقف ثابتًا في رسالتك حتى لا تهزّ الفوضى من حولك الأساس الذي في داخلك أبدًا. اثبت على ثباتك، وارفع رأسك، ودَع الضجيج يمرّ.',
    '$_wm/5/52/A_statue_of_Emperor_Septimius_Severus_2.jpg/960px-A_statue_of_Emperor_Septimius_Severus_2.jpg',
  ),
  Wisdom(
    'Real success comes from consistency, not random bursts of motivation',
    'كان ماركوس أوريليوس أقوى إمبراطور على وجه الأرض، يحكم الإمبراطورية الرومانية في زمن الطاعون والحرب والخيانة. ومع ذلك، في كل ليلة كان يكتب لنفسه في صمت: «كيف أستطيع أن أسيطر على عقلي اليوم؟» الرواقية هي إدراك أنك، رغم أنك لا تستطيع التحكّم في الفوضى من حولك، فإن ردّك عليها خاضع لسيطرتك بنسبة 100٪. أتقِن عقلك، وتتقن حياتك.',
    '$_wm/0/0d/Marcus_Aurelius_Glyptothek_M%C3%BCnchen_%283x4_cropped%29.jpg/960px-Marcus_Aurelius_Glyptothek_M%C3%BCnchen_%283x4_cropped%29.jpg',
  ),
  Wisdom(
    'Your true potential is locked behind your fear of failing',
    'تعرّف إلى أجاممنون، ملك الملوك وقائد أعظم جيش في التاريخ اليوناني خلال حصار طروادة. إرثه يثبت أن القوة الحقيقية لا تتعلق بالقوة الفردية الخالصة فحسب، بل بالطموح الذي لا يهدأ للقيادة، والإيمان الراسخ باتخاذ قرارات تبدو مستحيلة، والعقلية الفولاذية التي لا بد منها لغزو الإمبراطوريات. عندما يطالب العالم بقائد، لا تنتظر الإذن — كن أنت العاصفة.',
    '$_wm/2/24/Agamemnon_mask_NAMA_Athens_Greece.jpg/960px-Agamemnon_mask_NAMA_Athens_Greece.jpg',
  ),
  Wisdom(
    'The pain of discipline is nothing compared to the pain of disappointment. Choose wisely',
    'وُلد عبدًا في الإمبراطورية الرومانية، منهكًا جسديًا، ولا يملك أدنى قدر من السيطرة على حريته. لكنه أدرك حقيقة غيّرت مجرى التاريخ البشري: لا يمكنك أن تتحكم فيما يحدث لك، بل في الطريقة التي تستجيب بها له. توقّف عن السماح للأحداث الخارجية أو الظروف القاسية بأن تفرض سيطرتها على سلامك الداخلي. أتقن عقلك، أتقن ردّ فعلك، وستصبح قوة لا يمكن إيقافها.',
    '$_wm/b/ba/Epictetus_portrait_from_Les_Morales_de_Plutarque%2C_S%C3%A9n%C3%A8que%2C_Socrate_et_Epict%C3%A8te%2C_1653%2C_Indian_ink.png/960px-Epictetus_portrait_from_Les_Morales_de_Plutarque%2C_S%C3%A9n%C3%A8que%2C_Socrate_et_Epict%C3%A8te%2C_1653%2C_Indian_ink.png',
  ),
  Wisdom(
    'In order to go beyond you must believe you are capable of anything',
    'هذا هو هيكل ملكٍ لم يطلب التاج؛ ناله بدمه، وبمعاركه، وبصلابةٍ لا تلين. يجلس بصمتٍ في الظلال، فيجسّد القائد الذي واجه كل محنة، وتحمل كل ألم، وأتقن فن القوة الهادئة. لا ينتظر التصفيق ولا يطلب الاحترام؛ إنه القوة الهادئة التي تبقى شامخة بينما ينهار العالم من حوله، ليُثبت أن القوة الحقيقية ليست صاخبة، بل لا تنكسر.',
    '$_wm/7/75/Ares_Ludovisi_Altemps_Inv8602_n2.jpg/960px-Ares_Ludovisi_Altemps_Inv8602_n2.jpg',
  ),
];

/// Grayscale (Rec. 709 luma) with ~1.4x contrast around mid-grey.
const _kMonoContrast = ColorFilter.matrix(<double>[
  0.2977, 1.0013, 0.1011, 0, -51.2, //
  0.2977, 1.0013, 0.1011, 0, -51.2, //
  0.2977, 1.0013, 0.1011, 0, -51.2, //
  0, 0, 0, 1, 0,
]);

/// Breaks a quote into short stacked lines (~11 chars) for the tall column.
List<String> _stackLines(String q) {
  final lines = <String>[];
  var cur = '';
  for (final w in q.toUpperCase().split(' ')) {
    if (cur.isEmpty) {
      cur = w;
    } else if (cur.length + 1 + w.length <= 11) {
      cur = '$cur $w';
    } else {
      lines.add(cur);
      cur = w;
    }
  }
  if (cur.isNotEmpty) lines.add(cur);
  return lines;
}

class WisdomCard extends StatefulWidget {
  final AppState state;
  const WisdomCard({super.key, required this.state});

  @override
  State<WisdomCard> createState() => _WisdomCardState();
}

class _WisdomCardState extends State<WisdomCard> {
  late int _i = DateTime.now().day % kWisdom.length;

  void _go(int d) => setState(() => _i = (_i + d) % kWisdom.length);

  Future<void> _copy() async {
    final w = kWisdom[_i];
    await Clipboard.setData(ClipboardData(text: '"${w.en}"\n\n${w.ar}\n\n— ERT · $kErtUrl'));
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
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 380),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          child: Column(
            key: ValueKey(_i),
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _split(w),
              Directionality(
                textDirection: TextDirection.rtl,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 6),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(children: [
                      Icon(Icons.format_quote_rounded, size: 20, color: inkGold),
                      const SizedBox(width: 6),
                      Text('حكمة اليوم',
                          style: GoogleFonts.tajawal(
                              fontSize: 15, fontWeight: FontWeight.w800, color: inkGold)),
                    ]),
                    const SizedBox(height: 10),
                    Text(w.ar,
                        textAlign: TextAlign.start,
                        style: GoogleFonts.tajawal(
                            fontSize: 14.5, height: 1.75, color: ink)),
                  ]),
                ),
              ),
              _controls(s, muted),
            ],
          ),
        ),
      ),
    );
  }

  Widget _split(Wisdom w) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: AspectRatio(
        aspectRatio: 16 / 11,
        child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Expanded(
            flex: 34,
            child: ColoredBox(
              color: const Color(0xFFF8F7F4),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
                child: Center(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      _stackLines(w.en).join('\n'),
                      textAlign: TextAlign.center,
                      style: GoogleFonts.oswald(
                        fontSize: 26,
                        height: 1.05,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF0D0D0D),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 66,
            child: Stack(fit: StackFit.expand, children: [
              const ColoredBox(color: Color(0xFF111111)),
              ColorFiltered(
                colorFilter: _kMonoContrast,
                child: Image.network(
                  w.image,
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
          ),
        ]),
      ),
    );
  }

  Widget _controls(AppState s, Color muted) {
    final n = kWisdom.length;
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
        child: Row(children: [
          IconButton(
            tooltip: s.t('السابق', 'Previous'),
            onPressed: () => _go(-1 + n),
            icon: Icon(Icons.chevron_right_rounded, color: muted),
          ),
          Text('${_i + 1} / $n',
              textDirection: TextDirection.ltr,
              style: TextStyle(
                  color: muted,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  fontFeatures: const [FontFeature.tabularFigures()])),
          IconButton(
            tooltip: s.t('التالي', 'Next'),
            onPressed: () => _go(1),
            icon: Icon(Icons.chevron_left_rounded, color: muted),
          ),
          const Spacer(),
          TextButton.icon(
            onPressed: _copy,
            icon: Icon(Icons.copy_rounded, size: 16, color: inkGold),
            label: Text('نسخ الحكمة',
                style: GoogleFonts.tajawal(
                    fontSize: 13, fontWeight: FontWeight.w700, color: inkGold)),
          ),
        ]),
      ),
    );
  }
}
