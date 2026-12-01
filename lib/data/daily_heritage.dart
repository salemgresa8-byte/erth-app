/// "اكتشاف اليوم" — Daily Heritage Spotlight data.
/// Entries alternate historical figures and landmarks; one is shown per day.
class DailyHeritage {
  final String titleAr, titleEn, eraAr, eraEn, teaserAr, teaserEn, bodyAr, bodyEn;

  /// Landmarks carry GPS coordinates (for the Google Maps button).
  final double? lat, lon;
  const DailyHeritage({
    required this.titleAr,
    required this.titleEn,
    required this.eraAr,
    required this.eraEn,
    required this.teaserAr,
    required this.teaserEn,
    required this.bodyAr,
    required this.bodyEn,
    this.lat,
    this.lon,
  });

  bool get isLandmark => lat != null && lon != null;
}

/// Deterministic daily pick: same entry for everyone on a given day.
DailyHeritage todaysHeritage([DateTime? now]) {
  final d = now ?? DateTime.now();
  final days = DateTime(d.year, d.month, d.day).difference(DateTime(2026, 1, 1)).inDays;
  return dailyHeritage[days % dailyHeritage.length];
}

const dailyHeritage = <DailyHeritage>[
  DailyHeritage(
    titleAr: 'سيبتيموس سيفيروس', titleEn: 'Septimius Severus',
    eraAr: '145–211م', eraEn: '145–211 AD',
    teaserAr: 'ابن لبدة الكبرى الذي حكم الإمبراطورية الرومانية.',
    teaserEn: 'The son of Leptis Magna who ruled the Roman Empire.',
    bodyAr: 'وُلد في لبدة الكبرى وأصبح إمبراطورًا لروما عام 193م، فأسس السلالة السيفيرية. أغدق على مدينته الأم فبنى فيها الفوروم والبازيليكا السيفيرية والقوس الرباعي الشهير.',
    bodyEn: 'Born in Leptis Magna, he became Roman emperor in 193 AD and founded the Severan dynasty. He lavished his home city with the Severan Forum, Basilica and the famous four-way arch.',
  ),
  DailyHeritage(
    titleAr: 'لبدة الكبرى', titleEn: 'Leptis Magna',
    eraAr: 'القرن 7 ق.م – العصر الروماني', eraEn: '7th c. BC – Roman era',
    teaserAr: 'من أروع المدن الرومانية المحفوظة في العالم.',
    teaserEn: 'One of the best-preserved Roman cities on Earth.',
    bodyAr: 'بدأت مرفأً فينيقيًا ثم بلغت ذروتها في عهد سيفيروس. مسرحها وحماماتها الهادريانية وسوقها ومرفؤها شواهد حية على عظمة ليبيا الرومانية، وهي مدرجة في قائمة اليونسكو منذ 1982.',
    bodyEn: 'Founded as a Phoenician port, it peaked under Severus. Its theatre, Hadrianic Baths, market and harbour bear witness to Roman Libya; a UNESCO site since 1982.',
    lat: 32.6383, lon: 14.2906,
  ),
  DailyHeritage(
    titleAr: 'إراتوستينس القوريني', titleEn: 'Eratosthenes of Cyrene',
    eraAr: 'نحو 276–194 ق.م', eraEn: 'c. 276–194 BC',
    teaserAr: 'العالِم الليبي الذي قاس محيط الأرض بظلّ عصا.',
    teaserEn: 'The Libyan-born scholar who measured the Earth with a shadow.',
    bodyAr: 'وُلد في قورينا وتولى أمانة مكتبة الإسكندرية. قارن زاوية الظل بين أسوان والإسكندرية فحسب محيط الأرض بدقة مذهلة، ويُلقّب بأبي الجغرافيا.',
    bodyEn: 'Born in Cyrene, he headed the Library of Alexandria. Comparing shadows at Syene and Alexandria, he computed Earth\'s circumference with striking accuracy — the father of geography.',
  ),
  DailyHeritage(
    titleAr: 'البتراء', titleEn: 'Petra',
    eraAr: 'القرن 4 ق.م تقريبًا', eraEn: 'c. 4th c. BC',
    teaserAr: 'المدينة الوردية المنحوتة في صخر الأردن.',
    teaserEn: 'The rose-red city carved into Jordan\'s rock.',
    bodyAr: 'عاصمة الأنباط ومحطة القوافل بين الجزيرة العربية والمتوسط. تشتهر بواجهة «الخزنة» المنحوتة في الصخر وبنظام متقن لجمع المياه، وهي موقع تراث عالمي منذ 1985.',
    bodyEn: 'Capital of the Nabataeans and a caravan hub between Arabia and the Mediterranean, famed for the rock-cut Treasury and ingenious water systems. UNESCO site since 1985.',
    lat: 30.3285, lon: 35.4444,
  ),
  DailyHeritage(
    titleAr: 'عمر المختار', titleEn: 'Omar Al-Mukhtar',
    eraAr: '1858–1931م', eraEn: '1858–1931',
    teaserAr: 'شيخ الشهداء وأسد الصحراء.',
    teaserEn: 'The Lion of the Desert.',
    bodyAr: 'معلّم قرآن قاد المقاومة الليبية ضد الاحتلال الإيطالي قرابة عشرين عامًا في الجبل الأخضر. أُعدم عام 1931 في سلوق، وصار رمزًا عالميًا للصمود والكرامة.',
    bodyEn: 'A Quran teacher who led Libyan resistance against Italian occupation for nearly twenty years in the Green Mountain. Executed in 1931 at Suluq, he became a global symbol of resilience.',
  ),
  DailyHeritage(
    titleAr: 'الكولوسيوم', titleEn: 'The Colosseum',
    eraAr: '80م', eraEn: '80 AD',
    teaserAr: 'أكبر مدرج بناه الرومان.',
    teaserEn: 'The largest amphitheatre Rome ever built.',
    bodyAr: 'افتُتح في روما عام 80م ويتسع لنحو 50 ألف متفرج. شهد عروض المصارعين والصيد، ونظام ممراته وأقبيته تحفة في الهندسة الرومانية.',
    bodyEn: 'Opened in Rome in 80 AD, it held around 50,000 spectators for gladiator games and hunts; its corridors and vaults are a masterpiece of Roman engineering.',
    lat: 41.8902, lon: 12.4922,
  ),
  DailyHeritage(
    titleAr: 'ابن بطوطة', titleEn: 'Ibn Battuta',
    eraAr: '1304–1369م', eraEn: '1304–1369',
    teaserAr: 'أمير الرحالة الذي جاب العالم القديم.',
    teaserEn: 'The prince of travellers.',
    bodyAr: 'انطلق من طنجة فقطع نحو 120 ألف كيلومتر خلال ثلاثين عامًا من شمال إفريقيا إلى الصين. دوّن رحلته في «تحفة النظار» التي تُعد من أهم كتب الرحلات.',
    bodyEn: 'Setting out from Tangier, he covered some 120,000 km over thirty years, from North Africa to China, recorded in his celebrated Rihla.',
  ),
  DailyHeritage(
    titleAr: 'قورينا (شحات)', titleEn: 'Cyrene',
    eraAr: 'تأسست نحو 631 ق.م', eraEn: 'founded c. 631 BC',
    teaserAr: 'أثينا إفريقيا على هضبة الجبل الأخضر.',
    teaserEn: 'The Athens of Africa in the Green Mountain.',
    bodyAr: 'أسسها مستوطنون إغريق من جزيرة ثيرا، فصارت من أعظم مدن العالم الإغريقي. معبد زيوس فيها يضاهي البارثينون حجمًا، وأنجبت فلاسفة وعلماء كبارًا.',
    bodyEn: 'Founded by Greek settlers from Thera, it became one of the great cities of the Greek world. Its Temple of Zeus rivals the Parthenon in size; UNESCO site since 1982.',
    lat: 32.8250, lon: 21.8580,
  ),
  DailyHeritage(
    titleAr: 'كاليماخوس القوريني', titleEn: 'Callimachus of Cyrene',
    eraAr: 'نحو 310–240 ق.م', eraEn: 'c. 310–240 BC',
    teaserAr: 'الشاعر الذي صنع أول فهرس مكتبات في التاريخ.',
    teaserEn: 'The poet who wrote history\'s first library catalogue.',
    bodyAr: 'شاعر وعالم من قورينا عمل في مكتبة الإسكندرية، ووضع «البيناكس»، فهرسًا ضخمًا لمؤلفات الإغريق يُعد أساس علم المكتبات.',
    bodyEn: 'A poet-scholar from Cyrene at the Library of Alexandria, he compiled the Pinakes — a vast catalogue of Greek literature and the root of library science.',
  ),
  DailyHeritage(
    titleAr: 'صبراتة', titleEn: 'Sabratha',
    eraAr: 'القرن 5 ق.م – العصر الروماني', eraEn: '5th c. BC – Roman era',
    teaserAr: 'مسرح مطلّ على البحر بواجهة من ثلاثة طوابق.',
    teaserEn: 'A seaside theatre with a three-storey stage front.',
    bodyAr: 'محطة تجارية فينيقية ازدهرت في العصر الروماني. يشتهر مسرحها من أواخر القرن الثاني الميلادي بواجهته المعمدة المهيبة على شاطئ المتوسط.',
    bodyEn: 'A Phoenician trading post that flourished under Rome; its late-2nd-century theatre with a towering colonnaded stage front faces the Mediterranean. UNESCO since 1982.',
    lat: 32.8053, lon: 12.4847,
  ),
  DailyHeritage(
    titleAr: 'حتشبسوت', titleEn: 'Hatshepsut',
    eraAr: 'نحو 1507–1458 ق.م', eraEn: 'c. 1507–1458 BC',
    teaserAr: 'الملكة التي حكمت مصر فرعونًا.',
    teaserEn: 'The queen who ruled Egypt as pharaoh.',
    bodyAr: 'من أنجح حكام الأسرة الثامنة عشرة. أطلقت بعثة تجارية شهيرة إلى بلاد بونت، وشيّدت معبدها المدرّج المذهل في الدير البحري.',
    bodyEn: 'One of the most successful rulers of the 18th Dynasty, she sent a famed expedition to Punt and built the terraced temple of Deir el-Bahari.',
  ),
  DailyHeritage(
    titleAr: 'أهرامات الجيزة', titleEn: 'Pyramids of Giza',
    eraAr: 'نحو 2560 ق.م', eraEn: 'c. 2560 BC',
    teaserAr: 'العجيبة الوحيدة الباقية من عجائب الدنيا السبع.',
    teaserEn: 'The last surviving Wonder of the Ancient World.',
    bodyAr: 'بُني الهرم الأكبر للملك خوفو وظل أعلى بناء صنعه الإنسان قرابة 3800 عام. ما زالت دقة محاذاته مع الجهات الأصلية تدهش المهندسين.',
    bodyEn: 'The Great Pyramid of Khufu was the tallest human-made structure for about 3,800 years, and its precise cardinal alignment still amazes engineers.',
    lat: 29.9792, lon: 31.1342,
  ),
  DailyHeritage(
    titleAr: 'أريستيبوس القوريني', titleEn: 'Aristippus of Cyrene',
    eraAr: 'نحو 435–356 ق.م', eraEn: 'c. 435–356 BC',
    teaserAr: 'تلميذ سقراط ومؤسس المدرسة القورينائية.',
    teaserEn: 'Student of Socrates, founder of the Cyrenaic school.',
    bodyAr: 'فيلسوف من قورينا أسس مدرسة ترى أن اللذة الحاضرة هي غاية الحياة، مع التحكم فيها لا الخضوع لها. أثّر في الفلسفة الأخلاقية لقرون.',
    bodyEn: 'A Cyrenean philosopher whose school held present pleasure as life\'s aim — mastered, not obeyed. His ideas shaped ethical thought for centuries.',
  ),
  DailyHeritage(
    titleAr: 'غدامس القديمة', titleEn: 'Old Ghadames',
    eraAr: 'مأهولة منذ آلاف السنين', eraEn: 'inhabited for millennia',
    teaserAr: 'لؤلؤة الصحراء بأزقتها المسقوفة.',
    teaserEn: 'The Pearl of the Desert.',
    bodyAr: 'مدينة واحة على ملتقى طرق القوافل، بُيوتها الجيرية البيضاء متلاصقة وأزقتها مسقوفة تقاوم الحر، وسطوحها ممرات خاصة بالنساء. موقع تراث عالمي منذ 1986.',
    bodyEn: 'An oasis town on the caravan routes: white lime-washed houses, shaded covered alleys and rooftop walkways once reserved for women. UNESCO site since 1986.',
    lat: 30.1333, lon: 9.5000,
  ),
  DailyHeritage(
    titleAr: 'ابن خلدون', titleEn: 'Ibn Khaldun',
    eraAr: '1332–1406م', eraEn: '1332–1406',
    teaserAr: 'رائد علم الاجتماع وفلسفة التاريخ.',
    teaserEn: 'A founder of sociology and the philosophy of history.',
    bodyAr: 'وُلد في تونس وكتب «المقدمة» عام 1377، فحلل نشوء الدول وسقوطها بمفهوم «العصبية»، وسبق علماء الاقتصاد والاجتماع الحديثين بقرون.',
    bodyEn: 'Born in Tunis, he wrote the Muqaddimah (1377), explaining the rise and fall of states through "asabiyya" — centuries ahead of modern social science.',
  ),
  DailyHeritage(
    titleAr: 'قصر الحمراء', titleEn: 'The Alhambra',
    eraAr: 'القرنان 13–14م', eraEn: '13th–14th c.',
    teaserAr: 'تحفة الفن الأندلسي في غرناطة.',
    teaserEn: 'Andalusia\'s masterpiece in Granada.',
    bodyAr: 'قصر وقلعة لسلاطين بني نصر، تزينه المقرنصات والزخارف الجصية والخط العربي. بهو السباع ونوافيره رمز لرقي العمارة الإسلامية.',
    bodyEn: 'Palace-fortress of the Nasrid sultans, adorned with muqarnas, carved stucco and calligraphy; the Court of the Lions epitomises Islamic architecture.',
    lat: 37.1761, lon: -3.5881,
  ),
  DailyHeritage(
    titleAr: 'أبوليوس', titleEn: 'Apuleius',
    eraAr: 'نحو 124–170م', eraEn: 'c. 124–170 AD',
    teaserAr: 'الأديب الذي دافع عن نفسه أمام محكمة صبراتة.',
    teaserEn: 'The writer who defended himself in court at Sabratha.',
    bodyAr: 'كاتب نوميدي من شمال إفريقيا، اتُّهم بالسحر فألقى في صبراتة مرافعته الشهيرة «الدفاع». ألّف «الحمار الذهبي»، الرواية اللاتينية الوحيدة الباقية كاملة.',
    bodyEn: 'A North African author accused of sorcery, he delivered his famous Apologia at Sabratha. He wrote The Golden Ass, the only Latin novel to survive complete.',
  ),
  DailyHeritage(
    titleAr: 'الأكروبوليس', titleEn: 'The Acropolis',
    eraAr: 'القرن 5 ق.م', eraEn: '5th c. BC',
    teaserAr: 'قلعة أثينا وموطن البارثينون.',
    teaserEn: 'Athens\' citadel, home of the Parthenon.',
    bodyAr: 'شُيّد البارثينون بين 447 و432 ق.م ضمن مشروع بريكليس. أصبح الأكروبوليس رمزًا للحضارة الإغريقية والديمقراطية وفنون العمارة الكلاسيكية.',
    bodyEn: 'The Parthenon rose between 447 and 432 BC under Pericles\' programme; the Acropolis became a symbol of Greek civilisation and classical architecture.',
    lat: 37.9715, lon: 23.7257,
  ),
  DailyHeritage(
    titleAr: 'هيباتيا', titleEn: 'Hypatia',
    eraAr: 'نحو 355–415م', eraEn: 'c. 355–415 AD',
    teaserAr: 'عالمة الرياضيات والفلك في الإسكندرية.',
    teaserEn: 'Alexandria\'s mathematician and astronomer.',
    bodyAr: 'فيلسوفة وعالمة رياضيات وفلك قادت المدرسة الأفلاطونية في الإسكندرية، وعلّقت على أعمال ديوفانتس وبطليموس. تبقى رمزًا للعلم والشجاعة.',
    bodyEn: 'Philosopher, mathematician and astronomer who led Alexandria\'s Platonist school and commented on Diophantus and Ptolemy — an enduring symbol of learning.',
  ),
  DailyHeritage(
    titleAr: 'جبال أكاكوس', titleEn: 'Tadrart Acacus',
    eraAr: 'من نحو 12000 ق.م', eraEn: 'from c. 12,000 BC',
    teaserAr: 'متحف مفتوح لفن الصخور في قلب الصحراء.',
    teaserEn: 'An open-air gallery of rock art in the Sahara.',
    bodyAr: 'آلاف النقوش والرسوم الصخرية في جنوب غرب ليبيا توثّق تحوّل الصحراء من سافانا خضراء بحيواناتها إلى رمال. موقع تراث عالمي منذ 1985.',
    bodyEn: 'Thousands of engravings and paintings in south-west Libya record the Sahara\'s change from green savanna to desert. UNESCO site since 1985.',
    lat: 24.8333, lon: 10.3333,
  ),
];
