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
};
