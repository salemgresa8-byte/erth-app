part of 'main.dart';

// ─────────────────────────── "رحلة اكتشاف" Discovery flows ──────────────────
// Story-style question flows. Two kinds of questions:
//  • curiosity (answer == null): no wrong answer; each option (in the fixed
//    order art / mystery / life / engineer) adds to the explorer profile.
//  • guess (answer = index): one right option.
// Every answer reveals an instant reaction (fact / surprise / story / tip),
// and the flow ends with a "discovery file".

enum RevealKind { fact, surprise, story, tip }

enum ExplorerTrait { art, mystery, life, engineer }

class DiscoveryQ {
  final String qAr, qEn;
  final List<(String, String)> options; // (ar, en)
  final int? answer;
  final RevealKind kind;
  final String revealAr, revealEn;
  final String noteAr, noteEn; // one line for the discovery file
  const DiscoveryQ({
    required this.qAr,
    required this.qEn,
    required this.options,
    this.answer,
    required this.kind,
    required this.revealAr,
    required this.revealEn,
    required this.noteAr,
    required this.noteEn,
  });
}

class DiscoveryFlow {
  final String id, titleAr, titleEn, introAr, introEn;
  final IconData icon;
  final List<DiscoveryQ> questions;
  const DiscoveryFlow({
    required this.id,
    required this.titleAr,
    required this.titleEn,
    required this.introAr,
    required this.introEn,
    required this.icon,
    required this.questions,
  });
}

const kExplorerTypes = <ExplorerTrait, (String, String, String, String)>{
  ExplorerTrait.art: (
    "عين الفنان",
    "The Artist's Eye",
    "ترى الجمال قبل كل شيء: الخطوط والزخارف وأثر يد الصانع.",
    "You see beauty first: lines, ornament and the maker's hand."
  ),
  ExplorerTrait.mystery: (
    "المحقّق الأثري",
    "The Heritage Detective",
    "يشدّك اللغز: من؟ ولماذا؟ وماذا تخفي الحجارة؟",
    "Mysteries pull you in: who, why, and what the stones are hiding."
  ),
  ExplorerTrait.life: (
    "راوي الحياة اليومية",
    "The Storyteller of Daily Life",
    "تبحث عن الناس خلف الأثر: طعامهم وأسواقهم وبيوتهم.",
    "You look for the people behind the past: their food, markets and homes."
  ),
  ExplorerTrait.engineer: (
    "المهندس القديم",
    "The Ancient Engineer",
    "تسأل دائمًا: كيف بُني هذا؟ وبأي أداة؟ ولماذا صمد؟",
    "You always ask: how was it built, with what tools, and why did it last?"
  ),
};

const kDiscoveryFlows = <DiscoveryFlow>[
  DiscoveryFlow(
    id: 'medusa',
    titleAr: "وجه ميدوسا في لبدة الكبرى",
    titleEn: "The Face of Medusa at Leptis Magna",
    introAr: "اثنا عشر سؤالًا تقودك من وجهٍ منحوت إلى قصة إمبراطور ومدينة دفنتها الرمال.",
    introEn: "Twelve questions that lead from a carved face to an emperor and a city buried by sand.",
    icon: Icons.face_retouching_natural,
    questions: [
      DiscoveryQ(
        qAr: "تقف أمام وجه ميدوسا المنحوت في سوق سيفيروس. ما أول ما يلفت نظرك؟",
        qEn: "You stand before the carved face of Medusa in the Severan Forum. What catches your eye first?",
        options: [
          ("تموّجات الشعر والأفاعي المنحوتة بدقة", "The finely carved waves of hair and snakes"),
          ("نظرتها الغامضة: لماذا وُضعت هنا؟", "Her mysterious stare: why is she here?"),
          ("الناس الذين مرّوا تحتها كل يوم قبل ألفي عام", "The people who walked beneath her every day 2,000 years ago"),
          ("كيف رُفع هذا الحجر الثقيل وثُبّت بين الأقواس", "How this heavy stone was lifted and fixed between the arches"),
        ],
        kind: RevealKind.story,
        revealAr: "في الأسطورة كانت نظرة ميدوسا تحوّل الناظر إلى حجر. أما الرومان فعلّقوا وجهها على مبانيهم لسببٍ معاكس: ليحميهم. صار وجه الخوف حارسًا للمدينة.",
        revealEn: "In myth, Medusa's gaze turned onlookers to stone. The Romans hung her face on their buildings for the opposite reason: protection. The face of fear became the city's guardian.",
        noteAr: "وجه ميدوسا كان حارسًا لا وحشًا.",
        noteEn: "Medusa's face was a guardian, not a monster.",
      ),
      DiscoveryQ(
        qAr: "من الإمبراطور الذي وُلد في لبدة ثم جمّلها بهذا السوق؟",
        qEn: "Which emperor was born in Leptis and later adorned it with this forum?",
        options: [
          ("يوليوس قيصر", "Julius Caesar"),
          ("سيبتيموس سيفيروس", "Septimius Severus"),
          ("نيرون", "Nero"),
        ],
        answer: 1,
        kind: RevealKind.fact,
        revealAr: "وُلد سيبتيموس سيفيروس في لبدة عام 145م، وحكم روما من 193 إلى 211م. وحين صار إمبراطورًا أغدق على مدينته: سوقًا وبازيليكا ومرفأً موسّعًا وقوس نصر.",
        revealEn: "Septimius Severus was born in Leptis in 145 AD and ruled Rome from 193 to 211. As emperor he lavished his hometown with a forum, a basilica, an enlarged harbour and a triumphal arch.",
        noteAr: "سيفيروس: ابن لبدة وإمبراطور روما.",
        noteEn: "Severus: son of Leptis, emperor of Rome.",
      ),
      DiscoveryQ(
        qAr: "لماذا نحت الرومان وجه ميدوسا على مبانيهم؟",
        qEn: "Why did the Romans carve Medusa's face on their buildings?",
        options: [
          ("لدرء الشر والحسد عن المكان", "To ward off evil and envy"),
          ("لتكريم ملكةٍ محلية", "To honour a local queen"),
          ("علامةً على متجرٍ يبيع الأفاعي", "As a sign for a snake shop"),
        ],
        answer: 0,
        kind: RevealKind.surprise,
        revealAr: "كان وجه الغورغون رمزًا واقيًا يُعتقد أنه يردّ الشر، لذلك ظهر على الدروع والفسيفساء والمباني في أنحاء العالم الروماني.",
        revealEn: "The Gorgon's face was a protective charm believed to repel evil, so it appeared on shields, mosaics and buildings across the Roman world.",
        noteAr: "الغورغون تميمةٌ تحمي المكان.",
        noteEn: "The Gorgon was a protective charm.",
      ),
      DiscoveryQ(
        qAr: "لو عشت في لبدة يوم افتتاح السوق، أين كنت ستقضي يومك؟",
        qEn: "If you lived in Leptis on the forum's opening day, where would you spend it?",
        options: [
          ("أراقب النحّاتين وهم يضعون اللمسات الأخيرة", "Watching sculptors add the final touches"),
          ("أقرأ النقوش لأعرف من موّل هذا البناء", "Reading inscriptions to learn who paid for it"),
          ("بين الباعة والمتسوقين في الساحة", "Among the traders and shoppers in the square"),
          ("في الميناء أراقب السفن وهي تُفرغ الرخام", "At the harbour, watching ships unload marble"),
        ],
        kind: RevealKind.fact,
        revealAr: "جاءت أعمدة السوق عبر البحر من بلادٍ بعيدة: رخام مُعرّق أخضر من بلاد اليونان، وغرانيت أحمر من مصر. ووسّع سيفيروس ميناء لبدة ليستوعب هذه التجارة.",
        revealEn: "The forum's columns came by sea from afar: green veined marble from Greece and red granite from Egypt. Severus enlarged the harbour of Leptis to handle the trade.",
        noteAr: "أعمدة السوق عبرت البحر من اليونان ومصر.",
        noteEn: "The forum's columns crossed the sea from Greece and Egypt.",
      ),
      DiscoveryQ(
        qAr: "متى بدأت لبدة مدينةً؟",
        qEn: "When did Leptis begin as a city?",
        options: [
          ("أسسها الفينيقيون قبل الرومان بقرون", "Phoenicians founded it centuries before Rome"),
          ("بناها الرومان من الصفر", "The Romans built it from scratch"),
          ("أسسها العثمانيون", "The Ottomans founded it"),
        ],
        answer: 0,
        kind: RevealKind.fact,
        revealAr: "أسس الفينيقيون لبدة مرفأً تجاريًا نحو القرن السابع قبل الميلاد، ونمت في فلك قرطاج قبل أن تصبح من أغنى مدن أفريقيا الرومانية.",
        revealEn: "Phoenicians founded Leptis as a trading port around the 7th century BC. It grew in Carthage's orbit before becoming one of the richest cities of Roman Africa.",
        noteAr: "لبدة فينيقية الأصل، رومانية المجد.",
        noteEn: "Leptis: Phoenician roots, Roman glory.",
      ),
      DiscoveryQ(
        qAr: "على مسرح لبدة نقش إهداءٍ بلغتين. ما هما؟",
        qEn: "The theatre of Leptis has a dedication in two languages. Which ones?",
        options: [
          ("اللاتينية والبونية", "Latin and Punic"),
          ("اليونانية والعربية", "Greek and Arabic"),
          ("اللاتينية والهيروغليفية", "Latin and hieroglyphs"),
        ],
        answer: 0,
        kind: RevealKind.surprise,
        revealAr: "شيّد المسرحَ أحدُ أعيان المدينة، أنوبال تابابيوس روفوس، نحو عام 1م، وكتب إهداءه باللاتينية والبونية معًا؛ مدينةٌ عاشت بثقافتين في آنٍ واحد.",
        revealEn: "A local notable, Annobal Tapapius Rufus, built the theatre around 1 AD and wrote its dedication in both Latin and Punic: a city living in two cultures at once.",
        noteAr: "مسرح لبدة يتكلم اللاتينية والبونية.",
        noteEn: "The theatre speaks Latin and Punic.",
      ),
      DiscoveryQ(
        qAr: "وجدت قطعة رخامٍ مكسورة على الأرض. ماذا تفعل؟",
        qEn: "You find a broken piece of marble on the ground. What do you do?",
        options: [
          ("ألتقط لها صورة وأتأمل زخرفتها", "Photograph it and study its carving"),
          ("أحاول تخمين المبنى الذي سقطت منه", "Guess which building it fell from"),
          ("أتخيّل آخر من لمسها", "Imagine who last touched it"),
          ("أتفحص كيف كانت تُثبَّت في مكانها", "Work out how it was once fixed in place"),
        ],
        kind: RevealKind.tip,
        revealAr: "أيًّا كان اختيارك: لا تحرّكها. موضع القطعة معلومةٌ علمية بحد ذاتها، ونقلها ولو أمتارًا قد يمحو دليلًا يحتاجه الأثريون.",
        revealEn: "Whatever you chose: don't move it. Where a fragment lies is evidence in itself, and moving it even a few metres can erase what archaeologists need.",
        noteAr: "موضع القطعة دليل؛ لا تحرّكها.",
        noteEn: "A fragment's position is evidence; leave it.",
      ),
      DiscoveryQ(
        qAr: "ما الذي دفن لبدة وحفظها قرونًا؟",
        qEn: "What buried Leptis and preserved it for centuries?",
        options: [
          ("الرمال الزاحفة", "Drifting sand"),
          ("حممٌ بركانية", "Volcanic lava"),
          ("مياه البحر", "Sea water"),
        ],
        answer: 0,
        kind: RevealKind.fact,
        revealAr: "بعد تراجع المدينة غطّتها الكثبان تدريجيًا، فحمتها من النهب وتقلبات الجو حتى كشفتها حفرياتٌ واسعة في القرن العشرين.",
        revealEn: "After the city declined, dunes slowly covered it, shielding it from looting and weather until large excavations uncovered it in the 20th century.",
        noteAr: "الرمال دفنت لبدة وحفظتها.",
        noteEn: "Sand buried Leptis and saved it.",
      ),
      DiscoveryQ(
        qAr: "ماذا يعني أن لبدة مُدرجة في قائمة اليونسكو للتراث العالمي؟",
        qEn: "What does it mean that Leptis is on UNESCO's World Heritage List?",
        options: [
          ("أن لها قيمة استثنائية للبشرية كلها", "It has outstanding value for all humanity"),
          ("أنها ملكٌ لمنظمة اليونسكو", "UNESCO owns it"),
          ("أنها مغلقة أمام الزوار", "It is closed to visitors"),
        ],
        answer: 0,
        kind: RevealKind.surprise,
        revealAr: "أُدرجت لبدة الكبرى عام 1982، ثم وُضعت عام 2016 على قائمة التراث المهدد بالخطر مع مواقع ليبية أخرى. الإدراج تكليفٌ بالحماية، لا ملكية.",
        revealEn: "Leptis Magna was listed in 1982 and, in 2016, placed on the List of World Heritage in Danger with other Libyan sites. Listing is a duty to protect, not ownership.",
        noteAr: "يونسكو منذ 1982، ومهددة منذ 2016.",
        noteEn: "UNESCO since 1982; 'in danger' since 2016.",
      ),
      DiscoveryQ(
        qAr: "أي سؤال كنت ستطرحه على سيفيروس لو قابلته؟",
        qEn: "What would you ask Severus if you met him?",
        options: [
          ("من صمّم هذه الوجوه المنحوتة؟", "Who designed these carved faces?"),
          ("هل كنت تخشى الخيانة في قصرك؟", "Did you fear betrayal in your palace?"),
          ("ماذا كنت تأكل في طفولتك في لبدة؟", "What did you eat as a child in Leptis?"),
          ("كيف موّلت كل هذا البناء؟", "How did you pay for all this building?"),
        ],
        kind: RevealKind.story,
        revealAr: "مات سيفيروس في يورك ببريطانيا عام 211م أثناء حملةٍ عسكرية، بعيدًا عن مدينته. ويروي المؤرخ ديو كاسيوس أنه أوصى ابنيه: «تصالحا، وأغنيا الجنود، ولا تباليا بالآخرين».",
        revealEn: "Severus died in York, Britain, in 211 AD while on campaign, far from home. The historian Cassius Dio reports his advice to his sons: \"Be harmonious, enrich the soldiers, and scorn all others.\"",
        noteAr: "ابن لبدة مات في بريطانيا.",
        noteEn: "The son of Leptis died in Britain.",
      ),
      DiscoveryQ(
        qAr: "بُني قوس سيفيروس في لبدة بمناسبة…",
        qEn: "The Arch of Severus in Leptis was built for…",
        options: [
          ("زيارة الإمبراطور لمدينته نحو عام 203م", "The emperor's visit home around 203 AD"),
          ("انتصارٍ على الفرس في البحر", "A naval victory over Persia"),
          ("ذكرى تأسيس المدينة", "The city's founding anniversary"),
        ],
        answer: 0,
        kind: RevealKind.fact,
        revealAr: "يقف القوس عند تقاطع الشارعين الرئيسيين، وتصوّر نقوشه موكب النصر والأسرة الإمبراطورية. وقد أُعيد تركيبه من قطعه المتساقطة في القرن العشرين.",
        revealEn: "The arch stands where the two main streets cross; its reliefs show a triumphal procession and the imperial family. It was reassembled from its fallen blocks in the 20th century.",
        noteAr: "القوس أُعيد تركيبه حجرًا حجرًا.",
        noteEn: "The arch was rebuilt block by block.",
      ),
      DiscoveryQ(
        qAr: "بعد هذه الرحلة، ما الذي ستحرص عليه حين تزور لبدة؟",
        qEn: "After this journey, what will you make sure to do when you visit Leptis?",
        options: [
          ("أزورها في ضوء الصباح لأرى تفاصيل النحت", "Go in morning light to see the carving"),
          ("أبحث عن النقوش البونية بنفسي", "Hunt for the Punic inscriptions myself"),
          ("أتجول في السوق القديم كأني من أهله", "Walk the old market like a local"),
          ("أقف في المسرح وأختبر صوتياته", "Stand in the theatre and test its acoustics"),
        ],
        kind: RevealKind.tip,
        revealAr: "نصيحة زيارة: اذهب باكرًا قبل الحر، واحمل ماءً وقبعة، والتزم بالممرات، ولا تتسلق الأعمدة. خطاك وحدها ما يجب أن تتركه هناك.",
        revealEn: "Visiting tip: go early before the heat, bring water and a hat, stay on the paths and never climb the columns. Leave only footsteps.",
        noteAr: "زُر باكرًا، والتزم بالممرات.",
        noteEn: "Go early; stay on the paths.",
      ),
    ],
  ),
  DiscoveryFlow(
    id: 'acacus',
    titleAr: "رسائل أكاكوس الصخرية",
    titleEn: "The Rock Messages of the Acacus",
    introAr: "اثنا عشر سؤالًا عن صحراءٍ كانت خضراء، وفنانين تركوا لنا ألبوم صورٍ عمره آلاف السنين.",
    introEn: "Twelve questions about a desert that was once green, and artists who left us a photo album thousands of years old.",
    icon: Icons.landscape_outlined,
    questions: [
      DiscoveryQ(
        qAr: "على صخرةٍ في جبال أكاكوس ترى زرافةً مرسومة وسط الصحراء. ما أول ما يخطر لك؟",
        qEn: "On a rock in the Acacus mountains you see a giraffe drawn in the middle of the desert. What's your first thought?",
        options: [
          ("دقة الخطوط ورشاقة الرسم", "The precision and grace of the lines"),
          ("زرافة هنا؟ ما الذي تغيّر؟", "A giraffe here? What changed?"),
          ("من رسمها؟ وكيف كان يعيش؟", "Who drew it, and how did they live?"),
          ("بأي أداةٍ حُفرت هذه الخطوط في الصخر؟", "What tool cut these lines into stone?"),
        ],
        kind: RevealKind.surprise,
        revealAr: "قبل آلاف السنين كانت الصحراء الكبرى خضراء، فيها بحيرات وأنهار، وتجوبها الزرافات والفيلة. هذه الرسوم شاهد العيان الوحيد على ذلك العالم.",
        revealEn: "Thousands of years ago the Sahara was green, with lakes and rivers, roamed by giraffes and elephants. These drawings are eyewitnesses to that lost world.",
        noteAr: "الصحراء الكبرى كانت خضراء يومًا.",
        noteEn: "The Sahara was once green.",
      ),
      DiscoveryQ(
        qAr: "كم يمتد عمر فن أكاكوس الصخري تقريبًا؟",
        qEn: "Roughly how long does the Acacus rock art span?",
        options: [
          ("أكثر من عشرة آلاف عام", "More than ten thousand years"),
          ("نحو خمسمئة عام", "About five hundred years"),
          ("رُسم في العصر العثماني", "It was painted in Ottoman times"),
        ],
        answer: 0,
        kind: RevealKind.fact,
        revealAr: "تمتد الرسوم والنقوش من نحو 12 ألف سنة قبل الميلاد حتى القرن الأول الميلادي، فهي أرشيفٌ مصوّر لتحولات المناخ وحياة الإنسان. أُدرجت في قائمة اليونسكو عام 1985.",
        revealEn: "The art runs from about 12,000 BC to the 1st century AD, a picture archive of climate change and human life. It was inscribed on UNESCO's list in 1985.",
        noteAr: "أرشيف مصوّر يمتد عشرة آلاف عام.",
        noteEn: "A ten-thousand-year picture archive.",
      ),
      DiscoveryQ(
        qAr: "تتبدل الحيوانات المرسومة عبر العصور. ما الترتيب الأقرب؟",
        qEn: "The animals in the art change over time. Which order is closest?",
        options: [
          ("حيوانات برية ← أبقار ← خيول ← جِمال", "Wild animals → cattle → horses → camels"),
          ("جِمال ← خيول ← فيلة", "Camels → horses → elephants"),
          ("لا ترتيب؛ رُسمت كلها معًا", "No order; all drawn together"),
        ],
        answer: 0,
        kind: RevealKind.fact,
        revealAr: "يقسّم الباحثون الفن إلى مراحل: الحيوانات البرية، ثم الرعاة والأبقار، ثم الخيول والعربات، وأخيرًا الجمل. كلما جفّت الأرض تغيّرت الحيوانات المرسومة.",
        revealEn: "Researchers divide the art into phases: wild fauna, then herders and cattle, then horses and chariots, and finally the camel. As the land dried, the animals changed.",
        noteAr: "من الفيل إلى الجمل: قصة الجفاف.",
        noteEn: "From elephant to camel: a story of drying.",
      ),
      DiscoveryQ(
        qAr: "تخيّل نفسك فنانًا في أكاكوس قبل سبعة آلاف عام. ماذا سترسم؟",
        qEn: "Imagine you're an artist in the Acacus 7,000 years ago. What would you paint?",
        options: [
          ("مشهد صيدٍ مليئًا بالحركة", "A hunt full of movement"),
          ("رموزًا لا يفهمها إلا أهل قبيلتي", "Symbols only my clan understands"),
          ("قطيعي وأسرتي وحياتنا اليومية", "My herd, my family, our daily life"),
          ("خريطةً لمصادر الماء", "A map of the water sources"),
        ],
        kind: RevealKind.story,
        revealAr: "كثيرٌ من مشاهد مرحلة الرعاة يصوّر الحياة اليومية: حلب الأبقار والرقص والبيوت المؤقتة. إنها أشبه بألبوم عائلي عمره آلاف السنين.",
        revealEn: "Many herder-period scenes show daily life: milking cattle, dancing, temporary homes. It's like a family album thousands of years old.",
        noteAr: "الرسوم ألبوم عائلي قديم.",
        noteEn: "The paintings are an ancient family album.",
      ),
      DiscoveryQ(
        qAr: "من أين جاءت الألوان الحمراء والصفراء في الرسوم؟",
        qEn: "Where did the red and yellow colours come from?",
        options: [
          ("من المغرة: تراب غني بأكاسيد الحديد", "Ochre: earth rich in iron oxides"),
          ("من عصير التوت", "Berry juice"),
          ("من طلاءٍ مستورد من روما", "Paint imported from Rome"),
        ],
        answer: 0,
        kind: RevealKind.fact,
        revealAr: "طُحنت المغرة ومُزجت بمواد رابطة يرجّح بعض الباحثين أنها شملت دهونًا حيوانية أو حليبًا. لهذا صمدت الألوان آلاف السنين في الملاجئ الصخرية.",
        revealEn: "Ochre was ground and mixed with binders that some researchers think included animal fat or milk. That's why the colours survived millennia in rock shelters.",
        noteAr: "الأحمر القديم: مغرة وأكاسيد حديد.",
        noteEn: "Ancient red: ochre and iron oxides.",
      ),
      DiscoveryQ(
        qAr: "ماذا اكتُشف عام 1958 في ملجأ وان موهوجاج بأكاكوس؟",
        qEn: "What was found in 1958 in the Uan Muhuggiag shelter in the Acacus?",
        options: [
          ("مومياء طفلٍ عمرها نحو 5500 عام", "A child mummy about 5,500 years old"),
          ("كنز ذهبي روماني", "A Roman gold hoard"),
          ("مخطوطة عربية", "An Arabic manuscript"),
        ],
        answer: 0,
        kind: RevealKind.surprise,
        revealAr: "عثر الباحث الإيطالي فابريتسيو موري على مومياء طفلٍ لُفّت بعناية في جلد حيوان. اكتشافٌ يطرح أسئلةً جديدة عن جذور التحنيط في أفريقيا خارج مصر.",
        revealEn: "Italian researcher Fabrizio Mori found a child's mummy carefully wrapped in animal skin, a discovery that raises new questions about the roots of mummification in Africa beyond Egypt.",
        noteAr: "مومياء أكاكوس: تحنيط خارج مصر.",
        noteEn: "The Acacus mummy: embalming beyond Egypt.",
      ),
      DiscoveryQ(
        qAr: "ترى شخصًا يرشّ الماء على رسمٍ صخري ليصوّره بألوانٍ أوضح. ماذا تفعل؟",
        qEn: "You see someone splashing water on a painting to photograph brighter colours. What do you do?",
        options: [
          ("أشرح له أن الصورة لا تستحق خسارة الرسم", "Explain that a photo isn't worth losing the art"),
          ("أسأله: هل تعرف ماذا يفعل الماء بالصبغة؟", "Ask: do you know what water does to pigment?"),
          ("أُبلغ المرشد المحلي فورًا", "Tell the local guide right away"),
          ("أقترح عليه ضبط إعدادات الكاميرا بدلًا من ذلك", "Suggest adjusting the camera settings instead"),
        ],
        kind: RevealKind.tip,
        revealAr: "رشّ الماء من أخطر ما يهدد رسوم أكاكوس: يذيب الأصباغ تدريجيًا ويترك أملاحًا وبقعًا. كل الخيارات صحيحة، والأهم ألا يتكرر الفعل أبدًا.",
        revealEn: "Splashing water is one of the worst threats to Acacus art: it slowly dissolves pigment and leaves salts and stains. Every option is right; what matters is that it never happens again.",
        noteAr: "الماء يذيب الأصباغ؛ لا ترشّ الرسوم.",
        noteEn: "Water dissolves pigment; never wet the art.",
      ),
      DiscoveryQ(
        qAr: "جبال أكاكوس قريبة من أي مدينة ليبية؟",
        qEn: "The Acacus mountains are close to which Libyan town?",
        options: [
          ("غات في الجنوب الغربي", "Ghat, in the southwest"),
          ("بنغازي", "Benghazi"),
          ("طرابلس", "Tripoli"),
        ],
        answer: 0,
        kind: RevealKind.fact,
        revealAr: "تقع جبال أكاكوس قرب غات على الحدود مع الجزائر، وتتصل بسلسلة طاسيلي ناجر. الوصول إليها رحلةٌ صحراوية تحتاج مرشدًا محليًا.",
        revealEn: "The Acacus lies near Ghat on the Algerian border and continues into the Tassili n'Ajjer range. Reaching it is a desert trip that needs a local guide.",
        noteAr: "أكاكوس قرب غات، جارة طاسيلي.",
        noteEn: "The Acacus: near Ghat, neighbour of Tassili.",
      ),
      DiscoveryQ(
        qAr: "كيف صمدت الرسوم آلاف السنين؟",
        qEn: "How did the paintings survive for thousands of years?",
        options: [
          ("الجفاف، وحواف صخرية تظلّلها", "Dry climate and sheltering rock overhangs"),
          ("طلاها الرومان بالشمع", "The Romans coated them in wax"),
          ("كانت مغمورة تحت الماء", "They were underwater"),
        ],
        answer: 0,
        kind: RevealKind.fact,
        revealAr: "تحجب الملاجئ الصخرية المطر والشمس المباشرة، والجفاف يبطئ التفاعلات الكيميائية. لكن الرياح المحمّلة بالرمل تنحت الصخر ببطءٍ كل يوم.",
        revealEn: "Rock shelters block rain and direct sun, and dryness slows chemical decay. But sand-laden wind still erodes the rock a little every day.",
        noteAr: "الظل والجفاف حفظا الألوان.",
        noteEn: "Shade and dryness kept the colours.",
      ),
      DiscoveryQ(
        qAr: "أي رسمٍ كنت تتمنى أن تعثر عليه بنفسك؟",
        qEn: "Which painting would you most like to discover yourself?",
        options: [
          ("مشهد رقصٍ بألوانٍ زاهية", "A brightly coloured dance scene"),
          ("شخصيات «الرؤوس المستديرة» الغامضة", "The mysterious 'Round Head' figures"),
          ("أسرةٌ مجتمعة حول النار", "A family gathered around a fire"),
          ("عربةٌ تجرّها الخيول", "A horse-drawn chariot"),
        ],
        kind: RevealKind.story,
        revealAr: "رسوم «الرؤوس المستديرة» من أكثر مراحل فن الصحراء غموضًا: أجسادٌ طافية ورؤوس بلا ملامح، ولا يزال الباحثون يتجادلون في معناها: طقوس؟ أحلام؟ أقنعة؟",
        revealEn: "The 'Round Head' paintings are among the most mysterious in Saharan art: floating bodies and featureless heads. Researchers still debate them: rituals, dreams, masks?",
        noteAr: "الرؤوس المستديرة لغزٌ لم يُحلّ.",
        noteEn: "The Round Heads remain unsolved.",
      ),
      DiscoveryQ(
        qAr: "من يحمي أكاكوس اليوم في الميدان؟",
        qEn: "Who protects the Acacus on the ground today?",
        options: [
          ("أهالي المنطقة والمرشدون المحليون مع جهات الآثار", "Local communities and guides with the antiquities authority"),
          ("لا أحد", "No one"),
          ("شركةٌ أجنبية فقط", "Only a foreign company"),
        ],
        answer: 0,
        kind: RevealKind.surprise,
        revealAr: "معرفة الطوارق بالدروب والملاجئ هي خط الحماية الأول. وقد تعرّضت بعض اللوحات للتخريب بالطلاء عام 2009، فصارت التوعية جزءًا أساسيًا من الحماية.",
        revealEn: "Tuareg knowledge of the trails and shelters is the first line of defence. Some paintings were defaced with spray paint in 2009, making awareness a core part of protection.",
        noteAr: "الأهالي هم الحارس الأول.",
        noteEn: "Local people are the first guardians.",
      ),
      DiscoveryQ(
        qAr: "ما الذي ستأخذه معك من رحلة أكاكوس؟",
        qEn: "What will you bring home from an Acacus trip?",
        options: [
          ("صورًا من دون فلاش", "Photos taken without flash"),
          ("أسئلةً جديدة أبحث عن أجوبتها", "New questions to research"),
          ("حكايات المرشدين", "The guides' stories"),
          ("ملاحظاتٍ عن الصخور والتضاريس", "Notes on the rocks and terrain"),
        ],
        kind: RevealKind.tip,
        revealAr: "نصيحة زيارة: أفضل الأشهر من أكتوبر إلى مارس. لا تلمس الرسوم ولا تبللها، ولا تستخدم الفلاش، واحمل نفاياتك معك.",
        revealEn: "Visiting tip: the best months are October to March. Don't touch or wet the paintings, skip the flash, and carry out all your rubbish.",
        noteAr: "زُر بين أكتوبر ومارس، وبلا فلاش.",
        noteEn: "Visit October–March; no flash.",
      ),
    ],
  ),
];

// ── Entry card (Home) ──

class DiscoveryEntryCard extends StatelessWidget {
  final AppState state;
  const DiscoveryEntryCard({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final s = state;
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(18),
      decoration: cardDeco(radius: 24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(Icons.explore_outlined, color: inkGold),
          const SizedBox(width: 8),
          Expanded(
              child: Text(s.t('رحلة اكتشاف', 'Discovery journey'),
                  style: titleStyle(19))),
        ]),
        const SizedBox(height: 6),
        Text(
            s.t('أسئلة قصصية بلا ملل: أجب، واكتشف حقيقةً أو مفاجأة بعد كل إجابة، واخرج بملف اكتشافك.',
                'Story questions: answer, get a fact or surprise after each one, and finish with your discovery file.'),
            style: captionStyle(13.5)),
        const SizedBox(height: 12),
        for (final f in kDiscoveryFlows)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: TapScale(
              onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(
                  fullscreenDialog: true,
                  builder: (_) => DiscoveryScreen(state: s, flow: f))),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: kGold.withValues(alpha: 0.45)),
                  color: kGold.withValues(alpha: 0.07),
                ),
                child: Row(children: [
                  Icon(f.icon, color: inkGold),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(s.t(f.titleAr, f.titleEn), style: titleStyle(15.5)),
                      Text(
                          s
                              .t('{n} سؤالًا', '{n} questions')
                              .replaceAll('{n}', '${f.questions.length}'),
                          style: captionStyle(12)),
                    ]),
                  ),
                  Icon(
                      s.ar ? Icons.chevron_left_rounded : Icons.chevron_right_rounded,
                      color: inkGold),
                ]),
              ),
            ),
          ),
      ]),
    );
  }
}

// ── Flow screen ──

class DiscoveryScreen extends StatefulWidget {
  final AppState state;
  final DiscoveryFlow flow;
  const DiscoveryScreen({super.key, required this.state, required this.flow});

  @override
  State<DiscoveryScreen> createState() => _DiscoveryScreenState();
}

class _DiscoveryScreenState extends State<DiscoveryScreen> {
  int _q = 0;
  int? _picked;
  int _correct = 0;
  final Map<ExplorerTrait, int> _traits = {};
  bool _done = false;

  AppState get s => widget.state;
  List<DiscoveryQ> get qs => widget.flow.questions;
  int get _guessCount => qs.where((q) => q.answer != null).length;

  void _pick(int i) {
    if (_picked != null) return;
    final q = qs[_q];
    setState(() {
      _picked = i;
      if (q.answer == null) {
        final t = ExplorerTrait.values[i % ExplorerTrait.values.length];
        _traits[t] = (_traits[t] ?? 0) + 1;
      } else if (q.answer == i) {
        _correct++;
      }
    });
  }

  void _next() {
    setState(() {
      if (_q + 1 < qs.length) {
        _q++;
        _picked = null;
      } else {
        _done = true;
      }
    });
  }

  void _restart() => setState(() {
        _q = 0;
        _picked = null;
        _correct = 0;
        _traits.clear();
        _done = false;
      });

  ExplorerTrait get _topTrait {
    var best = ExplorerTrait.mystery;
    var n = -1;
    for (final t in ExplorerTrait.values) {
      final c = _traits[t] ?? 0;
      if (c > n) {
        best = t;
        n = c;
      }
    }
    return best;
  }

  @override
  Widget build(BuildContext context) {
    final f = widget.flow;
    final progress = _done ? 1.0 : (_q + (_picked == null ? 0 : 1)) / qs.length;
    return Scaffold(
      backgroundColor: Pal.of(context).bg,
      appBar: AppBar(
        title: Text(s.t(f.titleAr, f.titleEn),
            maxLines: 1, overflow: TextOverflow.ellipsis, style: titleStyle(17)),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(6),
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: progress),
            duration: const Duration(milliseconds: 350),
            builder: (_, v, __) => LinearProgressIndicator(
              value: v,
              minHeight: 6,
              color: kGold,
              backgroundColor: kGold.withValues(alpha: 0.15),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: _done
                  ? _result(key: const ValueKey('result'))
                  : _question(key: ValueKey(_q)),
            ),
          ),
        ),
      ),
    );
  }

  Widget _question({Key? key}) {
    final q = qs[_q];
    final answered = _picked != null;
    return ListView(key: key, padding: const EdgeInsets.all(20), children: [
      Text(
          s
              .t('السؤال {i} من {n}', 'Question {i} of {n}')
              .replaceAll('{i}', '${_q + 1}')
              .replaceAll('{n}', '${qs.length}'),
          style: captionStyle(13).copyWith(color: inkGold)),
      const SizedBox(height: 8),
      Text(s.t(q.qAr, q.qEn), style: titleStyle(20).copyWith(height: 1.5)),
      const SizedBox(height: 18),
      for (var i = 0; i < q.options.length; i++)
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: _option(q, i),
        ),
      AnimatedSize(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        alignment: Alignment.topCenter,
        child: answered ? _reveal(q) : const SizedBox(width: double.infinity),
      ),
      if (answered) ...[
        const SizedBox(height: 16),
        GoldButton(
          height: 52,
          label: _q + 1 < qs.length
              ? s.t('السؤال التالي', 'Next question')
              : s.t('افتح ملف اكتشافك', 'Open your discovery file'),
          icon: _q + 1 < qs.length ? Icons.arrow_forward : Icons.folder_special_outlined,
          onPressed: _next,
        ),
      ],
    ]);
  }

  Widget _option(DiscoveryQ q, int i) {
    final picked = _picked == i;
    final answered = _picked != null;
    final isGuess = q.answer != null;
    Color border = kGold.withValues(alpha: 0.4);
    Color fill = Colors.transparent;
    IconData? mark;
    if (answered && isGuess && i == q.answer) {
      border = const Color(0xFF4E9A5C);
      fill = border.withValues(alpha: 0.12);
      mark = Icons.check_circle;
    } else if (picked && isGuess) {
      border = const Color(0xFFD64535);
      fill = border.withValues(alpha: 0.1);
      mark = Icons.cancel;
    } else if (picked) {
      border = kGoldLight;
      fill = kGold.withValues(alpha: 0.16);
      mark = Icons.star_rounded;
    }
    final (ar, en) = q.options[i];
    return Semantics(
      button: true,
      selected: picked,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: answered ? null : () => _pick(i),
          borderRadius: BorderRadius.circular(16),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: fill,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: border, width: picked ? 1.6 : 1.1),
            ),
            child: Row(children: [
              Expanded(child: Text(s.t(ar, en), style: bodyStyle(15))),
              if (mark != null) ...[
                const SizedBox(width: 8),
                Icon(mark, color: border, size: 22),
              ],
            ]),
          ),
        ),
      ),
    );
  }

  Widget _reveal(DiscoveryQ q) {
    final (icon, labelAr, labelEn) = switch (q.kind) {
      RevealKind.fact => (Icons.lightbulb_outline, 'حقيقة', 'Fact'),
      RevealKind.surprise => (Icons.auto_awesome, 'مفاجأة', 'Surprise'),
      RevealKind.story => (Icons.menu_book_outlined, 'حكاية', 'Story'),
      RevealKind.tip => (Icons.tips_and_updates_outlined, 'نصيحة', 'Tip'),
    };
    String lead;
    if (q.answer == null) {
      lead = s.t('اختيار جميل!', 'Great pick!');
    } else if (q.answer == _picked) {
      lead = s.t('إجابة صحيحة!', 'Correct!');
    } else {
      lead = s.t('ليس تمامًا…', 'Not quite…');
    }
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 6),
      padding: const EdgeInsets.all(16),
      decoration: cardDeco(radius: 18, borderAlpha: 0.5),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(icon, size: 20, color: inkGold),
          const SizedBox(width: 8),
          Text(s.t(labelAr, labelEn), style: titleStyle(14).copyWith(color: inkGold)),
          const Spacer(),
          Text(lead, style: captionStyle(13).copyWith(fontWeight: FontWeight.w700)),
        ]),
        const SizedBox(height: 8),
        Text(s.t(q.revealAr, q.revealEn), style: bodyStyle(14.5).copyWith(height: 1.75)),
      ]),
    );
  }

  Widget _result({Key? key}) {
    final f = widget.flow;
    final t = kExplorerTypes[_topTrait]!;
    final shareText = s.ar
        ? '📜 ملف اكتشافي في ERT — ${f.titleAr}\nنوعي: ${t.$1}\nأصبت $_correct من $_guessCount\n$kErtUrl'
        : "📜 My ERT discovery file — ${f.titleEn}\nType: ${t.$2}\nScore: $_correct of $_guessCount\n$kErtUrl";
    return ListView(key: key, padding: const EdgeInsets.all(20), children: [
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: kGold.withValues(alpha: 0.6), width: 1.4),
          gradient: LinearGradient(
            begin: AlignmentDirectional.topStart,
            end: AlignmentDirectional.bottomEnd,
            colors: [heroTop, surfaceColor],
          ),
        ),
        child: Column(children: [
          Icon(Icons.folder_special_outlined, size: 40, color: inkGold),
          const SizedBox(height: 8),
          Text(s.t('ملف اكتشافك', 'Your discovery file'), style: titleStyle(22)),
          const SizedBox(height: 4),
          Text(s.t(f.titleAr, f.titleEn),
              textAlign: TextAlign.center, style: captionStyle(13)),
          const SizedBox(height: 16),
          Text(s.t(t.$1, t.$2),
              textAlign: TextAlign.center,
              style: displayStyle(26).copyWith(color: inkGold)),
          const SizedBox(height: 6),
          Text(s.t(t.$3, t.$4),
              textAlign: TextAlign.center, style: bodyStyle(14.5)),
          const SizedBox(height: 14),
          Pill(s
              .t('أصبت {c} من {n}', 'Score: {c} of {n}')
              .replaceAll('{c}', '$_correct')
              .replaceAll('{n}', '$_guessCount')),
        ]),
      ),
      const SizedBox(height: 20),
      Text(s.t('ما جمعته في هذه الرحلة', 'What you collected'), style: titleStyle(17)),
      const SizedBox(height: 8),
      for (final q in qs)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Padding(
              padding: const EdgeInsets.only(top: 3),
              child: Icon(Icons.check_rounded, size: 18, color: inkGold),
            ),
            const SizedBox(width: 8),
            Expanded(child: Text(s.t(q.noteAr, q.noteEn), style: bodyStyle(14.5))),
          ]),
        ),
      const SizedBox(height: 20),
      GoldButton(
        height: 52,
        label: s.t('شارك ملف اكتشافك', 'Share your file'),
        icon: Icons.ios_share,
        onPressed: () async {
          final r = await pwaShare(shareText);
          if (r != 'unavailable') return;
          await Clipboard.setData(ClipboardData(text: shareText));
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              content: Text(s.t('تم نسخ الملف للمشاركة', 'Copied for sharing'))));
        },
      ),
      const SizedBox(height: 10),
      OutlinedButton.icon(
        onPressed: _restart,
        icon: const Icon(Icons.replay),
        label: Text(s.t('أعد الرحلة', 'Play again')),
      ),
      const SizedBox(height: 24),
    ]);
  }
}
