part of 'main.dart';

// ───────────────────────── Narrative storytelling ───────────────────────────
// Every entry is told as a story in five beats:
//   Hook → Story / figure → What you'll see → Surprising fact → Visiting tips.
// Each beat is (Arabic, English). Shown on the site page above the
// encyclopedia sections; entries without a narrative fall back to [story].

class SiteNarrative {
  final (String, String) hook, story, see, fact, tips;
  const SiteNarrative({
    required this.hook,
    required this.story,
    required this.see,
    required this.fact,
    required this.tips,
  });
}

/// Headings for the four beats after the hook.
const kNarrativeHeadings = <(String, String)>[
  ('الحكاية', 'The story'),
  ('ماذا سترى', "What you'll see"),
  ('هل تعلم؟', 'Did you know?'),
  ('نصائح الزيارة', 'Visiting tips'),
];

const kNarratives = <String, SiteNarrative>{
  'leptis_theatre': SiteNarrative(
    hook: (
      'تخيّل أن تجلس حيث جلس أهل لبدة قبل ألفي عام، والبحر خلف المنصة يشاركك العرض.',
      'Imagine sitting where the people of Leptis sat two thousand years ago, with the sea behind the stage joining the show.'
    ),
    story: (
      'نحو عام 1م قرّر أحد أعيان المدينة، أنوبال تابابيوس روفوس، أن يهدي مدينته مسرحًا حجريًا. ولم ينسَ جذوره الفينيقية، فنقش إهداءه باللاتينية والبونية معًا ليقرأه الجميع.',
      'Around 1 AD a local notable, Annobal Tapapius Rufus, gave his city a stone theatre. Proud of his Phoenician roots, he had the dedication carved in both Latin and Punic so that everyone could read it.'
    ),
    see: (
      'مدرجات نصف دائرية محفورة جزئيًا في تلة، وواجهة منصة تعلوها أعمدة رخامية، ومعبدًا صغيرًا في أعلى المدرجات، ونقش الإهداء فوق أحد المداخل.',
      'A semicircle of seats partly cut into a hill, a stage front with marble columns, a small temple at the top of the seating, and the dedication above one of the entrances.'
    ),
    fact: (
      'يُعد من أقدم المسارح الحجرية في العالم الروماني، وهو أقدم من الكولوسيوم في روما بنحو ثمانين عامًا.',
      'It is one of the oldest stone theatres of the Roman world, about eighty years older than the Colosseum in Rome.'
    ),
    tips: (
      'اصعد إلى أعلى المدرجات قبل الغروب لترى البحر بين الأعمدة، واختبر الصوتيات بالحديث بصوت منخفض من المنصة. لا تتسلق الواجهة، واحمل ماءً وقبعة.',
      'Climb to the top rows before sunset to see the sea between the columns, and test the acoustics by speaking softly from the stage. Never climb the stage front; bring water and a hat.'
    ),
  ),
  'severus_arch': SiteNarrative(
    hook: (
      'قوسٌ بُني لرجلٍ واحد عاد إلى بيته… وكان ذلك الرجل إمبراطور روما.',
      'An arch built for one man coming home — and that man was the emperor of Rome.'
    ),
    story: (
      'وُلد سبتيموس سيفيروس في لبدة عام 145م وصار إمبراطورًا عام 193م. وحين زار مدينته نحو عام 203م استقبلته بقوس نصر رباعي الواجهات عند تقاطع شارعيها الرئيسيين، يحتفي بانتصاراته وبأسرته.',
      'Septimius Severus was born in Leptis in 145 AD and became emperor in 193. When he visited around 203, the city greeted him with a four-sided triumphal arch where its two main streets crossed, celebrating his victories and his family.'
    ),
    see: (
      'أربع واجهات متماثلة، ونقوشًا بارزة لموكب النصر والأسرة الإمبراطورية وطقوس القرابين، وأعمدة تكسوها الزخارف النباتية. بعض الألواح الأصلية محفوظة في متحف طرابلس، وعلى القوس نسخٌ منها.',
      'Four matching faces, reliefs of the triumph, the imperial family and sacrifices, and columns covered in plant scrolls. Some original panels are kept in the Tripoli museum, with copies on the arch.'
    ),
    fact: (
      'انهار القوس قديمًا وطمرته الرمال، فأعاد الأثريون في القرن العشرين تجميعه من كتله المتساقطة كأحجيةٍ حجرية عملاقة.',
      'The arch collapsed and was buried long ago; 20th-century archaeologists rebuilt it from its fallen blocks like a giant stone puzzle.'
    ),
    tips: (
      'اجعل القوس أول محطة في جولتك بلبدة، وصوّر النقوش في ضوء الصباح المائل حين تبدو التفاصيل أوضح.',
      'Make the arch your first stop at Leptis, and photograph the reliefs in slanting morning light when the detail stands out.'
    ),
  ),
  'hadrian_baths': SiteNarrative(
    hook: (
      'قبل ألفي عام كان لأهل لبدة «نادٍ صحي» فيه مسبح مكشوف وقاعات ساخنة وباردة… ومراحيض عامة يجلس فيها الناس متجاورين.',
      'Two thousand years ago Leptis had a "health club" with an open-air pool, hot and cold halls — and public latrines where people sat side by side.'
    ),
    story: (
      'شُيّدت الحمامات في عهد الإمبراطور هادريان نحو 126–127م، وصارت قلب الحياة الاجتماعية: يأتيها الناس للاغتسال والرياضة والحديث في التجارة والسياسة، ثم زادها الأباطرة اللاحقون اتساعًا وزخرفة.',
      'Built under Emperor Hadrian around 126–127 AD, the baths became the heart of social life: people came to wash, exercise and talk business and politics. Later emperors enlarged and decorated them.'
    ),
    see: (
      'القاعة الباردة والدافئة والساخنة، وأرضيات مرفوعة على دعامات صغيرة يمر الهواء الساخن تحتها، ومسبحًا مكشوفًا، وساحة رياضية محاطة بالأعمدة، ومراحيض عامة من الرخام.',
      'The cold, warm and hot halls, floors raised on small pillars so hot air could flow beneath, an open-air pool, a colonnaded exercise yard and marble public latrines.'
    ),
    fact: (
      'كانت القاعات الساخنة تُدفأ بنظام «الهيبوكوست»: أفرانٌ جانبية يسري هواؤها الساخن تحت الأرض وداخل الجدران؛ تدفئة مركزية قبل زمانها بقرون.',
      'The hot rooms were heated by a hypocaust: side furnaces sent hot air under the floors and through the walls — central heating centuries ahead of its time.'
    ),
    tips: (
      'ابحث عن الدعامات الصغيرة تحت الأرضيات المكشوفة لترى نظام التدفئة بعينك. التزم بالممرات، فالأرضيات المرفوعة هشّة.',
      'Look for the small pillars under exposed floors to see the heating system for yourself. Stay on the paths: the raised floors are fragile.'
    ),
  ),
  'severan_forum': SiteNarrative(
    hook: (
      'عشرات الوجوه الحجرية تحدّق فيك من أعلى الأقواس… إنها ميدوسا، حارسة الساحة الكبرى.',
      'Dozens of stone faces stare down from the arches — Medusa, guardian of the great square.'
    ),
    story: (
      'في مطلع القرن الثالث الميلادي أمر سبتيموس سيفيروس ببناء منتدى جديد لمدينته: ساحة فسيحة تحيط بها الأروقة، يتصدرها معبد، وتجاورها البازيليكا السيفيرية التي أتمّها ابنه كاراكلا.',
      'In the early 3rd century AD Septimius Severus ordered a new forum for his city: a vast square ringed by porticoes, with a temple at one end and, beside it, the Severan Basilica completed by his son Caracalla.'
    ),
    see: (
      'رؤوس ميدوسا المنحوتة بين الأقواس، وقواعد أعمدة ضخمة، والبازيليكا المجاورة بدعاماتها المنحوتة بالكروم ومشاهد هرقل وديونيسوس، حاميَي المدينة.',
      'Carved Medusa heads between the arches, huge column bases, and the neighbouring basilica with pilasters carved with vines and scenes of Hercules and Dionysus, the city’s patron gods.'
    ),
    fact: (
      'كانت أعمدة الأروقة من الرخام الأخضر المُعرّق (سيبولينو) المجلوب من جزيرة إيبويا اليونانية عبر البحر المتوسط.',
      'The portico columns were of green-veined cipollino marble shipped across the Mediterranean from the Greek island of Euboea.'
    ),
    tips: (
      'قف في وسط الساحة وعُدّ وجوه ميدوسا الباقية. تعال في الصباح الباكر قبل الزحام والحر.',
      'Stand in the middle of the square and count the surviving Medusa heads. Come early in the morning, before the crowds and the heat.'
    ),
  ),
  'sabratha_theatre': SiteNarrative(
    hook: (
      'ثلاثة طوابق من الأعمدة تقف أمام البحر كأنها ستارة مسرح لم تُسدل منذ ألفي عام.',
      'Three storeys of columns stand before the sea like a stage curtain that has not fallen in two thousand years.'
    ),
    story: (
      'بُني المسرح في أواخر القرن الثاني الميلادي حين كانت صبراتة مدينة تجارية مزدهرة، واتسع لنحو خمسة آلاف متفرج. وفي ثلاثينيات القرن العشرين أعاد الأثريون الإيطاليون رفع واجهته من كتلها المتساقطة.',
      'Built in the late 2nd century AD when Sabratha was a thriving trading city, it seated about 5,000 people. In the 1930s Italian archaeologists re-erected its stage front from the fallen blocks.'
    ),
    see: (
      'واجهة المنصة بأعمدتها الكورنثية على ثلاثة طوابق، ومقدمة منصة منحوتة بنقوش لآلهة ومشاهد مسرحية وراقصين، ومدرجات تطل على البحر.',
      'The three-storey Corinthian stage front, a stage podium carved with gods, theatre scenes and dancers, and seating that looks out to sea.'
    ),
    fact: (
      'تُعد واجهته من أكمل واجهات المسارح الرومانية الباقية في العالم، ويزيد ارتفاعها على عشرين مترًا.',
      'Its stage front is among the most complete surviving Roman theatre facades in the world, rising more than twenty metres.'
    ),
    tips: (
      'انزل إلى مستوى المنصة لتتأمل النقوش على مقدمتها، ثم اصعد المدرجات لترى البحر بين الأعمدة. يضم موقع صبراتة المسرح والمعابد والمتحف، فخصّص له نصف يوم.',
      'Go down to stage level to study the carved podium, then climb the seats to see the sea through the columns. Sabratha combines the theatre, temples and a museum, so allow half a day.'
    ),
  ),
  'tripoli_medina': SiteNarrative(
    hook: (
      'خلف أسوار طرابلس القديمة، يقودك كل زقاق إلى قرنٍ مختلف.',
      'Behind the old walls of Tripoli, every lane leads you to a different century.'
    ),
    story: (
      'قامت طرابلس القديمة على موقع مدينة «أويا» الفينيقية الرومانية، ثم نمت في العصرين الإسلامي والعثماني مدينةً تجارية مسوّرة يلتقي فيها تجار البحر بأصحاب القوافل، وتستقبل أسواقها وفنادقها بضائع أوروبا وعمق الصحراء.',
      'Old Tripoli stands on the site of Phoenician-Roman Oea and grew under Islamic and Ottoman rule into a walled trading city where sea merchants met caravan traders, its souqs and inns receiving goods from Europe and the deep Sahara.'
    ),
    see: (
      'أزقة تعلوها الأقواس، وسوق المشير وسوق الترك، وبيوتًا ذات أفنية، وفنادق القوافل القديمة، وبرج الساعة العثماني، وقوس ماركوس أوريليوس الروماني.',
      'Arched lanes, Souq al-Mushir and Souq al-Turk, courtyard houses, old caravan inns, the Ottoman clock tower and the Roman Arch of Marcus Aurelius.'
    ),
    fact: (
      'قوس ماركوس أوريليوس، المبني نحو عام 163م، هو أقدم معلم قائم في المدينة، وظل مطمورًا جزئيًا حتى كُشف عنه في القرن العشرين.',
      'The Arch of Marcus Aurelius, built around 163 AD, is the oldest standing monument in the city; it stayed partly buried until it was cleared in the 20th century.'
    ),
    tips: (
      'ابدأ من جهة السرايا الحمراء، وامشِ نحو برج الساعة ثم سوق المشير. استأذن قبل تصوير الناس والمحلات، واحترم أوقات الصلاة عند المساجد.',
      'Start near the Red Castle and walk to the clock tower, then Souq al-Mushir. Ask before photographing people or shops, and respect prayer times at the mosques.'
    ),
  ),
  'national_museum': SiteNarrative(
    hook: (
      'في قلعةٍ واحدة على البحر، تعبر آلاف السنين من تاريخ ليبيا في ساعتين.',
      'Inside one castle by the sea, you can walk through thousands of years of Libyan history in two hours.'
    ),
    story: (
      'يقع المتحف في مجمع السرايا الحمراء، القلعة التي حكم منها ولاة طرابلس قرونًا. وتجتمع فيه كنوز من كل أنحاء البلاد: من فن فزان الصخري إلى تماثيل لبدة وصبراتة وقورينا، وصولًا إلى العصرين الإسلامي والعثماني.',
      'The museum sits in the Red Castle complex, seat of Tripoli’s rulers for centuries. It brings together treasures from across the country: Fezzan rock art, statues from Leptis, Sabratha and Cyrene, and the Islamic and Ottoman eras.'
    ),
    see: (
      'فسيفساء رومانية ضخمة، وتماثيل أباطرة وآلهة، ونسخًا من الفن الصخري، ومكتشفات من الحضارة الجرمنتية، ومقتنيات إسلامية وعثمانية.',
      'Huge Roman mosaics, statues of emperors and gods, copies of rock art, Garamantian finds, and Islamic and Ottoman collections.'
    ),
    fact: (
      'بعض الألواح المنحوتة الأصلية لقوس سبتيموس سيفيروس في لبدة محفوظة هنا، بينما يحمل القوس نفسه نسخًا منها.',
      'Some of the original carved panels of the Arch of Septimius Severus at Leptis are kept here, while the arch itself carries copies.'
    ),
    tips: (
      'تحقّق من مواعيد الفتح قبل زيارتك، فقد يُغلق المتحف لأعمال الصيانة. خصّص ساعتين على الأقل، ولا تستخدم الفلاش.',
      'Check opening hours before you go, as the museum sometimes closes for maintenance. Allow at least two hours and don’t use flash.'
    ),
  ),
  'dragut_mosque': SiteNarrative(
    hook: (
      'قائدٌ بحري ذاع صيته في المتوسط، ثم صار واليًا على طرابلس… وما زال يرقد في جامعه حتى اليوم.',
      'A naval commander famed across the Mediterranean who became governor of Tripoli — and still rests in his mosque today.'
    ),
    story: (
      'كان درغوت (طرغود) باشا من أشهر قادة البحرية العثمانية في القرن السادس عشر. وحين صار واليًا على طرابلس شيّد هذا الجامع قرب الميناء، ودُفن فيه بعد مقتله في حصار مالطا عام 1565م.',
      'Dragut (Turgut) Pasha was one of the most famous Ottoman naval commanders of the 16th century. As governor of Tripoli he built this mosque near the harbour, and he was buried here after he was killed at the siege of Malta in 1565.'
    ),
    see: (
      'قاعة صلاة تعلوها قباب كثيرة تستند إلى أعمدة رخامية، وجدرانًا مكسوّة بالبلاط الملوّن، ومحرابًا مزخرفًا، وضريح درغوت باشا.',
      'A prayer hall roofed with many domes on marble columns, walls clad in coloured tiles, a decorated mihrab and Dragut Pasha’s tomb.'
    ),
    fact: (
      'تضرر الجامع في الحرب العالمية الثانية ثم رُمّم، فما تراه اليوم مزيجٌ من البناء العثماني الأصلي وأعمال الترميم اللاحقة.',
      'The mosque was damaged in the Second World War and later restored, so today you see original Ottoman fabric alongside later repairs.'
    ),
    tips: (
      'ارتدِ لباسًا محتشمًا، واخلع حذاءك قبل الدخول، وتجنّب أوقات الصلاة. الجامع قريب من السرايا الحمراء، فاجمعهما في جولة واحدة.',
      'Dress modestly, take off your shoes before entering and avoid prayer times. It is close to the Red Castle, so combine them in one walk.'
    ),
  ),
  'gurgi_mosque': SiteNarrative(
    hook: (
      'آخر جامع كبير في العهد القرمانلي، بناه قائد بحري ثري ليخلّد اسمه بين القباب.',
      'The last great mosque of the Karamanli era, built by a wealthy sea captain to leave his name among the domes.'
    ),
    story: (
      'شيّد مصطفى قرجي، أحد قادة البحرية في العهد القرمانلي، هذا الجامع بين عامي 1833 و1834م بجوار قوس ماركوس أوريليوس، وجلب لزخرفته بلاطًا من تونس وإيطاليا.',
      'Mustafa Gurgi, a naval captain of the Karamanli era, built this mosque in 1833–1834 beside the Arch of Marcus Aurelius, bringing tiles from Tunisia and Italy to decorate it.'
    ),
    see: (
      'ست عشرة قبة صغيرة، وجدرانًا مكسوّة بالبلاط الخزفي الملوّن، وزخارف جصية منحوتة، ومئذنة مثمّنة الأضلاع.',
      'Sixteen small domes, walls clad in coloured ceramic tiles, carved stucco and an octagonal minaret.'
    ),
    fact: (
      'يقف الجامع ملاصقًا لقوس ماركوس أوريليوس، فتجمع لقطة واحدة أثرًا رومانيًا عمره نحو ألف وثمانمئة عام وجامعًا عمره أقل من مئتي عام.',
      'The mosque stands right beside the Arch of Marcus Aurelius, so a single photo holds a Roman monument about 1,800 years old next to a mosque less than 200 years old.'
    ),
    tips: (
      'صوّر الجامع من جهة القوس الروماني. في الداخل تأمّل تفاصيل البلاط عن قرب دون لمسه، والتزم باللباس المحتشم.',
      'Photograph the mosque from the Roman arch. Inside, admire the tiles closely without touching them, and dress modestly.'
    ),
  ),
  'karamanli_mosque': SiteNarrative(
    hook: (
      'حين أسس أحمد باشا القرمانلي أسرةً حكمت طرابلس أكثر من قرن، أراد جامعًا يليق بها.',
      'When Ahmed Pasha Karamanli founded a dynasty that ruled Tripoli for over a century, he wanted a mosque to match.'
    ),
    story: (
      'شُيّد الجامع بين عامي 1736 و1738م عند مدخل سوق المشير، وضمّ مدرسة لتعليم العلوم الدينية وأضرحةً لأفراد الأسرة الحاكمة، وهو أكبر جوامع المدينة القديمة.',
      'Built in 1736–1738 at the entrance to Souq al-Mushir, it included a madrasa and tombs of the ruling family, and it is the largest mosque in the old city.'
    ),
    see: (
      'قاعة صلاة ذات قباب، وجدرانًا مكسوّة بالبلاط، وزخارف جصية دقيقة، ومئذنة مثمّنة، وفناءً يؤدي إلى أضرحة القرمانليين.',
      'A domed prayer hall, tiled walls, fine stucco, an octagonal minaret and a courtyard leading to the Karamanli tombs.'
    ),
    fact: (
      'حكم القرمانليون طرابلس شبه مستقلين عن إسطنبول من 1711 حتى 1835م، وتفاوضوا مع القوى الأوروبية والولايات المتحدة على الملاحة في المتوسط.',
      'The Karamanlis ruled Tripoli largely independently of Istanbul from 1711 to 1835, negotiating with European powers and the United States over Mediterranean shipping.'
    ),
    tips: (
      'زُر الجامع ضمن جولة في سوق المشير، ويُفضّل في الصباح. التزم باللباس المحتشم وتجنّب أوقات الصلاة.',
      'Visit as part of a walk through Souq al-Mushir, ideally in the morning. Dress modestly and avoid prayer times.'
    ),
  ),
  'ghirza': SiteNarrative(
    hook: (
      'في قلب شبه الصحراء نحت مزارعون ليبيون حياتهم على جدران قبورهم: حراثة وحصاد وصيد.',
      'Deep in the pre-desert, Libyan farmers carved their lives onto their tombs: ploughing, harvest and hunting.'
    ),
    story: (
      'بين القرنين الثالث والخامس الميلاديين ازدهرت في وادي غيرزة جماعة زراعية يقودها زعماء محليون، تزرع على مياه السيول وتتاجر مع مدن الساحل الرومانية. وبنى زعماؤها أضرحةً فخمة جمعت بين الطراز الروماني والتقاليد الليبية.',
      'Between the 3rd and 5th centuries AD a farming community led by local chiefs flourished in Wadi Ghirza, growing crops on floodwater and trading with the Roman coastal cities. Its chiefs built grand mausolea blending Roman style with Libyan tradition.'
    ),
    see: (
      'أضرحةً على هيئة معابد صغيرة وأخرى على هيئة مسلّات، ونقوشًا بارزة للحرث بالثيران والحصاد والصيد والولائم، وبقايا المستوطنة الحجرية.',
      'Temple-shaped and obelisk-shaped mausolea, reliefs of ox ploughing, harvest, hunting and feasts, and the remains of the stone settlement.'
    ),
    fact: (
      'تحمل بعض الأضرحة نقوشًا لاتينية بأسماء ليبية، فتكشف عن عائلات محلية تبنّت الكتابة الرومانية مع احتفاظها بهويتها.',
      'Some tombs carry Latin inscriptions with Libyan names, revealing local families who adopted Roman writing while keeping their own identity.'
    ),
    tips: (
      'الموقع بعيد ومعزول، فلا تذهب إلا مع مرشد محلي وسيارة دفع رباعي ومؤن كافية. لا تلمس النقوش ولا تتسلق الأضرحة.',
      'The site is remote: go only with a local guide, a four-wheel drive and enough supplies. Don’t touch the reliefs or climb the tombs.'
    ),
  ),
  'nalut': SiteNarrative(
    hook: (
      'مئات الغرف الحجرية المتراصّة على حافة الجبل… لم تكن بيوتًا، بل خزائن للحبوب والزيت.',
      'Hundreds of stone chambers stacked on a cliff edge — not homes, but vaults for grain and oil.'
    ),
    story: (
      'على حافة جبل نفوسة بنى أهل نالوت الأمازيغ قصرهم الجماعي، وأُعيد بناؤه نحو عام 1240م. لكل أسرة غرفتها لخزن محاصيلها، ويحرس القصر أمينٌ يثق به الجميع؛ نظامٌ يقوم على التضامن والثقة.',
      'On the edge of the Nafusa Mountains the Amazigh people of Nalut built a communal granary, rebuilt around 1240 AD. Each family had its own chamber for its harvest, watched over by a trusted keeper — a system built on solidarity and trust.'
    ),
    see: (
      'طبقات من الغرف تصل إليها درجات حجرية وجذوع نخيل بارزة من الجدران، وأزقة ضيقة، ومسجدًا قديمًا، وإطلالة واسعة على السهل.',
      'Tiers of chambers reached by stone steps and palm trunks jutting from the walls, narrow lanes, an old mosque and a sweeping view of the plain.'
    ),
    fact: (
      'كانت جذوع النخيل البارزة من الجدران تُستخدم موطئًا للقدم ومقابض لرفع الأحمال إلى الطبقات العليا.',
      'The palm trunks sticking out of the walls served as footholds and hoisting points for lifting loads to the upper tiers.'
    ),
    tips: (
      'زُر القصر صباحًا ثم انزل إلى البلدة القديمة. الدرجات ضيقة وغير مستوية، فارتدِ حذاءً مناسبًا ولا تدخل الغرف المتصدعة.',
      'Visit the ksar in the morning, then walk down to the old town. The steps are narrow and uneven: wear good shoes and stay out of cracked chambers.'
    ),
  ),
  'jadu': SiteNarrative(
    hook: (
      'في جادو، ما زالت الأمازيغية تُحكى في البيوت كما حُكيت فوق هذا الجبل قبل قرون.',
      'In Jadu, Amazigh is still spoken at home as it was on this mountain centuries ago.'
    ),
    story: (
      'جادو من أقدم البلدات الأمازيغية في جبل نفوسة، وكانت مركزًا للعلم الإباضي يتخرّج فيه العلماء وتُنسخ فيه الكتب، وقد صمدت لغتها وثقافتها عبر القرون.',
      'Jadu is one of the oldest Amazigh towns of the Nafusa Mountains and was a centre of Ibadi learning where scholars trained and books were copied. Its language and culture have endured for centuries.'
    ),
    see: (
      'مخازن حبوب قديمة، ومساجد حجرية بسيطة، وبيوتًا محفورة في الصخر، وإطلالات على السهول الجنوبية.',
      'Old granaries, simple stone mosques, houses cut into the rock and views over the southern plains.'
    ),
    fact: (
      'تحافظ البيوت المحفورة في صخر جبل نفوسة على حرارة معتدلة صيفًا وشتاءً؛ تكييفٌ طبيعي ابتكره السكان قبل قرون.',
      'The rock-cut houses of the Nafusa Mountains stay mild in summer and winter — natural air-conditioning invented centuries ago.'
    ),
    tips: (
      'تواصل مع أهل المنطقة أو مرشد محلي لزيارة البيوت القديمة، فبعضها ملكية خاصة. احترم خصوصية السكان واستأذن قبل التصوير.',
      'Contact locals or a guide to visit the old houses, as some are private property. Respect residents’ privacy and ask before taking photos.'
    ),
  ),
  'matkhandouch': SiteNarrative(
    hook: (
      'قطّان عملاقان يقفان على قوائمهما الخلفية ويتشابكان… نُحتا في الصخر قبل آلاف السنين، ولا يعرف أحدٌ معناهما يقينًا.',
      'Two giant cats rearing up and locked together — carved in stone thousands of years ago, and no one knows for sure what they mean.'
    ),
    story: (
      'على هضبة مساك سطافت في فزان، نحت صيادون ورعاة قدماء آلاف الأشكال على صخور وادي متخندوش، حين كانت الصحراء سافانا خضراء تعجّ بالحيوانات.',
      'On the Messak plateau in Fezzan, ancient hunters and herders carved thousands of figures into the rocks of Wadi Mathendous, when the Sahara was a green savanna full of animals.'
    ),
    see: (
      'نقوشًا بالحجم الطبيعي لزرافات وفيلة ووحيد قرن وتماسيح وأبقار، ونقش «القطط المتقاتلة» الشهير، وأشكالًا بشرية برؤوس حيوانات.',
      'Life-size engravings of giraffes, elephants, rhinos, crocodiles and cattle, the famous "fighting cats", and human figures with animal heads.'
    ),
    fact: (
      'وجود التماسيح بين النقوش يعني أن المنطقة عرفت أنهارًا وبحيرات دائمة في قلب ما صار اليوم من أشد بقاع الأرض جفافًا.',
      'Crocodiles among the engravings mean the area once had permanent rivers and lakes, in what is now one of the driest places on Earth.'
    ),
    tips: (
      'الوادي في عمق الصحراء؛ لا تذهب إلا مع وكالة مرخّصة ومرشد محلي. لا تلمس النقوش ولا تبللها لتصويرها، وأفضل ضوء لرؤيتها قرب الغروب حين تُبرز الظلال خطوطها.',
      'The wadi is deep in the desert: go only with a licensed agency and a local guide. Never touch or wet the engravings for photos; the best light is near sunset, when shadows bring out the lines.'
    ),
  ),
  'teshuinat': SiteNarrative(
    hook: (
      'في ملاجئ وادي تشوينات رسم الرعاة أبقارهم وأطفالهم ورقصاتهم… ثم رحلوا وتركوا الألوان وحدها.',
      'In the shelters of Wadi Teshuinat, herders painted their cattle, their children and their dances — then moved on, leaving only the colours.'
    ),
    story: (
      'يقع وادي تشوينات في قلب منطقة تادرارت أكاكوس المدرجة في قائمة اليونسكو، وكشفت الحفريات في ملاجئه عن آلاف السنين من سكنى الإنسان، من الصيادين إلى الرعاة.',
      'Wadi Teshuinat lies at the heart of the UNESCO-listed Tadrart Acacus, and excavations in its shelters revealed thousands of years of human occupation, from hunters to herders.'
    ),
    see: (
      'لوحات بالمغرة الحمراء والبيضاء لقطعان الأبقار والرعاة ومشاهد الحياة اليومية، وملاجئ صخرية عميقة، وتكوينات صخرية نحتتها الرياح.',
      'Red and white ochre paintings of cattle herds, herders and daily life, deep rock shelters and wind-carved rock formations.'
    ),
    fact: (
      'تحفظ طبقات الرماد والعظام في أرضيات الملاجئ سجلًا لما أكله السكان ومتى، فهي أرشيفٌ يكمّل ما ترويه الرسوم على الجدران.',
      'Layers of ash and bone in the shelter floors record what people ate and when — an archive that complements the paintings on the walls.'
    ),
    tips: (
      'أفضل موسم للزيارة من أكتوبر إلى مارس. لا تلمس الرسوم ولا ترشّها بالماء، ولا تستخدم الفلاش، واحمل نفاياتك معك.',
      'The best season is October to March. Don’t touch or wet the paintings, skip the flash, and carry out all your rubbish.'
    ),
  ),
  'ubari_sand_sea': SiteNarrative(
    hook: ('بحرٌ بلا ماء، أمواجه كثبان يزيد ارتفاع بعضها على مئة متر… وبين أمواجه تختبئ بحيرات.',
        'A sea without water, its waves dunes over a hundred metres high — with lakes hidden between them.'),
    story: ('تمتد رملة أوباري (إيدهان أوباري) في فزان على آلاف الكيلومترات المربعة. وعلى أطرافها مرّت قوافل الجرمنت قديمًا، وما زال المرشدون الطوارق يعرفون دروبها ومواردها.',
        'The Ubari Sand Sea (Idehan Ubari) in Fezzan covers thousands of square kilometres. Garamantian caravans once skirted its edges, and Tuareg guides still know its routes and water sources.'),
    see: ('كثبانًا ذهبية متموجة، وبحيرات مالحة يحيط بها النخيل، وسماءً ليلية صافية مليئة بالنجوم.',
        'Rippling golden dunes, salt lakes ringed by palms, and clear night skies full of stars.'),
    fact: ('تتغذى بحيرات أوباري بمياه جوفية قديمة تجمّعت حين كانت الصحراء أكثر رطوبة؛ إنها «ماء أحفوري» لا يتجدد بسهولة.',
        'The Ubari lakes are fed by ancient groundwater stored when the Sahara was wetter — "fossil water" that is not easily renewed.'),
    tips: ('لا تدخل الرملة إلا مع مرشد ووكالة مرخّصة وسيارات دفع رباعي. أفضل الأشهر من نوفمبر إلى فبراير، واحمل ماءً كافيًا وملابس دافئة لليل.',
        'Enter only with a guide, a licensed agency and four-wheel drives. The best months are November to February; carry plenty of water and warm clothes for the night.'),
  ),
  'umm_alma': SiteNarrative(
    hook: ('بحيرة زرقاء طويلة وسط الرمال، يحرسها النخيل والقصب… كأن الصحراء تخبئ مرآة.',
        'A long blue lake in the sand, guarded by palms and reeds — as if the desert were hiding a mirror.'),
    story: ('أم الماء واحدة من بحيرات أوباري المالحة، تقع في منخفض بين الكثبان حيث تقترب المياه الجوفية من السطح، وكانت هذه البحيرات مأوى لواحات صغيرة ومحطة للمسافرين عبر الرمال.',
        'Umm al-Maa is one of the salt lakes of Ubari, lying in a hollow between dunes where groundwater rises close to the surface. These lakes sheltered small oases and served as stops for travellers crossing the sand.'),
    see: ('مياهًا مالحة، وحوافّ من القصب والنخيل، وكثبانًا تنعكس على سطح البحيرة.',
        'Salty water, banks of reeds and palms, and dunes reflected on the lake.'),
    fact: ('تتقلص البحيرة مع انخفاض منسوب المياه الجوفية بسبب الضخ الزراعي في فزان، وقد تختفي إن استمر ذلك.',
        'The lake is shrinking as groundwater falls with agricultural pumping in Fezzan, and it could vanish if that continues.'),
    tips: ('اجمعها في رحلة واحدة مع قبرعون ومندرة. لا تترك نفايات، ولا تقطع القصب، ولا تسبح دون مرشد.',
        'Combine it with Gaberoun and Mandara in one trip. Leave no rubbish, don’t cut the reeds, and don’t swim without a guide.'),
  ),
  'mandara': SiteNarrative(
    hook: ('قريةٌ مهجورة وبحيرةٌ جفّت… مندرة تحكي كيف يمكن لواحة أن تختفي في جيل واحد.',
        'An abandoned village and a dried-up lake — Mandara shows how an oasis can vanish in a single generation.'),
    story: ('كانت بحيرة مندرة من أشهر بحيرات أوباري، وبجوارها قرية سكنها أهلها حتى انتقلوا إلى بلدات حديثة. ومع انخفاض المياه الجوفية في العقود الأخيرة جفّت البحيرة إلى حد كبير.',
        'Mandara was one of the best-known Ubari lakes, beside a village whose people later moved to modern towns. As groundwater fell in recent decades, the lake largely dried out.'),
    see: ('قاع البحيرة وقشرة الملح، وأطلال بيوت القرية الطينية، وبقايا النخيل، وكثبانًا تحيط بالمكان.',
        'The lake bed and its salt crust, the ruins of mud-brick houses, the remains of palm groves and the dunes all around.'),
    fact: ('صارت مندرة مثالًا يستشهد به الباحثون على هشاشة الواحات الصحراوية أمام استنزاف المياه الجوفية.',
        'Mandara has become an example researchers cite of how fragile desert oases are when groundwater is over-used.'),
    tips: ('زُرها مع أم الماء وقبرعون لترى الفرق بين بحيرة حية وأخرى جافة. لا تمشِ على قشرة الملح الرقيقة، فقد تخفي طينًا رخوًا.',
        'Visit with Umm al-Maa and Gaberoun to compare a living lake with a dry one. Don’t walk on thin salt crust: it can hide soft mud.'),
  ),
  'ghat_old': SiteNarrative(
    hook: ('عند أقدام جبال أكاكوس، مدينة طينية كانت محطة القوافل الأخيرة قبل عمق الصحراء.',
        'At the foot of the Acacus, a mud-brick town that was the caravans’ last stop before the deep desert.'),
    story: ('غات بلدة طوارقية قديمة على طرق القوافل بين الساحل وبلاد ما وراء الصحراء، تمر بها تجارة الملح والتمور والجلود. تعلوها قلعة، وتلتف أزقتها المسقوفة حول المسجد العتيق.',
        'Ghat is an old Tuareg town on the caravan routes between the coast and the lands beyond the Sahara, trading salt, dates and hides. A fort crowns it, and its covered lanes wind around the old mosque.'),
    see: ('بيوتًا من الطوب الطيني، وأزقة مسقوفة تقي من الشمس، والمسجد العتيق، وقلعة كوكمن التي بناها الإيطاليون على التلة أوائل القرن العشرين.',
        'Mud-brick houses, covered lanes that keep out the sun, the old mosque, and the Koukemen fort built on the hill by the Italians in the early 20th century.'),
    fact: ('يُقام في غات عادةً مهرجان سنوي للثقافة الطوارقية في أواخر ديسمبر، فيه سباقات الجمال والموسيقى والحرف التقليدية.',
        'Ghat usually hosts an annual Tuareg culture festival in late December, with camel races, music and traditional crafts.'),
    tips: ('اجعل غات قاعدة لرحلتك إلى أكاكوس. ادخل البلدة القديمة مع مرشد من أهلها، واستأذن قبل تصوير السكان.',
        'Use Ghat as your base for the Acacus. Explore the old town with a local guide, and ask before photographing people.'),
  ),
  'murzuq_old': SiteNarrative(
    hook: ('هنا كانت عاصمة فزان، حيث تُوزن بضائع القوافل قبل أن تعبر الصحراء.',
        'This was the capital of Fezzan, where caravan goods were weighed before crossing the desert.'),
    story: ('صارت مرزق عاصمة فزان في عهد أسرة أولاد محمد منذ القرن السادس عشر ثم تحت الحكم العثماني، وكانت سوقًا كبيرة لتجارة القوافل العابرة للصحراء.',
        'Murzuq became the capital of Fezzan under the Awlad Muhammad dynasty from the 16th century and then under the Ottomans, and was a great market for trans-Saharan caravans.'),
    see: ('القلعة التركية الطينية بأسوارها وبوابتها، والمسجد العتيق، وبقايا السوق القديم.',
        'The mud-brick Turkish fort with its walls and gate, the old mosque and the remains of the old market.'),
    fact: ('مرّ بمرزق رحالة أوروبيون مثل فريدريك هورنمان وهاينريش بارت في طريقهم إلى قلب أفريقيا، فكانت بوابةً لمعرفة أوروبا بالصحراء.',
        'European travellers such as Friedrich Hornemann and Heinrich Barth passed through Murzuq on their way into Africa, making it a gateway for Europe’s knowledge of the Sahara.'),
    tips: ('زُر القلعة صباحًا أو قبيل الغروب لتجنب الحر. الجدران الطينية هشّة، فلا تتسلقها ولا تلمس أطرافها المتآكلة.',
        'Visit the fort in the morning or before sunset to avoid the heat. The mud walls are fragile: don’t climb them or touch crumbling edges.'),
  ),
  'zeus_temple': SiteNarrative(
    hook: ('معبدٌ أكبر من البارثينون… في قورينا، لا في أثينا.',
        'A temple bigger than the Parthenon — in Cyrene, not Athens.'),
    story: ('شُيّد معبد زيوس في القرن الخامس قبل الميلاد وضمّ تمثالًا ضخمًا لكبير الآلهة. دُمّر في الثورة اليهودية عام 115م فأعاد الرومان بناءه، ثم أصابه زلزال عام 365م، وأعاد الأثريون رفع أعمدته في القرن العشرين.',
        'The Temple of Zeus was built in the 5th century BC and housed a colossal statue of the king of the gods. Wrecked in the Jewish revolt of 115 AD, it was rebuilt by the Romans, struck by the earthquake of 365, and its columns re-erected in the 20th century.'),
    see: ('أعمدة دورية ضخمة، وقاعدة المعبد الحجرية الواسعة، وكتلًا منحوتة متناثرة كانت جزءًا من السقف.',
        'Massive Doric columns, the broad stone platform and scattered carved blocks that once formed the roof.'),
    fact: ('يُعد من أكبر المعابد الدورية في العالم الإغريقي، ويفوق البارثينون في أثينا حجمًا.',
        'It is one of the largest Doric temples in the Greek world, larger than the Parthenon in Athens.'),
    tips: ('المعبد في الجزء الشرقي من قورينا بعيدًا عن حرم أبولو، فخصّص له وقتًا مستقلًا. أجمل ضوء للتصوير قرب الغروب.',
        'The temple lies in the eastern part of Cyrene, away from the sanctuary of Apollo, so allow separate time. The best light for photos is near sunset.'),
  ),
  'apollo_temple': SiteNarrative(
    hook: ('عند هذا النبع، يقول الإغريق، وجد المستوطنون الأوائل المكان الذي ستقوم فيه قورينا.',
        'At this spring, the Greeks said, the first settlers found the place where Cyrene would rise.'),
    story: ('كان أبولو الإله الحامي لقورينا. ويروي هيرودوت أن مستوطنين من ثيرا أسسوا المدينة نحو 631 ق.م قرب نبع نُسب إلى أبولو، فقام حوله حرم امتلأ بالمعابد والمذابح على مدى قرون.',
        'Apollo was Cyrene’s patron god. Herodotus tells how settlers from Thera founded the city around 631 BC near a spring linked to Apollo, and a sanctuary filled with temples and altars grew around it over the centuries.'),
    see: ('معبد أبولو وأعمدته، والمذبح الكبير، ونبع أبولو المنحوت في الصخر، وحمامات تراجان المجاورة.',
        'The Temple of Apollo and its columns, the great altar, the rock-cut Fountain of Apollo and the nearby Baths of Trajan.'),
    fact: ('ما زالت آثار نبع أبولو، المرتبط بقصة تأسيس المدينة، ظاهرة في أعلى الحرم.',
        'The Fountain of Apollo, tied to the city’s founding story, can still be seen at the top of the sanctuary.'),
    tips: ('ابدأ من أعلى الحرم عند النبع وانزل نحو المعابد. الأرض غير مستوية، فارتدِ حذاءً مريحًا واحمل ماءً.',
        'Start at the top of the sanctuary by the fountain and walk down to the temples. The ground is uneven: wear comfortable shoes and bring water.'),
  ),
  'aphrodite_temple': SiteNarrative(
    hook: ('في حرمٍ مخصص لأبولو، كان لإلهة الجمال ركنها الصغير… ومن هنا خرج أشهر تمثال في قورينا.',
        'In a sanctuary devoted to Apollo, the goddess of beauty had her own small corner — and Cyrene’s most famous statue came from here.'),
    story: ('قام معبد أفروديت الصغير داخل حرم أبولو قرب النبع المقدس. وفي هذه المنطقة عُثر عام 1913 على «فينوس قورينا»، التمثال الذي نُقل إلى روما ثم عاد إلى ليبيا عام 2008.',
        'The small Temple of Aphrodite stood inside the sanctuary of Apollo near the sacred spring. In this area the "Venus of Cyrene" was found in 1913; taken to Rome, it returned to Libya in 2008.'),
    see: ('أساسات المعبد الصغير بين معابد الحرم ومذابحه، والنبع المقدس، وإطلالة على الوادي.',
        'The foundations of the small temple among the sanctuary’s temples and altars, the sacred spring and a view over the valley.'),
    fact: ('تُعد عودة فينوس قورينا من إيطاليا عام 2008 من أبرز حالات إعادة الآثار إلى بلدانها الأصلية.',
        'The return of the Venus of Cyrene from Italy in 2008 is one of the best-known cases of antiquities being returned to their country of origin.'),
    tips: ('المعبد صغير وقد يفوتك؛ اطلب من المرشد أن يدلّك عليه قرب النبع. لا تجلس على الأحجار الأثرية.',
        'The temple is small and easy to miss, so ask your guide to point it out near the spring. Don’t sit on the ancient stones.'),
  ),
  'cyrene_theatre': SiteNarrative(
    hook: ('مسرحٌ منحوت في التلة يطل على سهلٍ ينحدر حتى البحر… ثم صار حلبةً للوحوش.',
        'A theatre cut into the hill above a plain that runs down to the sea — which later became an arena for wild beasts.'),
    story: ('بدأ المسرح الإغريقي في القرن السادس قبل الميلاد غرب حرم أبولو، وشهد العروض والاحتفالات الدينية قرونًا، ثم حوّله الرومان إلى حلبة لعروض الحيوانات والمصارعة.',
        'The Greek theatre began in the 6th century BC west of the sanctuary of Apollo and hosted plays and festivals for centuries, until the Romans turned it into an arena for animal shows and combat.'),
    see: ('مدرجات منحوتة في سفح التل، وجدارًا رومانيًا يحيط بالحلبة، وإطلالة واسعة على السهل الساحلي.',
        'Seats carved into the hillside, a Roman wall enclosing the arena, and a sweeping view of the coastal plain.'),
    fact: ('كان تحويل المسارح الإغريقية إلى حلبات شائعًا في العصر الروماني، حين صارت عروض الحيوانات أحب إلى الجمهور من المسرحيات.',
        'Turning Greek theatres into arenas was common in Roman times, when animal shows drew bigger crowds than plays.'),
    tips: ('اصعد إلى أعلى المدرجات قبل الغروب لترى السهل والبحر، وانتبه لحافة المدرجات فلا حواجز عليها.',
        'Climb to the top rows before sunset to see the plain and the sea, and mind the edges: there are no railings.'),
  ),
  'cyrene_agora': SiteNarrative(
    hook: ('هنا دُفن مؤسس المدينة، وهنا كانت تُعلن القوانين… قلبُ قورينا السياسي.',
        'Here the city’s founder was buried and its laws proclaimed — the political heart of Cyrene.'),
    story: ('كانت الأغورا مركز الحياة المدنية والتجارية في قورينا منذ القرن السادس قبل الميلاد. يُنسب أحد مبانيها إلى قبر باتوس الأول مؤسس المدينة، وتوالت حوله المعابد والمباني الحكومية من العصر الإغريقي حتى البيزنطي.',
        'The Agora was the civic and commercial centre of Cyrene from the 6th century BC. One of its buildings is identified as the tomb of Battus I, the founder, surrounded by temples and government buildings from Greek to Byzantine times.'),
    see: ('نصب النصر البحري المزين بمقدمة سفينة ودلافين، والمذابح، وقبر باتوس، وقواعد التماثيل المنقوشة، وأطلال المباني العامة.',
        'The Naval Victory monument with a ship’s prow and dolphins, altars, the tomb of Battus, inscribed statue bases and the ruins of public buildings.'),
    fact: ('عُثر في الأغورا على «مراسيم أغسطس»، نصوص قانونية نُقشت في عهد الإمبراطور الروماني لتنظيم القضاء وشؤون الولاية.',
        'The "Edicts of Augustus", legal texts carved under the Roman emperor to regulate the courts and the province, were found in the Agora.'),
    tips: ('ابدأ من نصب النصر البحري ثم تجوّل حول الساحة، واطلب من المرشد أن يريك قبر باتوس.',
        'Start at the Naval Victory monument, walk around the square, and ask your guide to show you the tomb of Battus.'),
  ),
  'tocra': SiteNarrative(
    hook: ('سورٌ بيزنطي ما زال قائمًا، يحرس مدينة أسسها الإغريق قبل أكثر من ألفين وستمئة عام.',
        'A Byzantine wall still standing, guarding a city founded by Greeks more than 2,600 years ago.'),
    story: ('توكرة (تاوخيرا) إحدى مدن «المدن الخمس» الإغريقية في برقة، أُسست في القرن السابع قبل الميلاد، وأُحيطت في العصر البيزنطي بسور ضخم، ثم شُيّدت فيها قلعة في العصر الإسلامي.',
        'Tocra (Taucheira), one of the five Greek cities of the Pentapolis in Cyrenaica, was founded in the 7th century BC, enclosed by a massive wall in Byzantine times, and given a fort in the Islamic era.'),
    see: ('أجزاء طويلة من السور البيزنطي وأبراجه، والقلعة الإسلامية، ومقابر منحوتة في الصخر عليها نقوش إغريقية.',
        'Long stretches of the Byzantine wall and its towers, the Islamic fort, and rock-cut tombs with Greek inscriptions.'),
    fact: ('كشفت الحفريات في حرم ديميتر بتوكرة عن آلاف الأواني النذرية، فصار من أغنى مصادر دراسة الفخار الإغريقي في شمال أفريقيا.',
        'Excavations in Tocra’s sanctuary of Demeter yielded thousands of votive pots, one of the richest sources for Greek pottery in North Africa.'),
    tips: ('توكرة قريبة من بنغازي، فيمكن زيارتها في نصف يوم. امشِ بمحاذاة السور لترى أبراجه، ولا تدخل المقابر الصخرية غير المؤمّنة.',
        'Tocra is close to Benghazi and fits in half a day. Walk along the wall to see its towers, and stay out of unsecured rock-cut tombs.'),
  ),
  'jebel_akhdar': SiteNarrative(
    hook: ('في بلدٍ تغطي الصحراء معظمه، جبلٌ أخضر تكسوه الغابات وتشقه الوديان.',
        'In a country that is mostly desert, a green mountain cloaked in forest and cut by deep valleys.'),
    story: ('الجبل الأخضر أكثر مناطق ليبيا مطرًا وخضرة، احتضن قورينا وأبولونيا قديمًا، وكان معقل المقاومة بقيادة عمر المختار ضد الاحتلال الإيطالي حتى أُعدم عام 1931.',
        'Jebel Akhdar is Libya’s wettest, greenest region. It cradled Cyrene and Apollonia in antiquity and was the stronghold of Omar al-Mukhtar’s resistance to Italian rule until his execution in 1931.'),
    see: ('غابات العرعر والبطوم وشجر الشماري، ووادي الكوف العميق وجسره الشهير، وكهوفًا لجأ إليها الناس عبر العصور، وإطلالات على البحر.',
        'Forests of juniper, pistacia and strawberry trees, the deep Wadi al-Kuf and its famous bridge, caves used as shelters through the ages, and views of the sea.'),
    fact: ('ينمو في الجبل الأخضر نوعٌ من شجر الشماري (Arbutus pavarii) لا يوجد في أي مكان آخر في العالم.',
        'Jebel Akhdar is home to a strawberry tree (Arbutus pavarii) found nowhere else on Earth.'),
    tips: ('أجمل المواسم الربيع حين تزهر الأعشاب. لا تشعل النار في الغابات، والتزم بالطرق المعروفة في الوديان.',
        'Spring, when the wild herbs bloom, is the best season. Never light fires in the forest, and keep to known tracks in the valleys.'),
  ),
  'derna': SiteNarrative(
    hook: ('مدينة الياسمين والشلال… وجرحٌ حديث تركه سيلٌ واحد عام 2023.',
        'A city of jasmine and a waterfall — and a fresh wound left by a single flood in 2023.'),
    story: ('درنة هي «دارنيس» القديمة عند مصب وادي درنة، اشتهرت ببساتينها وشلالها وحياتها الثقافية. وفي سبتمبر 2023 انهار سدّان على الوادي خلال العاصفة دانيال، فاجتاح السيل أحياء كاملة وراح ضحيته آلاف السكان.',
        'Derna is ancient Darnis at the mouth of Wadi Derna, known for its gardens, its waterfall and its cultural life. In September 2023 two dams on the wadi burst during Storm Daniel, and the flood swept away whole districts, killing thousands.'),
    see: ('مسجد الصحابة وأضرحته، والمدينة القديمة، والميناء، ومجرى الوادي.',
        'The Sahaba Mosque and its shrine, the old town, the harbour and the course of the wadi.'),
    fact: ('يضم مسجد الصحابة أضرحة القائد زهير بن قيس البلوي ورفاقه الذين استشهدوا في المنطقة في القرن الأول الهجري.',
        'The Sahaba Mosque holds the tombs of the commander Zuhayr ibn Qays al-Balawi and companions who fell in the area in the first Islamic century.'),
    tips: ('زُر المدينة باحترام لذكرى ضحايا الفيضان، وتحقّق من حالة الطرق والخدمات قبل السفر، واستأذن قبل تصوير السكان والمواقع المتضررة.',
        'Visit with respect for the flood victims, check roads and services before travelling, and ask before photographing people or damaged areas.'),
  ),
  'benghazi_museum': SiteNarrative(
    hook: ('تحت شوارع بنغازي الحديثة مدينتان قديمتان: يوسبيريدس وبرنيكي.',
        'Beneath the streets of modern Benghazi lie two ancient cities: Euesperides and Berenice.'),
    story: ('قامت مدينة يوسبيريدس الإغريقية قرب بنغازي الحالية، ثم نُقل سكانها في العصر البطلمي إلى مدينة جديدة سُمّيت برنيكي. وتحفظ مجموعات بنغازي مكتشفات من المدينتين ومن مدن برقة الأخرى.',
        'The Greek city of Euesperides stood near today’s Benghazi; in Ptolemaic times its people moved to a new city named Berenice. Benghazi’s collections hold finds from both and from other Cyrenaican cities.'),
    see: ('تماثيل إغريقية ونقوشًا وفخارًا وعملات، ومنها تمثال أفروديت الهلنستي من بنغازي ونقش الراقصات.',
        'Greek statues, inscriptions, pottery and coins, including the Hellenistic Aphrodite from Benghazi and the relief of dancing women.'),
    fact: ('ربط الإغريق اسم يوسبيريدس بأسطورة «حدائق الهسبيريدس» ذات التفاح الذهبي.',
        'The Greeks linked the name Euesperides to the myth of the Garden of the Hesperides and its golden apples.'),
    tips: ('تحقّق مسبقًا من مواعيد العرض ومكانه، فقد تُنقل المجموعات أو تُغلق القاعات للصيانة، واسأل عن زيارة موقع يوسبيريدس الأثري.',
        'Check opening times and location in advance, as collections can move or close for maintenance, and ask about visiting the Euesperides site.'),
  ),
  'venus_cyrene': SiteNarrative(
    hook: ('تمثالٌ بلا رأس غادر ليبيا عام 1913… وعاد إليها بعد قرابة قرن.',
        'A headless statue that left Libya in 1913 — and came home almost a century later.'),
    story: ('عُثر على هذا التمثال الرخامي لأفروديت (فينوس) في قورينا عام 1913، ونُقل إلى روما حيث عُرض عقودًا في المتحف الوطني، ثم أعادته إيطاليا إلى ليبيا عام 2008 بعد مطالبات طويلة.',
        'This marble Aphrodite (Venus) was found at Cyrene in 1913 and taken to Rome, where it was displayed for decades in the National Museum. After long Libyan requests, Italy returned it in 2008.'),
    see: ('إلهة الجمال خارجةً من الاستحمام بنِسب رشيقة وسطح صقيل؛ نسخة رومانية من القرن الثاني الميلادي عن أصل إغريقي.',
        'The goddess of beauty stepping from her bath, with graceful proportions and a polished surface — a 2nd-century AD Roman copy of a Greek original.'),
    fact: ('تقول الروايات إن جنودًا إيطاليين عثروا عليه بعد أمطار غزيرة جرفت التربة عنه.',
        'According to accounts of its discovery, Italian soldiers found it after heavy rain washed the soil away.'),
    tips: ('استفسر في المتحف الوطني بطرابلس أو متحف شحات عن مكان عرضه الحالي، فقد تغيّر عبر السنين.',
        'Ask at the National Museum in Tripoli or the Shahhat museum where it is currently shown, as this has changed over the years.'),
  ),
  'asclepius_cyrene': SiteNarrative(
    hook: ('إله الطب يتكئ على عصا تلتف حولها أفعى… الرمز الذي ما زال يزيّن الصيدليات حتى اليوم.',
        'The god of medicine leans on a staff with a serpent coiled round it — a symbol still seen on pharmacies today.'),
    story: ('اشتهرت قورينا بأطبائها، وكان قرب المدينة معبد شفاء لأسكليبيوس في بالاغراي (البيضاء اليوم) يقصده المرضى. ومن قورينا جاء هذا التمثال الرخامي من القرن الثاني الميلادي.',
        'Cyrene was famous for its physicians, and near the city stood a healing sanctuary of Asclepius at Balagrae (today’s Al Bayda) that drew the sick. This 2nd-century AD marble statue comes from Cyrene.'),
    see: ('رجلًا ملتحيًا هادئ الملامح يلتف برداء، ويتكئ على عصا تلتف حولها أفعى، بنحتٍ دقيق لثنيات القماش.',
        'A calm bearded man wrapped in a cloak, leaning on a serpent-entwined staff, with finely carved folds of cloth.'),
    fact: ('عصا أسكليبيوس ذات الأفعى الواحدة هي الرمز الأصلي للطب، وكثيرًا ما تُخلط بعصا هرمس ذات الأفعيين.',
        'The single-serpent staff of Asclepius is the true symbol of medicine, often confused with Hermes’ two-snake caduceus.'),
    tips: ('يُعرض التمثال اليوم في المتحف الوطني الاسكتلندي بإدنبرة. وإن زرت شحات، فاسأل عن موقع معبد أسكليبيوس في البيضاء.',
        'The statue is now in the National Museum of Scotland, Edinburgh. If you visit Shahhat, ask about the Asclepius sanctuary site at Al Bayda.'),
  ),
  'dionysus_sabratha': SiteNarrative(
    hook: ('إله الخمر والمسرح والفرح… عبده أهل صبراتة باسم محلي: «ليبر باتر».',
        'The god of wine, theatre and joy — worshipped in Sabratha under a local name: Liber Pater.'),
    story: ('كان ديونيسوس، المعروف عند الرومان بليبر باتر، من أهم آلهة مدن طرابلس الغربية. وفي صبراتة قام له معبد على المنتدى، وعُثر في المدينة على تماثيل ورموز له، منها فسيفساء من «بيت ليبر باتر».',
        'Dionysus, known to the Romans as Liber Pater, was among the chief gods of the Tripolitanian cities. Sabratha had a temple to him on its forum, and statues and emblems of him were found in the city, including a mosaic from the "House of Liber Pater".'),
    see: ('فسيفساء ومنحوتات تصوّر الإله وأتباعه وعناقيد العنب والحيوانات المرتبطة به، معروضة في متحف صبراتة.',
        'Mosaics and sculptures of the god, his followers, grape vines and his animals, shown in the Sabratha museum.'),
    fact: ('ارتبط ليبر باتر بالإله الفينيقي «شدرافا»، فجمعت عبادته في صبراتة ولبدة بين الجذور البونية والطابع الروماني.',
        'Liber Pater was linked to the Phoenician god Shadrapa, so his cult at Sabratha and Leptis blended Punic roots with Roman form.'),
    tips: ('زُر متحف صبراتة مع المسرح والمعابد في اليوم نفسه، ولا تستخدم الفلاش على الفسيفساء.',
        'Visit the Sabratha museum together with the theatre and temples on the same day, and don’t use flash on the mosaics.'),
  ),
  'hadrian_statue': SiteNarrative(
    hook: ('إمبراطورٌ روماني بزي فيلسوف إغريقي… لأنه أراد أن تحبه قورينا، لا أن تخافه فقط.',
        'A Roman emperor dressed as a Greek philosopher — because he wanted Cyrene to love him, not just fear him.'),
    story: ('بعد أن دمّرت الثورة اليهودية عام 115م قورينا، أعاد الإمبراطور هادريان إعمارها. فكرّمه أهلها بتماثيل، منها هذا التمثال الذي عُثر عليه في حرم أبولو ويصوّره بالزي الإغريقي.',
        'After the Jewish revolt of 115 AD devastated Cyrene, Emperor Hadrian rebuilt the city. Its people honoured him with statues, including this one found in the sanctuary of Apollo, showing him in Greek dress.'),
    see: ('هادريان ملتحيًا، وهو أول إمبراطور روماني يُصوَّر بلحية، مرتديًا الرداء الإغريقي، إلى جانب جذع تمثال آخر له بالزي العسكري من قورينا.',
        'A bearded Hadrian — the first Roman emperor shown with a beard — in a Greek cloak, alongside a torso of another statue of him in military dress from Cyrene.'),
    fact: ('أطلق الناس لحاهم في روما تشبهًا بهادريان، فصارت اللحية موضة بين الأباطرة بعده.',
        'Romans grew beards to look like Hadrian, and beards became the fashion among the emperors who followed him.'),
    tips: ('التمثالان معروضان في المتحف البريطاني بلندن. ابحث عن أعمال هادريان في لبدة أيضًا، مثل حماماته الكبرى.',
        'Both statues are in the British Museum, London. Look for Hadrian’s legacy at Leptis too, such as his great baths.'),
  ),
  'sabratha_marine': SiteNarrative(
    hook: ('حوريات بحر يمتطين مخلوقات الأعماق فوق أمواج من حجارة صغيرة… في أرضية بيت روماني.',
        'Sea nymphs riding creatures of the deep over waves made of tiny stones — on the floor of a Roman house.'),
    story: ('كانت صبراتة مرفأً تجاريًا مزدهرًا، فزيّن أهلها بيوتهم وحماماتهم المطلة على البحر بفسيفساء تصوّر عالم البحر والنيريدات (حوريات البحر)، انعكاسًا لثروة جاءت من التجارة البحرية.',
        'Sabratha was a thriving trading port, and its people decorated their seaside houses and baths with mosaics of the sea and Nereids (sea nymphs) — a reflection of wealth that came from maritime trade.'),
    see: ('لوحات فسيفساء ملونة لحوريات وأسماك ودلافين ومخلوقات بحرية، مصنوعة من آلاف المكعبات الحجرية الصغيرة.',
        'Colourful mosaic panels of nymphs, fish, dolphins and sea creatures, made from thousands of tiny stone cubes.'),
    fact: ('صُنعت الفسيفساء من مكعبات صغيرة تُسمى «تيسيرا»، وقد تحتاج اللوحة الواحدة إلى مئات الآلاف منها.',
        'Mosaics were made from small cubes called tesserae, and a single panel could need hundreds of thousands of them.'),
    tips: ('شاهدها في متحف صبراتة، وقف على مسافة لترى الصورة كاملة ثم اقترب لترى المكعبات. لا تلمس الأرضيات الأصلية في الموقع.',
        'See them in the Sabratha museum: stand back to take in the whole scene, then step close to see the cubes. Don’t touch original floors on site.'),
  ),
  'orpheus_mosaic': SiteNarrative(
    hook: ('موسيقيٌ يعزف فتصمت الوحوش لتستمع… أحب الأساطير إلى فناني الفسيفساء.',
        'A musician plays and the wild beasts fall silent to listen — a favourite myth of mosaic artists.'),
    story: ('أورفيوس، في الأسطورة الإغريقية، موسيقيٌ يسحر بقيثارته البشر والحيوانات وحتى الصخور. وقد انتشر مشهده بين فناني الفسيفساء الرومان في شمال أفريقيا والشرق بين القرنين الثاني والرابع الميلاديين.',
        'In Greek myth Orpheus was a musician whose lyre charmed people, animals and even rocks. His scene spread among Roman mosaic artists in North Africa and the East between the 2nd and 4th centuries AD.'),
    see: ('أورفيوس جالسًا في الوسط يعزف القيثارة، وحوله حيوانات برية وطيور في دوائر أو مربعات، كلٌّ منها في إطارها.',
        'Orpheus seated at the centre playing the lyre, ringed by wild animals and birds, each in its own frame.'),
    fact: ('الصورة المعروضة هنا مثال مقارن من الرها (194م)، إذ لم تتوفر صورة موثّقة لنموذج ليبي؛ والموضوع نفسه معروف في فسيفساء شمال أفريقيا.',
        'The photo shown is a comparative example from Edessa (194 AD), as no verified Libyan photo was available; the same theme is known across North African mosaics.'),
    tips: ('عند زيارة متاحف الفسيفساء في ليبيا ابحث عن مشاهد الحيوانات والموسيقيين، واسأل المرشد عن الموضوعات الأسطورية المحلية.',
        'When visiting mosaic museums in Libya, look for scenes of animals and musicians, and ask your guide about local mythological themes.'),
  ),
  'silphium_coin': SiteNarrative(
    hook: ('نباتٌ كان يُباع بوزنه فضة… ثم اختفى من الوجود.',
        'A plant once worth its weight in silver — and then it vanished from the Earth.'),
    story: ('نما السلفيوم البري في برقة وحدها، واستُخدم دواءً وتوابل، فصار مصدر ثراء قورينا ورمزها على العملات قرونًا. ثم انقرض في العصر الروماني، ربما بسبب الإفراط في جنيه والرعي.',
        'Wild silphium grew only in Cyrenaica and was used as medicine and seasoning. It made Cyrene rich and was its emblem on coins for centuries, until it went extinct in Roman times, probably from overharvesting and grazing.'),
    see: ('تترادرخما فضية من القرن الخامس قبل الميلاد تحمل نبات السلفيوم بساقه وأوراقه، وأخرى عليها رأس زيوس آمون.',
        'Silver tetradrachms of the 5th century BC showing the silphium plant with its stalk and leaves, and others with the head of Zeus Ammon.'),
    fact: ('يذكر الكاتب الروماني بليني الأكبر أن آخر عود سلفيوم عُثر عليه أُرسل هديةً إلى الإمبراطور نيرون.',
        'The Roman writer Pliny the Elder says the last stalk of silphium ever found was sent as a gift to Emperor Nero.'),
    tips: ('تُحفظ هذه العملات في متاحف ومجموعات عالمية، منها برلين وميونخ. في قورينا، تخيّل حقول السلفيوم على هضاب الجبل الأخضر.',
        'These coins are held in museums and collections worldwide, including Berlin and Munich. At Cyrene, picture silphium fields on the Jebel Akhdar plateau.'),
  ),
  'ptolemaic_coins': SiteNarrative(
    hook: ('حاكمٌ أرسلته الإسكندرية ليدير برقة… فنصّب نفسه ملكًا عليها.',
        'A governor sent by Alexandria to run Cyrenaica — who crowned himself its king.'),
    story: ('بعد الإسكندر الأكبر صارت برقة تحت حكم البطالمة في مصر. وأرسل بطليموس الأول ربيبه ماغاس حاكمًا عليها، فحكمها عقودًا ثم أعلن نفسه ملكًا مستقلًا، وسكّ عملات تجمع رموز الآلهة وشعار السلفيوم.',
        'After Alexander the Great, Cyrenaica fell to the Ptolemies of Egypt. Ptolemy I sent his stepson Magas to govern it; he ruled for decades and then declared himself an independent king, minting coins that paired divine images with the silphium emblem.'),
    see: ('عملات ذهبية وبرونزية من عهد ماغاس، عليها رؤوس آلهة وفارس ونبات السلفيوم.',
        'Gold and bronze coins of Magas, with heads of gods, a horseman and the silphium plant.'),
    fact: ('ظلّ السلفيوم على عملات برقة حتى في العصر البطلمي، دليلًا على أن هوية المنطقة الاقتصادية كانت أقوى من تبدّل الحكام.',
        'Silphium stayed on Cyrenaican coins even under the Ptolemies — proof that the region’s economic identity outlasted its changing rulers.'),
    tips: ('معظم الصور هنا من مجموعة المكتبة الوطنية الفرنسية، التي تتيح صورها عالية الدقة على موقعها «غاليكا».',
        'Most images here come from the Bibliothèque nationale de France, whose high-resolution images are available on its Gallica website.'),
  ),
  'leptis_coins': SiteNarrative(
    hook: ('عملة صغيرة من البرونز تتكلم لغتين… تمامًا مثل المدينة التي سكّتها.',
        'A small bronze coin that speaks two languages — just like the city that minted it.'),
    story: ('في مطلع العصر الروماني سكّت دار ضرب لبدة عملات برونزية تحمل صور الأباطرة، وكتابات بونية أو لاتينية، تعكس هوية مدينة فينيقية الجذور صارت جزءًا من عالم روما.',
        'In the early Roman period the Leptis mint struck bronze coins with imperial portraits and Punic or Latin legends, reflecting a city of Phoenician roots that had joined the Roman world.'),
    see: ('عملات برونزية عليها رؤوس أباطرة ورموز آلهة المدينة وكتابات بالحروف البونية أو اللاتينية.',
        'Bronze coins with emperors’ heads, emblems of the city’s gods, and legends in Punic or Latin letters.'),
    fact: ('كُتب اسم المدينة على بعض عملاتها بالبونية «لبقي» (Lpqy)، ومنه جاء اسمها اللاتيني «لبتيس».',
        'Some coins carry the city’s Punic name, Lpqy — the origin of its Latin name, Leptis.'),
    tips: ('تحفظ المكتبة الوطنية الفرنسية هذه العملات، ويمكن تصفح صورها على موقع «غاليكا». في لبدة، زُر السوق القديم حيث كانت العملات تُتداول.',
        'The Bibliothèque nationale de France holds these coins, viewable on its Gallica website. At Leptis, visit the old market where such coins changed hands.'),
  ),
  'cyrene_inscriptions': SiteNarrative(
    hook: ('حجارةٌ تحكي القوانين والمحاكمات وأسماء الوجهاء… أرشيف قورينا المكتوب على الصخر.',
        'Stones that record laws, trials and the names of notables — Cyrene’s archive written in rock.'),
    story: ('نقش أهل قورينا على قواعد التماثيل والألواح الحجرية نصوصًا تكريمية وقوانين ومراسيم. ومن أشهرها «مراسيم أغسطس» التي عُثر عليها في الأغورا، وتنظم المحاكم والعلاقة بين المواطنين الرومان والإغريق.',
        'The people of Cyrene carved honorary texts, laws and decrees on statue bases and stone slabs. The most famous are the "Edicts of Augustus", found in the Agora, which regulated the courts and relations between Roman citizens and Greeks.'),
    see: ('قواعد تماثيل منقوشة بالإغريقية واللاتينية، ونصوصًا تكريمية لأباطرة ووجهاء، منها نقش يحمل اسم هادريان.',
        'Statue bases inscribed in Greek and Latin, and honorary texts for emperors and notables, including one naming Hadrian.'),
    fact: ('يستطيع علماء النقوش تأريخ نص بدقة أحيانًا من أسلوب الحروف وألقاب الإمبراطور المذكورة فيه.',
        'Epigraphers can sometimes date a text precisely from the letter style and the titles of the emperor it names.'),
    tips: ('اطلب من المرشد في الأغورا أن يريك النقوش في مكانها، ولا تمرّر أصابعك على الحروف، فذلك يبريها مع الزمن.',
        'Ask your guide in the Agora to show you inscriptions in place, and don’t run your fingers over the letters: it wears them away.'),
  ),
  'dedication_inscriptions': SiteNarrative(
    hook: ('«فلان بنى هذا للإله…» سطرٌ واحد على حجر يمنح الأثريين تاريخ مبنى كامل.',
        '"So-and-so built this for the god…" — one line on a stone can date an entire building.'),
    story: ('حين كان يُشيّد معبد أو مبنى عام في مدن برقة وطرابلس، نقش المموّلون أسماءهم وأسماء الآلهة أو الأباطرة الذين كرّموهم على مذابح ونُصب. وهذه النقوش اليوم من أهم أدوات تأريخ المباني.',
        'When a temple or public building went up in the cities of Cyrenaica and Tripolitania, donors carved their names and those of the gods or emperors they honoured on altars and monuments. Today these inscriptions are key tools for dating buildings.'),
    see: ('مذابح ولوحات حجرية عليها أسماء المتبرعين وصيغ الإهداء، ومنها إهداء للإمبراطور هادريان في قورينا ونقش لبدة الثنائي اللغة.',
        'Altars and stone panels bearing donors’ names and dedication formulas, including a dedication to Hadrian at Cyrene and the bilingual Leptis inscription.'),
    fact: ('كتب أنوبال روفوس إهداء سوق لبدة ومسرحها باللاتينية والبونية معًا، فصارت نقوشه من أهم مصادر دراسة اللغة البونية.',
        'Annobal Rufus wrote the dedications of the Leptis market and theatre in both Latin and Punic, making them key sources for studying the Punic language.'),
    tips: ('ابحث عن النقوش فوق المداخل وعلى قواعد التماثيل في لبدة وقورينا، وصوّرها في ضوء مائل لتظهر الحروف.',
        'Look for inscriptions above entrances and on statue bases at Leptis and Cyrene, and photograph them in slanting light so the letters show.'),
  ),
  'garama_pottery': SiteNarrative(
    hook: ('جرّة رومانية في قبرٍ وسط الصحراء… كيف وصلت إلى هنا؟',
        'A Roman jar in a tomb in the middle of the Sahara — how did it get here?'),
    story: ('بنى الجرمنت في فزان حضارة زراعية مزدهرة بين نحو 500 ق.م و500م، اعتمدت على قنوات مياه جوفية (الفقارات). وتاجروا مع مدن المتوسط، فوصلت إلى بيوتهم وقبورهم جرار وأمفورات رومانية إلى جانب فخارهم المحلي.',
        'The Garamantes of Fezzan built a thriving farming civilisation from about 500 BC to 500 AD, watered by underground channels (foggaras). They traded with Mediterranean cities, so Roman jars and amphorae reached their homes and graves alongside local pottery.'),
    see: ('أواني محلية مصنوعة يدويًا، وجرارًا وأمفورات رومانية مستوردة، في متحف جرمة، وأطلال المدينة ومقابرها في الموقع.',
        'Handmade local wares and imported Roman jars and amphorae in the Germa museum, plus the city ruins and tombs on site.'),
    fact: ('حفر الجرمنت مئات الكيلومترات من القنوات الجوفية لجلب المياه إلى حقولهم، في واحدة من أعظم شبكات الري في الصحراء القديمة.',
        'The Garamantes dug hundreds of kilometres of underground channels to bring water to their fields, one of the greatest irrigation networks of the ancient Sahara.'),
    tips: ('زُر متحف جرمة ثم أطلال المدينة القديمة والمقابر القريبة. تحقّق من مواعيد فتح المتحف مسبقًا، وسافر مع مرشد محلي.',
        'Visit the Germa museum, then the old city ruins and nearby tombs. Check museum opening times in advance and travel with a local guide.'),
  ),
  'garamantes_jewelry': SiteNarrative(
    hook: ('خرزةٌ من العقيق الأحمر في قبرٍ عمره ألفا عام… وما زالت جدّات فزان يلبسن ما يشبهها.',
        'A red carnelian bead in a 2,000-year-old grave — and grandmothers in Fezzan still wear something like it.'),
    story: ('عُثر في مقابر الجرمنت على خرز من العقيق والزجاج وأساور معدنية، بعضها مستورد عبر طرق التجارة. وما زالت تقاليد الزينة هذه حيّة في حلي الأمازيغ والطوارق في فزان.',
        'Garamantian graves yielded carnelian and glass beads and metal bracelets, some imported along trade routes. These adornment traditions live on in the Amazigh and Tuareg jewellery of Fezzan.'),
    see: ('مقابر الجرمنت وأطلال عاصمتهم جرمة، وحليًا تقليدية من فزان، منها مصوغات من مرزق.',
        'Garamantian tombs and the ruins of their capital Garama, and traditional Fezzan jewellery, including pieces from Murzuq.'),
    fact: ('يرى الباحثون أن بعض خرز العقيق في فزان ربما جاء من مناطق بعيدة، ما يدل على شبكات تجارة واسعة عبر الصحراء.',
        'Researchers think some carnelian beads in Fezzan may have come from distant regions, a sign of wide trade networks across the Sahara.'),
    tips: ('اسأل في أسواق فزان عن الحرفيين الذين ما زالوا يصوغون الحلي التقليدية، واشترِ منهم مباشرة دعمًا للحرفة.',
        'In Fezzan’s markets, ask about craftspeople who still make traditional jewellery, and buy from them directly to support the craft.'),
  ),
  'amazigh_bronze': SiteNarrative(
    hook: ('وجهٌ ليبي حقيقي من قبل ألفين وثلاثمئة عام، بنظرة ما زالت تبدو حيّة.',
        'A real Libyan face from 2,300 years ago, with a gaze that still seems alive.'),
    story: ('عُثر على هذا الرأس البرونزي في معبد أبولو بقورينا، ويعود إلى نحو 300 ق.م. ويصوّر رجلًا من سكان البلاد الأصليين (الأمازيغ) بواقعية نادرة، بشعره المجعد ولحيته وملامحه الفردية.',
        'This bronze head was found in the Temple of Apollo at Cyrene and dates to about 300 BC. It shows a man of the land’s native (Amazigh) people with rare realism: curly hair, beard and individual features.'),
    see: ('رأسًا برونزيًا بالحجم الطبيعي تقريبًا، بشعر ولحية مفصّلة وملامح فردية دقيقة.',
        'A near life-size bronze head with detailed hair and beard and finely individual features.'),
    fact: ('يُعد من أروع الصور الشخصية في العالم القديم لسكان شمال أفريقيا الأصليين، ولم يصلنا كثير مثله.',
        'It is one of antiquity’s finest portraits of North Africa’s native people, and few like it survive.'),
    tips: ('يُعرض الرأس في المتحف البريطاني بلندن. وفي قورينا، تخيّل مكانه الأصلي في حرم أبولو.',
        'The head is on display in the British Museum, London. At Cyrene, picture its original setting in the sanctuary of Apollo.'),
  ),
  'ghadames_vessels': SiteNarrative(
    hook: ('غرفةٌ حمراء تلمع جدرانها بالنحاس والمرايا… هكذا تستقبل غدامس ضيوفها.',
        'A red room whose walls gleam with copper and mirrors — this is how Ghadames welcomes its guests.'),
    story: ('في البيت الغدامسي التقليدي تُعلّق الأواني النحاسية والمرايا على الجدران المطلية بالأحمر، وكانت جزءًا من جهاز العروس ومن تقاليد الضيافة، إلى جانب جرار الفخار لحفظ الماء والزيت والتمر.',
        'In the traditional Ghadames house, copper vessels and mirrors hang on red-painted walls. They were part of a bride’s trousseau and of hospitality customs, alongside clay jars for water, oil and dates.'),
    see: ('بيوتًا متلاصقة في البلدة القديمة، وغرف استقبال مزخرفة بالأحمر والأبيض، وأواني نحاسية ومرايا وجرارًا فخارية.',
        'Tightly packed houses in the old town, reception rooms decorated in red and white, copper vessels, mirrors and clay jars.'),
    fact: ('صُممت بيوت غدامس القديمة بحيث تمشي النساء فوق الأسطح المتصلة، بينما تبقى الأزقة المسقوفة في الأسفل للرجال.',
        'Old Ghadames was designed so women could move across the connected rooftops while the covered lanes below were used by men.'),
    tips: ('ادخل البيوت التقليدية المفتوحة للزوار مع مرشد من أهل غدامس، واستأذن قبل التصوير، ولا تلمس الأواني المعلقة.',
        'Visit the traditional houses open to visitors with a local Ghadames guide, ask before taking photos, and don’t touch the hanging vessels.'),
  ),
  'mathendous_herders': SiteNarrative(
    hook: ('أبقارٌ منقوشة على الصخر في قلب صحراء لا عشب فيها اليوم… شاهدة على زمن الرعاة.',
        'Cattle carved into rock in a desert with no grass today — witnesses to the age of herders.'),
    story: ('مع تحوّل الإنسان من الصيد إلى الرعي في الصحراء الخضراء، صار يرسم قطعانه على الصخور. وتحفظ صخور وادي متخندوش هذا التحول، ثم يظهر الجمل في الطبقات المتأخرة بعد أن جفّت الصحراء.',
        'As people in the Green Sahara shifted from hunting to herding, they began carving their herds on the rocks. The rocks of Wadi Mathendous record this shift, and camels appear only in later layers, after the desert dried.'),
    see: ('نقوشًا لأبقار بقرون منحنية، وظباء، ورعاة، إلى جانب نقوش الحيوانات البرية الكبيرة من المراحل الأقدم.',
        'Engravings of cattle with curved horns, antelopes and herders, alongside the large wild animals of earlier phases.'),
    fact: ('يمكن للباحثين ترتيب النقوش زمنيًا من تراكب بعضها فوق بعض ومن درجة تعتّق سطح الصخر حولها.',
        'Researchers can order engravings in time from how they overlap and from how weathered the rock surface around them is.'),
    tips: ('اجمعها مع زيارة «القطط المتقاتلة» في الوادي نفسه، مع وكالة مرخّصة ومرشد محلي. لا تلمس النقوش ولا تبللها.',
        'Combine them with the "fighting cats" in the same wadi, with a licensed agency and a local guide. Never touch or wet the engravings.'),
  ),
  'leptis': SiteNarrative(
    hook: ('مدينةٌ رومانية كاملة على شاطئ المتوسط، بشوارعها وأسواقها ومسارحها… كأن أهلها غادروها بالأمس.',
        'A complete Roman city on the Mediterranean shore, with its streets, markets and theatres — as if its people left yesterday.'),
    story: ('أسس الفينيقيون لبدة مرفأً تجاريًا نحو القرن السابع قبل الميلاد، ثم صارت من أغنى مدن أفريقيا الرومانية. ووُلد فيها سبتيموس سيفيروس عام 145م، فلما صار إمبراطورًا غمرها بالمباني الفخمة، قبل أن تتراجع وتطمرها الرمال حتى كشفتها حفريات القرن العشرين.',
        'Phoenicians founded Leptis as a trading port around the 7th century BC, and it grew into one of the richest cities of Roman Africa. Septimius Severus was born here in 145 AD and, as emperor, filled it with grand buildings, before it declined and was buried by sand until 20th-century excavations revealed it.'),
    see: ('قوس سيفيروس، والسوق القديم بأكشاكه الدائرية، والمسرح المطل على البحر، وحمامات هادريان، والمنتدى السيفيري بوجوه ميدوسا، والشارع المعمّد، والميناء.',
        'The Arch of Severus, the old market with its round kiosks, the theatre facing the sea, the Hadrianic Baths, the Severan Forum with its Medusa heads, the colonnaded street and the harbour.'),
    fact: ('في سوق لبدة طاولة حجرية محفورة بوحدات قياس رسمية للطول، تجمع المقاييس البونية والرومانية، ليحتكم إليها الباعة والمشترون.',
        'The Leptis market has a stone table carved with official units of length, combining Punic and Roman measures, for buyers and sellers to check against.'),
    tips: ('خصّص يومًا كاملًا، وابدأ باكرًا قبل الحر. احمل ماءً وقبعة، والتزم بالممرات، ولا تتسلق الأعمدة أو الجدران. الموقع مدرج في قائمة اليونسكو منذ 1982.',
        'Allow a full day and start early, before the heat. Bring water and a hat, stay on the paths, and never climb columns or walls. The site has been on UNESCO’s list since 1982.'),
  ),
  'cyrene': SiteNarrative(
    hook: ('مدينةٌ على هضبة خضراء أنجبت فلاسفة وشعراء، ورجلًا قاس محيط الأرض بظل عصا.',
        'A city on a green plateau that produced philosophers, poets — and a man who measured the Earth with a stick’s shadow.'),
    story: ('أسس قورينا مستوطنون إغريق من جزيرة ثيرا بقيادة باتوس الأول نحو 631 ق.م، فصارت من أعظم مدن العالم الإغريقي، غنيةً بنبات السلفيوم. ثم حكمها البطالمة والرومان، وأنجبت الفيلسوف أريستيبوس والشاعر كاليماخوس والعالِم إراتوستينس.',
        'Greek settlers from Thera led by Battus I founded Cyrene around 631 BC, and it became one of the great cities of the Greek world, rich from the silphium plant. It was later ruled by the Ptolemies and Rome, and produced the philosopher Aristippus, the poet Callimachus and the scientist Eratosthenes.'),
    see: ('حرم أبولو ونبعه، ومعبد زيوس الضخم، والأغورا، والمسرح الإغريقي، والمقابر المنحوتة في السفوح، وإطلالات على السهل والبحر.',
        'The sanctuary and fountain of Apollo, the huge Temple of Zeus, the Agora, the Greek theatre, rock-cut tombs on the slopes, and views over the plain to the sea.'),
    fact: ('قدّر إراتوستينس، ابن قورينا، محيط الأرض في القرن الثالث قبل الميلاد بمقارنة ظلال الشمس في مدينتين مصريتين، وجاء تقديره قريبًا جدًا من الحقيقة.',
        'Eratosthenes, a son of Cyrene, estimated the Earth’s circumference in the 3rd century BC by comparing the sun’s shadows in two Egyptian cities, and came remarkably close.'),
    tips: ('الموقع واسع ومتعدد المستويات؛ خصّص يومًا كاملًا وارتدِ حذاءً مريحًا. اجمعه مع أبولونيا مرفأ المدينة القريب. مدرج في قائمة اليونسكو منذ 1982.',
        'The site is large and on several levels: allow a full day and wear comfortable shoes. Combine it with nearby Apollonia, the city’s port. It has been on UNESCO’s list since 1982.'),
  ),
  'sabratha': SiteNarrative(
    hook: ('في هذه المدينة وقف كاتبٌ روماني أمام القضاء متهمًا بالسحر… ودافع عن نفسه ببلاغة ما زالت تُقرأ حتى اليوم.',
        'In this city a Roman writer stood trial accused of witchcraft — and defended himself in a speech still read today.'),
    story: ('بدأت صبراتة محطة تجارية فينيقية على الساحل، ثم ازدهرت مدينة رومانية غنية بالتجارة البحرية. وفيها حوكم الكاتب أبوليوس نحو عام 158م بتهمة استخدام السحر للزواج من أرملة ثرية، فألقى دفاعه الشهير.',
        'Sabratha began as a Phoenician trading post on the coast and flourished as a Roman city rich from sea trade. Here the writer Apuleius was tried around 158 AD, accused of using magic to marry a wealthy widow, and delivered his famous defence.'),
    see: ('المسرح بواجهته ذات الطوابق الثلاثة، ومعبد إيزيس المطل على البحر، والمنتدى ومعابده، وكنائس بيزنطية بفسيفسائها، والمتحف.',
        'The theatre with its three-storey stage front, the Temple of Isis overlooking the sea, the forum and its temples, Byzantine churches with their mosaics, and the museum.'),
    fact: ('ما زال خطاب دفاع أبوليوس، المعروف بـ«الأبولوجيا»، محفوظًا كاملًا، وهو من أطرف النصوص اللاتينية وأغناها بتفاصيل الحياة في شمال أفريقيا الرومانية.',
        'Apuleius’ defence speech, the "Apologia", survives complete — one of the liveliest Latin texts and rich in detail about life in Roman North Africa.'),
    tips: ('خصّص نصف يوم للمسرح والمعابد والمتحف، وزُر معبد إيزيس قرب الغروب. الموقع مدرج في قائمة اليونسكو منذ 1982.',
        'Allow half a day for the theatre, temples and museum, and visit the Temple of Isis near sunset. The site has been on UNESCO’s list since 1982.'),
  ),
  'acacus': SiteNarrative(
    hook: ('جبالٌ سوداء وسط الرمال، على جدرانها أقدم ألبوم صور للصحراء الكبرى.',
        'Black mountains rising from the sand, their walls holding the oldest photo album of the Sahara.'),
    story: ('على مدى أكثر من عشرة آلاف عام، رسم سكان تادرارت أكاكوس ونقشوا ما رأوه: حيوانات برية، ثم قطعان الأبقار، ثم الخيول والعربات، وأخيرًا الجمال، فوثّقوا تحوّل الصحراء من سافانا خضراء إلى رمال.',
        'For more than ten thousand years the people of the Tadrart Acacus painted and engraved what they saw: wild animals, then cattle herds, then horses and chariots, and finally camels — recording the Sahara’s change from green savanna to sand.'),
    see: ('ملاجئ صخرية مزينة بالرسوم والنقوش، وأقواسًا وأعمدة صخرية نحتتها الرياح، وكثبانًا ذهبية بين الجبال.',
        'Rock shelters covered in paintings and engravings, wind-carved arches and pillars of rock, and golden dunes between the peaks.'),
    fact: ('من أشهر معالم أكاكوس قوس فزجّار، قوس صخري طبيعي ضخم نحتته الرياح والرمال عبر آلاف السنين.',
        'One of the Acacus’ best-known landmarks is the Fozzigiaren arch, a huge natural rock arch carved by wind and sand over thousands of years.'),
    tips: ('اجعل غات قاعدة رحلتك، ولا تدخل إلا مع وكالة مرخّصة ومرشد محلي. أفضل الأشهر من أكتوبر إلى مارس. لا تلمس الرسوم ولا تبللها. مدرج في قائمة اليونسكو منذ 1985.',
        'Base yourself in Ghat and enter only with a licensed agency and a local guide. The best months are October to March. Never touch or wet the paintings. It has been on UNESCO’s list since 1985.'),
  ),
  'ghadames': SiteNarrative(
    hook: ('مدينةٌ يمشي رجالها في أزقة مظللة تحت الأرض تقريبًا، وتمشي نساؤها فوق الأسطح.',
        'A town where men walk in shaded, almost underground lanes — and women walk across the rooftops.'),
    story: ('غدامس، «لؤلؤة الصحراء»، واحة قديمة على ملتقى حدود ليبيا وتونس والجزائر، كانت محطة رئيسية لقوافل التجارة العابرة للصحراء. وقد بنى أهلها مدينة من الطين والنخيل تقاوم الحر بعبقرية بسيطة.',
        'Ghadames, the "pearl of the desert", is an ancient oasis where Libya, Tunisia and Algeria meet, once a major stop for trans-Saharan caravans. Its people built a town of mud and palm wood that beats the heat with simple genius.'),
    see: ('أزقة مسقوفة تتخللها فتحات للضوء، وبيوتًا متلاصقة بغرف مزخرفة بالأحمر، وأسطحًا متصلة، والمساجد القديمة، وعين الفرس.',
        'Covered lanes pierced by light wells, tightly packed houses with red-decorated rooms, linked rooftops, the old mosques and the Ain al-Faras spring.'),
    fact: ('تقول الأسطورة إن فرسًا ضربت الأرض بحافرها فانبثق منها الماء، فسُمّي النبع «عين الفرس»، وحوله نشأت الواحة.',
        'Legend says a mare struck the ground with her hoof and water gushed out; the spring was named Ain al-Faras ("the mare’s spring") and the oasis grew around it.'),
    tips: ('تجوّل مع مرشد من أهل غدامس، فالأزقة متاهة جميلة. احترم خصوصية البيوت واستأذن قبل التصوير. المدينة القديمة مدرجة في قائمة اليونسكو منذ 1986.',
        'Explore with a local Ghadames guide: the lanes are a beautiful maze. Respect private homes and ask before taking photos. The old town has been on UNESCO’s list since 1986.'),
  ),
  'redcastle': SiteNarrative(
    hook: ('قلعةٌ على البحر تبدّل حكّامها مرات ومرات… وظلت تحرس طرابلس.',
        'A castle by the sea that changed rulers again and again — and kept guarding Tripoli.'),
    story: ('قامت السرايا الحمراء على حافة الميناء، وتعاقبت عليها الحضارات: من الأسس القديمة إلى الإسبان وفرسان القديس يوحنا، ثم العثمانيين والقرمانليين، فالإيطاليين. وكانت مقر الحكم في طرابلس قرونًا.',
        'The Red Castle stands on the edge of the harbour and was shaped by successive powers: from ancient foundations to the Spanish and the Knights of St John, then the Ottomans and Karamanlis, and later the Italians. For centuries it was the seat of power in Tripoli.'),
    see: ('أسوارًا ضخمة وأبراجًا، وأفنية داخلية وممرات متشابكة، والمتحف الوطني الذي يضم كنوز ليبيا من عصور ما قبل التاريخ حتى العصر العثماني.',
        'Massive walls and towers, inner courtyards and winding passages, and the National Museum with Libya’s treasures from prehistory to the Ottoman era.'),
    fact: ('حكم فرسان القديس يوحنا طرابلس من القلعة بين عامي 1530 و1551م، قبل أن يستولي عليها العثمانيون.',
        'The Knights of St John ruled Tripoli from the castle between 1530 and 1551, before the Ottomans took it.'),
    tips: ('اجمع القلعة مع المدينة القديمة وقوس ماركوس أوريليوس في نزهة واحدة. تحقّق من مواعيد فتح المتحف قبل الزيارة.',
        'Combine the castle with the Old City and the Arch of Marcus Aurelius in one walk. Check the museum’s opening hours before you go.'),
  ),
  'marcus': SiteNarrative(
    hook: ('قوسٌ روماني من الرخام صمد ألفًا وثمانمئة عام في قلب طرابلس، بينما تغيّرت المدينة حوله مرات لا تُحصى.',
        'A Roman marble arch that has stood for 1,800 years in the heart of Tripoli while the city changed around it countless times.'),
    story: ('شُيّد القوس نحو عام 163–164م في مدينة «أويا» الرومانية، تكريمًا للإمبراطورين الشريكين ماركوس أوريليوس ولوسيوس فيروس. وهو قوس رباعي الواجهات كان يقف عند تقاطع طريقين رئيسيين.',
        'The arch was built around 163–164 AD in Roman Oea, honouring the co-emperors Marcus Aurelius and Lucius Verus. It is a four-sided arch that once stood where two main roads crossed.'),
    see: ('قوسًا رخاميًا رباعي الواجهات تزينه نقوش بارزة لأسرى وآلهة وعربة نصر، وإلى جواره جامع قرجي.',
        'A four-sided marble arch decorated with reliefs of captives, gods and a victory chariot, with the Gurgi Mosque beside it.'),
    fact: ('هو المعلم الوحيد الباقي قائمًا من مدينة أويا الرومانية التي تقوم طرابلس الحديثة فوقها.',
        'It is the only standing monument left of Roman Oea, the city on which modern Tripoli is built.'),
    tips: ('زُره في الصباح الباكر أو عند الغروب حين يكون الضوء دافئًا على الرخام، ثم ادخل المدينة القديمة من هنا.',
        'Visit early in the morning or at sunset, when the light is warm on the marble, and enter the Old City from here.'),
  ),
  'ptolemais': SiteNarrative(
    hook: ('مدينة بطلمية على الساحل، كانت تشرب من صهاريج ضخمة تحت الأرض.',
        'A Ptolemaic city on the coast that drank from huge cisterns beneath its streets.'),
    story: ('كانت طلميثة في الأصل مرفأً لمدينة برقة، ثم أُعيد تأسيسها وسُمّيت «بطولمايس» نسبةً إلى ملوك البطالمة في مصر. وفي العصر الروماني المتأخر صارت عاصمة إقليمية مهمة في برقة.',
        'Tolmeita was first the port of the city of Barca, then refounded and named Ptolemais after the Ptolemaic kings of Egypt. In the late Roman period it became an important provincial capital in Cyrenaica.'),
    see: ('قصر الأعمدة الفخم، والصهاريج المقببة الضخمة، والمسرح الصغير (الأوديون)، والشوارع المعمّدة، والمتحف المحلي بفسيفسائه.',
        'The grand Palace of the Columns, the huge vaulted cisterns, the small theatre (odeon), the colonnaded streets and the local museum with its mosaics.'),
    fact: ('كانت قناة مائية تنقل الماء من الجبل إلى صهاريج المدينة، لتأمين حاجتها في مكان تقلّ فيه الينابيع.',
        'An aqueduct carried water from the mountains to the city’s cisterns, securing its supply in a place with few springs.'),
    tips: ('اجمع طلميثة مع توكرة وقورينا في رحلة إلى برقة. ابدأ بالمتحف لترى الفسيفساء، ثم انزل إلى الصهاريج مع المرشد.',
        'Combine Ptolemais with Tocra and Cyrene on a Cyrenaica trip. Start with the museum’s mosaics, then visit the cisterns with a guide.'),
  ),
  'apollonia': SiteNarrative(
    hook: ('ميناءٌ قديم ابتلع البحر نصفه، فصارت أرصفته اليوم تحت الماء.',
        'An ancient port half swallowed by the sea — its quays now lie underwater.'),
    story: ('كانت أبولونيا مرفأ قورينا، تمر منه تجارة المدينة وبضائعها. وفي العصر البيزنطي صارت مدينة مستقلة مهمة، وبُنيت فيها كنائس كبيرة، ثم غمر البحر أجزاء منها بعد هبوط الساحل.',
        'Apollonia was the port of Cyrene, through which the city’s trade passed. In Byzantine times it became an important city in its own right, with large churches, before the sea covered parts of it as the coast sank.'),
    see: ('كنائس بيزنطية بأعمدتها، والمسرح المحفور في سفح يطل على البحر، والحمامات، وقصر الحاكم البيزنطي، وبقايا الميناء تحت الماء.',
        'Byzantine churches and their columns, a theatre cut into a slope above the sea, baths, the Byzantine governor’s palace, and harbour remains underwater.'),
    fact: ('يمكن في الأيام الصافية رؤية أجزاء من الميناء القديم ومنشآته تحت سطح الماء قرب الشاطئ.',
        'On clear days, parts of the ancient harbour and its structures can be seen beneath the water near the shore.'),
    tips: ('زُرها مع قورينا في اليوم نفسه. التعرية البحرية تهدد الموقع، فلا تمشِ على الحواف المتآكلة قرب الماء.',
        'Visit with Cyrene on the same day. Coastal erosion threatens the site, so keep away from crumbling edges near the water.'),
  ),
  'qasralhaj': SiteNarrative(
    hook: ('دائرةٌ من الغرف المقببة متراصة طبقات فوق طبقات… بنك القرية للقمح والزيت.',
        'A ring of vaulted rooms stacked tier upon tier — the village bank for wheat and oil.'),
    story: ('يقوم قصر الحاج على سفوح جبل نفوسة، ويُنسب بناؤه إلى الشيخ عبد الله أبو جطلة. وهو من القصور الأمازيغية: مخازن جماعية محصّنة كانت قرى الجبل تحفظ فيها القمح والشعير وزيت الزيتون من الجفاف والغارات.',
        'Qasr al-Hajj stands on the slopes of the Nafusa Mountains, and its construction is attributed to Sheikh Abdullah Abu Jatla. It is one of the Amazigh ksour: fortified communal granaries where mountain villages kept wheat, barley and olive oil safe from drought and raids.'),
    see: ('فناءً دائريًا تحيط به غرف تخزين مقببة على عدة طبقات، ومدخلًا واحدًا محميًا، ودرجات وجذوعًا بارزة للصعود.',
        'A circular courtyard ringed by vaulted storage rooms on several tiers, a single guarded entrance, and steps and projecting beams for climbing.'),
    fact: ('صُمّم القصر بمدخل واحد فقط، فيسهل حراسته وتبقى المؤن في أمان داخل الحلقة المغلقة.',
        'The ksar was designed with a single entrance, making it easy to guard and keeping the stores safe inside the closed ring.'),
    tips: ('زُره ضمن جولة في جبل نفوسة مع نالوت وجادو. الدرجات ضيقة وغير مستوية، فلا تصعد إلى الطبقات العليا إلا حيث يُسمح بذلك.',
        'Visit on a Nafusa Mountains tour with Nalut and Jadu. The steps are narrow and uneven, so climb to upper tiers only where allowed.'),
  ),
  'garama': SiteNarrative(
    hook: ('عاصمة مملكة صحراوية تحدّت روما… وانتصرت عليها الصحراء في النهاية.',
        'The capital of a desert kingdom that stood up to Rome — and was finally defeated by the desert.'),
    story: ('كانت جرمة عاصمة الجرمنت في وادي الآجال بفزان، وقد وصفهم هيرودوت في القرن الخامس قبل الميلاد. ازدهرت المدينة بالزراعة والتجارة عبر الصحراء، وواجهت روما ثم تاجرت معها، وتراجعت المملكة حين نضبت المياه الجوفية.',
        'Garama was the capital of the Garamantes in Fezzan’s Wadi al-Ajal, a people described by Herodotus in the 5th century BC. The city flourished on farming and trans-Saharan trade, confronted Rome and later traded with it, and the kingdom declined as its groundwater ran out.'),
    see: ('أطلال المدينة الطينية القديمة، ومقابر الجرمنت وأهراماتها الصغيرة في المنطقة، ومتحف جرمة.',
        'The ruins of the old mud-brick town, the tombs and small pyramids of the Garamantes in the area, and the Germa museum.'),
    fact: ('قاد القائد الروماني كورنيليوس بالبوس حملة على الجرمنت عام 19 ق.م، ونال احتفال نصر في روما، وكان أول من ينال هذا الشرف من مواليد خارج إيطاليا.',
        'The Roman general Cornelius Balbus campaigned against the Garamantes in 19 BC and was granted a triumph in Rome — the first man born outside Italy to receive that honour.'),
    tips: ('سافر مع وكالة مرخّصة ومرشد محلي، وتحقّق من مواعيد فتح المتحف. الجدران الطينية هشّة، فلا تتسلقها.',
        'Travel with a licensed agency and a local guide, and check the museum’s opening times. The mud walls are fragile: don’t climb them.'),
  ),
  'silin': SiteNarrative(
    hook: ('بيتٌ روماني فاخر على البحر، دفنته الرمال فحفظت جدرانه وأرضياته كأنه هُجر قبل أيام.',
        'A luxurious Roman house by the sea, buried by sand that kept its walls and floors as if it had been left days ago.'),
    story: ('شُيّدت فيلا سيلين في القرن الثاني الميلادي غرب لبدة قرب الخمس، حين بنى أثرياء الولاية مساكن ساحلية للراحة. وكُشف عنها في سبعينيات القرن العشرين بحالة حفظ استثنائية.',
        'Villa Silin was built in the 2nd century AD west of Leptis, near Khoms, when the province’s wealthy built seaside homes for leisure. It was uncovered in the 1970s in an exceptional state of preservation.'),
    see: ('أرضيات فسيفساء ملونة بمشاهد من الحياة اليومية والأساطير، وجدرانًا ما زالت قائمة، وحمامات خاصة، وإطلالة مباشرة على البحر.',
        'Colourful mosaic floors with scenes of daily life and myth, walls still standing, private baths, and a view straight onto the sea.'),
    fact: ('تُعد من أهم الفيلات الرومانية في شمال أفريقيا لأن أرضياتها وجدرانها بقيت في مكانها الأصلي بدل نقلها إلى المتاحف.',
        'It is one of the most important Roman villas in North Africa because its floors and walls remain in place rather than being moved to museums.'),
    tips: ('الزيارة تحتاج غالبًا إلى ترتيب مسبق مع جهات الآثار. امشِ على الممرات المخصصة فقط، فالفسيفساء الأصلية هشّة.',
        'Visits usually need to be arranged in advance with the antiquities authority. Walk only on the marked paths: the original mosaics are fragile.'),
  ),
  'gaberoun': SiteNarrative(
    hook: ('بحيرةٌ مالحة بين كثبان عملاقة، عاش أهلها قديمًا على «دودٍ» صغير يصطادونه من مائها.',
        'A salt lake between giant dunes, whose people once lived on tiny "worms" fished from its water.'),
    story: ('قبرعون واحدة من نحو عشرين بحيرة في رملة أوباري، بقايا مسطحات مائية أكبر غطت الصحراء في عصورها الرطبة، وتغذيها المياه الجوفية. وعاش حولها شعب الدواودة على التمر وعلى روبيان الملح الدقيق، حتى انتقلوا إلى قرية حديثة.',
        'Gaberoun is one of about twenty lakes in the Ubari Sand Sea, remnants of larger waters that covered the Sahara in wetter times, fed by groundwater. The Dawada people lived around it on dates and tiny brine shrimp until they moved to a modern village.'),
    see: ('بحيرة زرقاء مالحة يحيط بها النخيل، وأطلال القرية القديمة، وكثبانًا ذهبية شاهقة تنعكس على الماء.',
        'A blue salt lake ringed by palms, the ruins of the old village, and towering golden dunes reflected in the water.'),
    fact: ('سُمّي الدواودة بهذا الاسم نسبةً إلى «الدود»، وهو روبيان الملح الصغير الذي كانوا يجمعونه من البحيرات ويصنعون منه طعامهم.',
        'The Dawada took their name from the "dud", the tiny brine shrimp they gathered from the lakes and made into food.'),
    tips: ('الوصول عبر الرمال يحتاج سيارات دفع رباعي ومرشدًا. المياه شديدة الملوحة، فاحذر على عينيك إن سبحت، ولا تترك نفايات.',
        'Reaching it across the sand needs four-wheel drives and a guide. The water is very salty, so protect your eyes if you swim, and leave no rubbish.'),
  ),
  'waw': SiteNarrative(
    hook: ('بركانٌ أسود في قلب الصحراء، في فوهته بحيرات ملونة… من أبعد الأماكن على وجه الأرض.',
        'A black volcano in the heart of the desert with coloured lakes in its crater — one of the remotest places on Earth.'),
    story: ('واو الناموس بركان خامد في جنوب فزان، تحيط به حلقة واسعة من الرماد الأسود وسط رمال فاتحة. ويعدّه الجيولوجيون حديثًا نسبيًا، نشط خلال الهولوسين، وعرفه رحالة الصحراء منذ القدم علامةً مميزة.',
        'Waw an Namus is a dormant volcano in southern Fezzan, surrounded by a wide ring of black ash amid pale sand. Geologists consider it relatively young, active during the Holocene, and desert travellers have long known it as a landmark.'),
    see: ('فوهة واسعة يتوسطها مخروط بركاني، وبحيرات صغيرة بألوان مختلفة تحيط بها نباتات خضراء، وأرضًا من الرماد الأسود.',
        'A wide crater with a volcanic cone at its centre, small lakes of different colours fringed with green plants, and ground of black ash.'),
    fact: ('اسم «واو الناموس» يعني «واحة البعوض»، نسبةً إلى الحشرات التي تتجمع حول بحيراته.',
        'The name Waw an Namus means "oasis of mosquitoes", after the insects that swarm around its lakes.'),
    tips: ('الرحلة طويلة وشاقة عبر صحراء نائية؛ لا تذهب إلا مع وكالة مرخّصة وتصاريح ومؤن كافية. احمل طاردًا للحشرات، ولا تنزل إلى البحيرات إلا بإرشاد.',
        'The trip is long and hard through remote desert: go only with a licensed agency, permits and plenty of supplies. Bring insect repellent, and don’t go down to the lakes without guidance.'),
  ),
  'medusa': SiteNarrative(
    hook: ('وجهٌ كان ينبغي أن يُخيف… فصار في لبدة حارسًا يطرد الشر.',
        'A face meant to terrify — which at Leptis became a guardian that drives evil away.'),
    story: ('في الأسطورة الإغريقية كانت ميدوسا إحدى الغورغونات، تحوّل نظرتها الناظر إلى حجر، حتى قطع البطل برسيوس رأسها. ثم صار رأسها رمزًا للحماية، فزيّن الرومان به مبانيهم، ومنها أروقة المنتدى السيفيري في لبدة.',
        'In Greek myth Medusa was one of the Gorgons, whose gaze turned people to stone, until the hero Perseus cut off her head. Her head then became a symbol of protection, and the Romans decorated buildings with it — including the arcades of the Severan Forum at Leptis.'),
    see: ('رؤوسًا رخامية لميدوسا بشعر من الأفاعي ونظرة ثابتة، منحوتة بين أقواس المنتدى السيفيري.',
        'Marble Medusa heads with snake hair and a fixed stare, carved between the arches of the Severan Forum.'),
    fact: ('في الأسطورة وضعت الإلهة أثينا رأس ميدوسا على درعها (الإيجيس)، ومن هنا انتشر الرأس رمزًا للحماية على الدروع والمباني.',
        'In myth the goddess Athena placed Medusa’s head on her aegis, which is how the head spread as a protective emblem on shields and buildings.'),
    tips: ('شاهد الرؤوس في المنتدى السيفيري بلبدة، وصوّرها في ضوء الصباح. لا تلمس المنحوتات ولا تتسلق الأقواس.',
        'See the heads in the Severan Forum at Leptis and photograph them in morning light. Don’t touch the carvings or climb the arches.'),
  ),
  'severus': SiteNarrative(
    hook: ('ابن لبدة الذي جلس على عرش روما… أول إمبراطور روماني من أصل أفريقي.',
        'The son of Leptis who took the throne of Rome — the first Roman emperor of African origin.'),
    story: ('وُلد لوكيوس سبتيموس سيفيروس في لبدة عام 145م لأسرة ذات جذور بونية، وتدرّج في المناصب حتى نودي به إمبراطورًا عام 193م. أسس السلالة السيفيرية، وحارب البارثيين، وخاض حملة في بريطانيا ومات في يورك عام 211م، وزار مسقط رأسه عام 203م فغمرها بالمباني.',
        'Lucius Septimius Severus was born at Leptis in 145 AD into a family of Punic roots and rose through the ranks until he was proclaimed emperor in 193. He founded the Severan dynasty, fought the Parthians, campaigned in Britain and died at York in 211; he visited his birthplace in 203 and filled it with buildings.'),
    see: ('إرثه في لبدة: قوس سيفيروس، والمنتدى والبازيليكا السيفيريان، والميناء الموسّع، والشارع المعمّد.',
        'His legacy at Leptis: the Arch of Severus, the Severan Forum and Basilica, the enlarged harbour and the colonnaded street.'),
    fact: ('في لوحة عائلية مرسومة له محفوظة في برلين، مُحي وجه ابنه جيتا عمدًا بعد أن قتله أخوه كاراكلا وأمر بمحو ذكراه.',
        'In a painted family portrait of him kept in Berlin, the face of his son Geta was deliberately erased after Geta’s brother Caracalla killed him and ordered his memory wiped out.'),
    tips: ('تتبّع خطاه في لبدة: ابدأ بالقوس، ثم المنتدى والبازيليكا، وانتهِ عند الميناء. خصّص يومًا كاملًا.',
        'Follow his footsteps at Leptis: start at the arch, then the forum and basilica, and finish at the harbour. Allow a full day.'),
  ),
  'zliten': SiteNarrative(
    hook: ('صيّادون ومصارعون وموسيقيون… يوم كامل في حلبة رومانية، محفوظ في أرضية بيت.',
        'Hunters, gladiators and musicians — a whole day at a Roman arena, preserved on a house floor.'),
    story: ('اكتُشفت فسيفساء زليتن عام 1913 في فيلا رومانية فاخرة تُعرف بدار بوك عميرة على الساحل قرب زليتن، شرق لبدة. ويؤرخها الباحثون بين القرنين الأول والثاني الميلاديين.',
        'The Zliten mosaic was discovered in 1913 in a luxurious Roman villa known as Dar Buc Ammera on the coast near Zliten, east of Leptis. Scholars date it to the 1st–2nd centuries AD.'),
    see: ('مشاهد صيد ومصارعة حيوانات ومصارعين، وموسيقيين يعزفون، في إطار من الزخارف الدقيقة بألوان ما زالت زاهية.',
        'Scenes of hunting, animal fights and gladiators, and musicians playing, framed by fine ornament in colours that are still bright.'),
    fact: ('من بين الموسيقيين في الفسيفساء عازف على الأرغن المائي، وهي من أوضح صور هذه الآلة الرومانية التي وصلتنا.',
        'Among the musicians is a player of the water organ, one of the clearest surviving images of this Roman instrument.'),
    tips: ('الفسيفساء معروضة في متحف السرايا الحمراء بطرابلس. تحقّق من مواعيد الفتح، واقترب لترى تفاصيل المكعبات دون استخدام الفلاش.',
        'The mosaic is shown in the Red Castle Museum in Tripoli. Check opening hours, and step close to see the cubes — without flash.'),
  ),
  'ghadames_ms': SiteNarrative(
    hook: ('في بيوت غدامس، صناديق قديمة تحفظ رسائل تجار كتبوها قبل قرون إلى تمبكتو وكانو.',
        'In the homes of Ghadames, old chests hold merchants’ letters written centuries ago to Timbuktu and Kano.'),
    story: ('احتفظت أسر غدامس وزواياها عبر القرون بمكتبات خاصة جمعها علماء المدينة وتجارها، الذين ربطتهم تجارة القوافل بتمبكتو وكانو وفاس والقاهرة.',
        'Over the centuries the families and zawiyas of Ghadames kept private libraries gathered by the town’s scholars and merchants, whose caravan trade linked them to Timbuktu, Kano, Fez and Cairo.'),
    see: ('مصاحف، وكتبًا في الفقه المالكي والحديث والنحو والفلك والحساب، ووثائق تجارية وعقودًا ورسائل.',
        'Qur’ans, works of Maliki law, hadith, grammar, astronomy and arithmetic, and commercial documents, contracts and letters.'),
    fact: ('تكشف العقود والرسائل التجارية تفاصيل دقيقة عن البضائع والأسعار والديون بين تجار غدامس وشركائهم في مدن الصحراء وما وراءها.',
        'The contracts and trade letters reveal precise details of goods, prices and debts between Ghadames merchants and their partners across and beyond the Sahara.'),
    tips: ('معظم المخطوطات ملك لأسر خاصة؛ اطلب الإذن عبر مرشد محلي، ولا تلمس الأوراق إلا بإذن وبيدين نظيفتين جافتين، ولا تستخدم الفلاش.',
        'Most manuscripts belong to private families: ask permission through a local guide, touch pages only if allowed and with clean dry hands, and don’t use flash.'),
  ),
  'apollo_cyrene': SiteNarrative(
    hook: ('إله الموسيقى يحمل قيثارته في أقدس مكان بقورينا، حيث وُلدت المدينة عند نبع.',
        'The god of music holds his lyre in Cyrene’s holiest place, where the city was born at a spring.'),
    story: ('حرم أبولو أقدم أماكن قورينا وأقدسها، أسسه المستوطنون الأوائل في القرن السابع قبل الميلاد بجوار نبع «كيري» الذي منح المدينة اسمها. بُني المعبد الأول في القرن السادس قبل الميلاد، وأُعيد بناؤه، ثم رُمّم في عهد هادريان بعد دمار عام 115م.',
        'The Sanctuary of Apollo is Cyrene’s oldest and holiest place, founded by the first settlers in the 7th century BC beside the spring of Kyre that gave the city its name. The first temple was built in the 6th century BC, later rebuilt, and restored under Hadrian after the destruction of 115 AD.'),
    see: ('تمثال أبولو حاملًا القيثارة، وهو نسخة رومانية من القرن الثاني الميلادي عن أصل هلنستي، إلى جانب أطلال معبده ونبعه في الحرم.',
        'The statue of Apollo holding a kithara, a 2nd-century AD Roman copy of a Hellenistic original, alongside the ruins of his temple and spring in the sanctuary.'),
    fact: ('اسم «قورينا» مأخوذ من «كيري»، النبع المقدس الذي قامت المدينة بجواره.',
        'The name "Cyrene" comes from Kyre, the sacred spring beside which the city was founded.'),
    tips: ('بعض تماثيل الحرم معروضة اليوم في متاحف خارج ليبيا، منها المتحف البريطاني. في الموقع، ابدأ من النبع وانزل نحو المعبد.',
        'Some of the sanctuary’s statues are now in museums abroad, including the British Museum. On site, start at the spring and walk down to the temple.'),
  ),
  'acacus_giraffes': SiteNarrative(
    hook: ('زرافاتٌ وفيلة مرسومة على صخور الصحراء… شهود عيان على صحراء كانت خضراء.',
        'Giraffes and elephants painted on desert rock — eyewitnesses to a Sahara that was once green.'),
    story: ('رسم سكان أكاكوس الأوائل بالمغرة الحيوانات الكبيرة التي عاشت حولهم حين كانت الصحراء سافانا فيها بحيرات وأشجار. وهذه الرسوم من أسباب إدراج الموقع في قائمة اليونسكو عام 1985.',
        'The early people of the Acacus painted in ochre the large animals living around them when the Sahara was a savanna with lakes and trees. These paintings are one reason the site was added to UNESCO’s list in 1985.'),
    see: ('رسومًا بالمغرة لزرافات وفيلة وبشر على جدران الملاجئ الصخرية، إلى جانب نقوش محفورة لحيوانات.',
        'Ochre paintings of giraffes, elephants and people on rock-shelter walls, alongside engraved animals.'),
    fact: ('تحتاج الزرافة إلى أشجار تأكل أوراقها وإلى ماء قريب، فوجودها في الرسوم دليلٌ مباشر على مناخ أرطب بكثير مما هو اليوم.',
        'Giraffes need trees to browse and water nearby, so their presence in the paintings is direct evidence of a far wetter climate than today’s.'),
    tips: ('لا تدخل إلا مع وكالة مرخّصة ومرشد محلي. لا تلمس الرسوم ولا تبللها ولا تستخدم الفلاش. ملاحظة: الصور المعروضة لرسوم أكاكوس عامة، إذ لم تتوفر صورة موثّقة لرسم الزرافات تحديدًا.',
        'Enter only with a licensed agency and a local guide. Don’t touch, wet or flash the paintings. Note: the photos show Acacus rock art in general, as no verified photo of the giraffe paintings was available.'),
  ),
  'acacus_chariots': SiteNarrative(
    hook: ('خيولٌ تعدو بأرجل ممدودة كأنها تطير، تجرّ عربات عبر صخور الصحراء.',
        'Horses racing with legs outstretched as if flying, pulling chariots across desert rock.'),
    story: ('في «مرحلة الحصان» نحو الألف الأول قبل الميلاد، رسم فنانو الصحراء عربات تجرها الخيول بأسلوب «العدو الطائر». ويربطها الباحثون بالجرمنت، الذين وصفهم هيرودوت يصطادون على عربات تجرها أربعة خيول.',
        'In the "Horse period", around the first millennium BC, Saharan artists painted horse-drawn chariots in a "flying gallop" style. Scholars link them to the Garamantes, whom Herodotus described hunting from four-horse chariots.'),
    see: ('عربات خفيفة تجرها الخيول، وأشكالًا بشرية بخطوط بسيطة، ضمن طبقات أحدث من رسوم الأبقار والحيوانات البرية.',
        'Light horse-drawn chariots and simply drawn human figures, in layers younger than the cattle and wild-animal paintings.'),
    fact: ('أسلوب «العدو الطائر»، بأرجل ممدودة إلى الأمام والخلف، لا يطابق حركة الحصان الحقيقية، لكنه وسيلة فنية للإيحاء بالسرعة.',
        'The "flying gallop", with legs stretched fore and aft, does not match a real horse’s movement — it is an artistic way of showing speed.'),
    tips: ('اسأل المرشد عن ملاجئ مرحلة الحصان تحديدًا. لا تلمس الرسوم ولا تبللها. ملاحظة: الصور المعروضة لرسوم أكاكوس عامة، إذ لم تتوفر صورة موثّقة لرسوم العربات.',
        'Ask your guide for Horse-period shelters specifically. Don’t touch or wet the paintings. Note: the photos show Acacus rock art in general, as no verified photo of the chariot paintings was available.'),
  ),
  'teshuinat_art': SiteNarrative(
    hook: ('قطعانٌ ورعاة ومشاهد من الحياة اليومية، مرسومة بالأحمر والأبيض قبل آلاف السنين.',
        'Herds, herders and scenes of daily life, painted in red and white thousands of years ago.'),
    story: ('تضم ملاجئ وادي تشوينات بعضًا من أغنى مجموعات فن الرعاة في الصحراء الكبرى، رسمها أهل المنطقة حين صارت تربية الأبقار أساس حياتهم.',
        'The shelters of Wadi Teshuinat hold some of the richest groups of pastoral art in the Sahara, painted when cattle herding had become the basis of local life.'),
    see: ('لوحات بالمغرة الحمراء والبيضاء لقطعان الأبقار والرعاة والبيوت والحياة اليومية على جدران الملاجئ.',
        'Red and white ochre paintings of cattle herds, herders, homes and daily life on the shelter walls.'),
    fact: ('اللون الأبيض في هذه الرسوم يأتي غالبًا من معادن طينية بيضاء، والأحمر من المغرة الغنية بأكاسيد الحديد.',
        'The white in these paintings usually comes from white clay minerals, and the red from ochre rich in iron oxides.'),
    tips: ('أفضل موسم من أكتوبر إلى مارس. لا تلمس الرسوم ولا ترشّها بالماء، ولا تستخدم الفلاش، واحمل نفاياتك معك.',
        'The best season is October to March. Don’t touch or wet the paintings, skip the flash, and carry out all your rubbish.'),
  ),
  'cyrene_sarcophagi': SiteNarrative(
    hook: ('مدينةٌ للموتى أكبر من مدينة الأحياء، تمتد آلاف المقابر على سفوح قورينا.',
        'A city of the dead bigger than the city of the living — thousands of tombs spread over the slopes of Cyrene.'),
    story: ('على مدى نحو ألف عام، من القرن السادس قبل الميلاد حتى القرن الرابع الميلادي، دفن أهل قورينا موتاهم في مقابر منحوتة في الصخر وتوابيت حجرية حول المدينة، فصارت جبانتها من أكبر جبانات العالم القديم.',
        'For about a thousand years, from the 6th century BC to the 4th century AD, the people of Cyrene buried their dead in rock-cut tombs and stone sarcophagi around the city, making its necropolis one of the largest of the ancient world.'),
    see: ('مقابر منحوتة بواجهات معمارية وأعمدة، وتوابيت حجرية متناثرة على السفوح، ورسومًا جدارية نقلها رحالة القرن التاسع عشر.',
        'Rock-cut tombs with architectural facades and columns, stone sarcophagi scattered on the slopes, and wall paintings recorded by 19th-century travellers.'),
    fact: ('تشتهر برقة بتماثيل جنائزية نصفية لنساء، بعضها بلا ملامح للوجه، ويرى كثير من الباحثين أنها تمثل إلهة مرتبطة بالعالم السفلي.',
        'Cyrenaica is known for female funerary busts, some with no facial features, which many scholars interpret as a goddess linked to the underworld.'),
    tips: ('شاهد المقابر من الطريق والممرات، ولا تدخل المقابر غير المؤمّنة، فبعضها متصدع. احترم المكان بوصفه جبانة.',
        'View the tombs from the road and paths, and don’t enter unsecured tombs: some are cracked. Respect the place as a cemetery.'),
  ),
  'ghirza_goods': SiteNarrative(
    hook: ('ما تركه مزارعو الصحراء مع موتاهم يحكي كيف عاشوا وكيف ودّعوا أحبّتهم.',
        'What desert farmers left with their dead tells how they lived and how they said farewell.'),
    story: ('تكشف أضرحة غيرزة ونقوشها ومذابح القرابين فيها، مع ما عُثر عليه داخلها من فخار ومصابيح وأدوات، عن طقوس الدفن عند المزارعين الليبيين في شبه صحراء طرابلس بين القرنين الثالث والخامس الميلاديين.',
        'Ghirza’s mausolea, their carved reliefs and offering altars, and the pottery, lamps and tools found in them reveal the funeral rites of Libyan farmers in the Tripolitanian pre-desert between the 3rd and 5th centuries AD.'),
    see: ('أضرحة المقبرتين الشمالية والجنوبية، ونقوشًا بارزة لمشاهد الحياة اليومية، ومذابح لتقديم القرابين للموتى.',
        'The tombs of the northern and southern necropolises, reliefs of daily life, and altars for offerings to the dead.'),
    fact: ('تجمع أضرحة غيرزة بين الطراز المعماري الروماني ومشاهد الحياة الليبية المحلية، فتقدم صورة نادرة لمجتمع ريفي في أطراف الإمبراطورية.',
        'Ghirza’s tombs combine Roman architectural style with scenes of local Libyan life, offering a rare picture of a rural community on the edge of the empire.'),
    tips: ('الموقع بعيد ومعزول؛ اذهب مع مرشد محلي وسيارة دفع رباعي ومؤن كافية. لا تلمس النقوش ولا تأخذ أي شيء من الموقع.',
        'The site is remote: go with a local guide, a four-wheel drive and enough supplies. Don’t touch the reliefs or take anything from the site.'),
  ),
};
