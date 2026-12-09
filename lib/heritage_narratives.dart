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
};
