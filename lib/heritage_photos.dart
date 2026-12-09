part of 'main.dart';

// Verified Wikimedia Commons photos per catalog entry (generated).
// URLs use the 960px standard thumbnail width (Wikimedia rejects 640/800);
// [smallPhoto] derives the 500px variant for cards and strips.
const kPhotoSet = <String, List<(String, String, String)>>{
  'leptis': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3f/Leptis_libya.jpg/960px-Leptis_libya.jpg',
      'أعمدة شامخة في لبدة الكبرى',
      'Towering columns at Leptis Magna'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b3/Leptis_Magna_%284%29_%288288854983%29.jpg/960px-Leptis_Magna_%284%29_%288288854983%29.jpg',
      'الشارع المعمّد المؤدي إلى الأقواس',
      'Colonnaded street leading to the arches'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/6/60/Leptis_Magna_%2868%29_%288288884867%29.jpg/960px-Leptis_Magna_%2868%29_%288288884867%29.jpg',
      'أعمدة ورواق في قلب المدينة',
      'Columns and portico in the city centre'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/a/ae/Leptis_Magna_%2861%29_%288288891269%29.jpg/960px-Leptis_Magna_%2861%29_%288288891269%29.jpg',
      'أطلال المدينة على ساحل المتوسط',
      'City ruins on the Mediterranean shore'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3f/Theatre%2C_Leptis_Magna%2C_Libya.jpg/960px-Theatre%2C_Leptis_Magna%2C_Libya.jpg',
      'المسرح الروماني ومدرّجاته',
      'The Roman theatre and its tiers'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/a/aa/Leptis_Magna_%2873%29_%288288880423%29.jpg/960px-Leptis_Magna_%2873%29_%288288880423%29.jpg',
      'نقش لاتيني منحوت في الحجر',
      'Latin inscription carved in stone'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/e/ef/Circus_%28Leptis_Magna%29.jpg/960px-Circus_%28Leptis_Magna%29.jpg',
      'ميدان سباق العربات (السيرك)',
      'The chariot-racing circus'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/3/31/Byzantine_gate%2C_Leptis_Magna.jpg/960px-Byzantine_gate%2C_Leptis_Magna.jpg',
      'البوابة البيزنطية',
      'The Byzantine gate'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/8/89/Roman_Amphitheatre%2C_Leptis_Magna_4.jpg/960px-Roman_Amphitheatre%2C_Leptis_Magna_4.jpg',
      'المدرّج الروماني (الأمفيثياتر)',
      'The Roman amphitheatre'
    ),
  ],
  'cyrene': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/8/82/Temple_of_Zeus_-_Cyrene.jpg/960px-Temple_of_Zeus_-_Cyrene.jpg',
      'معبد زيوس في قورينا',
      'Temple of Zeus at Cyrene'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c0/Temple_of_Zeus_in_Cyrene.jpg/960px-Temple_of_Zeus_in_Cyrene.jpg',
      'معبد زيوس من منظور مرتفع',
      'Temple of Zeus from above'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e8/Temple_of_Zeus_%D9%80_Cyrene.jpg/960px-Temple_of_Zeus_%D9%80_Cyrene.jpg',
      'انعكاس أعمدة المعبد بعد المطر',
      'The temple reflected after rain'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/0/03/CireneTempioZeus1999.jpg/960px-CireneTempioZeus1999.jpg',
      'الأعمدة الدورية الضخمة',
      'The massive Doric colonnade'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2b/Cyrene_2.jpg/960px-Cyrene_2.jpg',
      'أعمدة معبد زيوس عن قرب',
      'Close view of the temple columns'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8f/CireneAgor%C3%A0Altari.jpg/960px-CireneAgor%C3%A0Altari.jpg',
      'مذابح الأغورا',
      'Altars of the Agora'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/5/57/29_W_Agora_propylaeum.jpg/960px-29_W_Agora_propylaeum.jpg',
      'المدخل الغربي للأغورا',
      'West gateway of the Agora'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/b/bd/Agora_of_Cyrene.jpg/960px-Agora_of_Cyrene.jpg',
      'الأغورا: قلب الحياة العامة',
      'The Agora, heart of civic life'
    ),
  ],
  'sabratha': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a6/Theatre_of_Sabratha%2C_Libya.jpg/960px-Theatre_of_Sabratha%2C_Libya.jpg',
      'واجهة المسرح ذات الطوابق الثلاثة',
      'The three-storey stage front'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7b/Sabratha_theatre_2.jpg/960px-Sabratha_theatre_2.jpg',
      'أعمدة الواجهة المسرحية عن قرب',
      'Stage-front columns up close'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/1/16/Ancient_Roman_theatre_%28Sabratha%29.jpg/960px-Ancient_Roman_theatre_%28Sabratha%29.jpg',
      'المسرح يطل من بعيد',
      'The theatre seen from afar'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/1/14/Sabratha_Theatre_-_013.JPG/960px-Sabratha_Theatre_-_013.JPG',
      'الأقواس الخارجية للمسرح',
      'The theatre\'s outer arcades'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/0/06/Ancient_Theatre_-_Sabratha_-_Libya_02.jpg/960px-Ancient_Theatre_-_Sabratha_-_Libya_02.jpg',
      'المدرّجات والأوركسترا',
      'Seating tiers and orchestra'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d0/Ancient_Theatre_-_Sabratha_-_Libya_26.jpg/960px-Ancient_Theatre_-_Sabratha_-_Libya_26.jpg',
      'ممر مقبّب تحت المدرجات',
      'Vaulted passage beneath the seats'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a7/Ancient_Theatre_-_Sabratha_-_Libya_20.jpg/960px-Ancient_Theatre_-_Sabratha_-_Libya_20.jpg',
      'مدرّجات المسرح الحجرية',
      'Stone seating of the theatre'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/6/60/Ancient_Theatre_-_Sabratha_-_Libya_25.jpg/960px-Ancient_Theatre_-_Sabratha_-_Libya_25.jpg',
      'أطلال المدينة قرب البحر',
      'City ruins by the sea'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/3/31/Isis_Temple_-_Sabratha_03.jpg/960px-Isis_Temple_-_Sabratha_03.jpg',
      'معبد إيزيس المطل على البحر',
      'Temple of Isis overlooking the sea'
    ),
  ],
  'acacus': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/c/cb/Libya_4985_Tadrart_Acacus_Luca_Galuzzi_2007.jpg/960px-Libya_4985_Tadrart_Acacus_Luca_Galuzzi_2007.jpg',
      'كثبان وجبال أكاكوس',
      'Dunes and peaks of the Acacus'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/f/f4/Tadrart01.JPG/960px-Tadrart01.JPG',
      'مسلّة صخرية طبيعية',
      'A natural rock pinnacle'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/5/53/Libya_5076_Tadrart_Acacus_Luca_Galuzzi_2007.jpg/960px-Libya_5076_Tadrart_Acacus_Luca_Galuzzi_2007.jpg',
      'ممر صخري بين الجبال',
      'A rocky canyon'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/8/85/Libya_5101_Fozzigiaren_Arch_Tadrart_Acacus_Luca_Galuzzi_2007.jpg/960px-Libya_5101_Fozzigiaren_Arch_Tadrart_Acacus_Luca_Galuzzi_2007.jpg',
      'قوس أفزجار الصخري',
      'The Fozzigiaren rock arch'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/9/91/Tadrart_Acacus_1.jpg/960px-Tadrart_Acacus_1.jpg',
      'رسوم صخرية ملوّنة لحيوانات وبشر',
      'Painted rock art of animals and people'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/9/93/Libya_4924_Pictograms_Tadrart_Acacus_Luca_Galuzzi_2007.jpg/960px-Libya_4924_Pictograms_Tadrart_Acacus_Luca_Galuzzi_2007.jpg',
      'رسوم رعوية من عصور ما قبل التاريخ',
      'Prehistoric pastoral pictograms'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/3/36/%D9%85%D8%B9%D9%84%D9%85_%D8%A7%D8%B6%D8%A7%D8%B6_%D9%88%D8%B3%D8%B7_%D8%AC%D8%A8%D8%A7%D9%84_%D8%A7%D9%83%D8%A7%D9%83%D9%88%D8%B3_%D9%84%D9%8A%D8%A8%D9%8A%D8%A7.jpg/960px-%D9%85%D8%B9%D9%84%D9%85_%D8%A7%D8%B6%D8%A7%D8%B6_%D9%88%D8%B3%D8%B7_%D8%AC%D8%A8%D8%A7%D9%84_%D8%A7%D9%83%D8%A7%D9%83%D9%88%D8%B3_%D9%84%D9%8A%D8%A8%D9%8A%D8%A7.jpg',
      'معلم صخري وسط جبال أكاكوس',
      'A rock landmark in the Acacus'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3b/Akakus-Gebirge_-_Bizarre_Felsformationen.jpg/960px-Akakus-Gebirge_-_Bizarre_Felsformationen.jpg',
      'تشكيلات صخرية نحتتها الرياح',
      'Wind-carved rock formations'
    ),
  ],
  'ghadames': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6b/Libya_Ghadames_Old_Town_Rooftop_View.JPG/960px-Libya_Ghadames_Old_Town_Rooftop_View.JPG',
      'أسطح غدامس المتصلة',
      'Connected rooftops of Ghadames'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/e/ec/Ghadames_Panorama_April_2004.jpg/960px-Ghadames_Panorama_April_2004.jpg',
      'مبانٍ بيضاء بأقواس تقليدية',
      'White arcaded traditional buildings'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8f/Ghadames_Old_city_from_the_air.jpg/960px-Ghadames_Old_city_from_the_air.jpg',
      'المدينة القديمة من الجو',
      'The old town from the air'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/1/18/Old_Ghadames_%285282815851%29.jpg/960px-Old_Ghadames_%285282815851%29.jpg',
      'زقاق أبيض في المدينة القديمة',
      'A whitewashed lane in the old town'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Park_al_touta_in_ghadames_city.jpg/960px-Park_al_touta_in_ghadames_city.jpg',
      'ساحة التوتة',
      'Al-Touta square'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/b/bf/Libya_Ghadames_Old_Town_Spring_Water_Pool.JPG/960px-Libya_Ghadames_Old_Town_Spring_Water_Pool.JPG',
      'عين الفرس: النبع التاريخي',
      'Ain al-Faras, the historic spring'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/3/37/Ghadames_street_at_moring.jpg/960px-Ghadames_street_at_moring.jpg',
      'الممرات المسقوفة الباردة',
      'Cool covered passageways'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/f/f7/Ghadames_-_Altstadt.jpg/960px-Ghadames_-_Altstadt.jpg',
      'زخارف حمراء داخل بيت غدامسي',
      'Red ornament inside a Ghadamesi house'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/7/79/Ghadames_4.jpg/960px-Ghadames_4.jpg',
      'نقوش جدارية تقليدية',
      'Traditional wall decoration'
    ),
  ],
  'redcastle': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/9/93/Red_Castle_Of_Tripoli.jpg/960px-Red_Castle_Of_Tripoli.jpg',
      'السرايا الحمراء على الواجهة البحرية',
      'The Red Castle on the waterfront'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2d/Old_Castle_at_sunset%2C_Tripoli_-_Libya.jpg/960px-Old_Castle_at_sunset%2C_Tripoli_-_Libya.jpg',
      'أسوار القلعة عند الغروب',
      'Castle walls at sunset'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9a/Red_Castle_Museum.jpg/960px-Red_Castle_Museum.jpg',
      'السرايا الحمراء ومتحفها',
      'The Red Castle and its museum'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/2/26/Red_castle_wall_tripoli_libya.JPG/960px-Red_castle_wall_tripoli_libya.JPG',
      'أسوار القلعة الحجرية',
      'The castle\'s stone walls'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/a/ad/Red_Castle_%28Assaraya_Alhamra%29%2C_Tripoli%2C_Libya.jpg/960px-Red_Castle_%28Assaraya_Alhamra%29%2C_Tripoli%2C_Libya.jpg',
      'برج القلعة بين النخيل',
      'Castle tower among palms'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c6/Tripoli_Castle_%26_Teatro_Miramare.jpg/960px-Tripoli_Castle_%26_Teatro_Miramare.jpg',
      'صورة تاريخية للقلعة',
      'Historic view of the castle'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/6/62/%D8%B3%D8%B1%D8%A7%D9%8A_%D8%A7%D9%84%D8%AD%D9%85%D8%B1%D8%A7%D8%A1_%D9%81%D9%8A_%D8%A7%D9%84%D9%84%D9%8A%D9%84.jpg/960px-%D8%B3%D8%B1%D8%A7%D9%8A_%D8%A7%D9%84%D8%AD%D9%85%D8%B1%D8%A7%D8%A1_%D9%81%D9%8A_%D8%A7%D9%84%D9%84%D9%8A%D9%84.jpg',
      'السرايا الحمراء ليلًا',
      'The Red Castle at night'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/2/20/1010_Kreuzfahrt_G_515_%285129703138%29.jpg/960px-1010_Kreuzfahrt_G_515_%285129703138%29.jpg',
      'لوحة خطية في المتحف',
      'Calligraphy panel in the museum'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d4/1010_Kreuzfahrt_G_503_%285129697978%29.jpg/960px-1010_Kreuzfahrt_G_503_%285129697978%29.jpg',
      'فسيفساء رومانية لسفينة في المتحف',
      'Roman ship mosaic in the museum'
    ),
  ],
  'marcus': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4e/Marcus_Aurelius_Arch_Tripoli_Libya.jpg/960px-Marcus_Aurelius_Arch_Tripoli_Libya.jpg',
      'قوس ماركوس أوريليوس في طرابلس',
      'Arch of Marcus Aurelius in Tripoli'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/f/fc/Arch_of_Marcus_Aurelius_-_%D9%82%D9%88%D8%B3_%D9%85%D8%A7%D8%B1%D9%83%D9%88%D8%B3_%D8%A3%D9%88%D8%B1%D9%8A%D9%84%D9%8A%D9%88%D8%B3.jpg/960px-Arch_of_Marcus_Aurelius_-_%D9%82%D9%88%D8%B3_%D9%85%D8%A7%D8%B1%D9%83%D9%88%D8%B3_%D8%A3%D9%88%D8%B1%D9%8A%D9%84%D9%8A%D9%88%D8%B3.jpg',
      'القوس داخل المدينة القديمة',
      'The arch within the old city'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e8/Front_view_of_Marcus_Aurelius_Arch.jpg/960px-Front_view_of_Marcus_Aurelius_Arch.jpg',
      'الواجهة الأمامية للقوس',
      'Front view of the arch'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e7/The_Arch_of_Marcus_Aurelius_in_Tripoli_by_Lugigi_Mayer_1803.jpg/960px-The_Arch_of_Marcus_Aurelius_in_Tripoli_by_Lugigi_Mayer_1803.jpg',
      'لوحة لويجي ماير للقوس عام 1803',
      'Luigi Mayer\'s painting of the arch, 1803'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3f/Arch_of_Marcus_Aurelius_-_Tripoli.jpg/960px-Arch_of_Marcus_Aurelius_-_Tripoli.jpg',
      'القوس بين النخيل',
      'The arch framed by palms'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/7/74/Arch_of_Marcus_Aurelius_-_panoramio.jpg/960px-Arch_of_Marcus_Aurelius_-_panoramio.jpg',
      'منظر عبر القوس',
      'View through the arch'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/4/49/Arch_of_Marcus_Aurelius_-_libya_-_%D9%82%D9%88%D8%B3_%D9%85%D8%A7%D8%B1%D9%83%D9%88%D8%B3_%D8%A3%D9%88%D8%B1%D9%8A%D9%84%D9%8A%D9%88%D8%B3_-_%D9%84%D9%8A%D8%A8%D9%8A%D8%A7.jpg/960px-Arch_of_Marcus_Aurelius_-_libya_-_%D9%82%D9%88%D8%B3_%D9%85%D8%A7%D8%B1%D9%83%D9%88%D8%B3_%D8%A3%D9%88%D8%B1%D9%8A%D9%84%D9%8A%D9%88%D8%B3_-_%D9%84%D9%8A%D8%A8%D9%8A%D8%A7.jpg',
      'الطريق المرصوف نحو القوس',
      'Paved approach to the arch'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/3/34/Arch_of_Marcus_Aurelius_-_libya_-_%D9%82%D9%88%D8%B3_%D9%85%D8%A7%D8%B1%D9%83%D9%88%D8%B3_%D8%A3%D9%88%D8%B1%D9%8A%D9%84%D9%8A%D9%88%D8%B38_-_%D9%84%D9%8A%D8%A8%D9%8A%D8%A7.jpg/960px-Arch_of_Marcus_Aurelius_-_libya_-_%D9%82%D9%88%D8%B3_%D9%85%D8%A7%D8%B1%D9%83%D9%88%D8%B3_%D8%A3%D9%88%D8%B1%D9%8A%D9%84%D9%8A%D9%88%D8%B38_-_%D9%84%D9%8A%D8%A8%D9%8A%D8%A7.jpg',
      'القبة الحجرية المزخرفة من الداخل',
      'The carved stone vault from below'
    ),
  ],
  'ptolemais': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/f/fc/Ptolemais_%285283376622%29.jpg/960px-Ptolemais_%285283376622%29.jpg',
      'أعمدة طلميثة',
      'Columns of Ptolemais'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/a/ad/Palace_of_columns.jpg/960px-Palace_of_columns.jpg',
      'قصر الأعمدة',
      'Palace of the Columns'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a8/Temple_of_Zeus%2C_Tolmeitha.jpg/960px-Temple_of_Zeus%2C_Tolmeitha.jpg',
      'أعمدة معبد زيوس',
      'Columns of the Temple of Zeus'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4c/Colonnaded_Palace_Ptolemais_%2850107806003%29.jpg/960px-Colonnaded_Palace_Ptolemais_%2850107806003%29.jpg',
      'حوض قصر الأعمدة',
      'Pool of the Palace of the Columns'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9a/Colonnaded_Palace%2C_Ptolemais_%2850107820298%29.jpg/960px-Colonnaded_Palace%2C_Ptolemais_%2850107820298%29.jpg',
      'قصر الأعمدة على خلفية البحر',
      'Palace of the Columns against the sea'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/f/f5/Colonnaded_Palace%2C_Ptolemais_%2850107825743%29.jpg/960px-Colonnaded_Palace%2C_Ptolemais_%2850107825743%29.jpg',
      'بقايا القصر المعمّد',
      'Remains of the colonnaded palace'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/b/be/Ptolemais_odeon.jpg/960px-Ptolemais_odeon.jpg',
      'الأوديون (المسرح الصغير)',
      'The Odeon'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/0/0e/Roman_villa-Ptolemais.jpg/960px-Roman_villa-Ptolemais.jpg',
      'فيلا رومانية',
      'A Roman villa'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2c/Ptolemais_fortified_church_entrance.jpg/960px-Ptolemais_fortified_church_entrance.jpg',
      'مدخل الكنيسة المحصّنة',
      'Entrance of the fortified church'
    ),
  ],
  'apollonia': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/9/98/Apollonia_ruins_3.jpg/960px-Apollonia_ruins_3.jpg',
      'أعمدة الكنيسة المطلة على البحر',
      'Church columns above the sea'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/b/be/Apollonia_bysantinsk_basilika.jpg/960px-Apollonia_bysantinsk_basilika.jpg',
      'البازيليكا البيزنطية',
      'The Byzantine basilica'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/1/18/East_Church%2C_Apollonia_%2850108622657%29.jpg/960px-East_Church%2C_Apollonia_%2850108622657%29.jpg',
      'الكنيسة الشرقية',
      'The East Church'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/d/de/Apollonia%2C_West_Church_%2850108392286%29.jpg/960px-Apollonia%2C_West_Church_%2850108392286%29.jpg',
      'الكنيسة الغربية',
      'The West Church'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/1/1c/Apollonia_Libya.jpg/960px-Apollonia_Libya.jpg',
      'ساحل أبولونيا',
      'The Apollonia coast'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d4/Apollonia_portoriental.jpg/960px-Apollonia_portoriental.jpg',
      'الميناء الشرقي',
      'The eastern harbour'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/0/0d/Apollonia_remparts.jpg/960px-Apollonia_remparts.jpg',
      'أسوار المدينة',
      'City ramparts'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/4/40/%D8%B9%D8%A8%D9%82_%D8%A7%D9%84%D8%AA%D8%A7%D8%B1%D9%8A%D8%AE_%D8%A7%D9%84%D9%84%D9%8A%D8%A8%D9%8A002.jpg/960px-%D8%B9%D8%A8%D9%82_%D8%A7%D9%84%D8%AA%D8%A7%D8%B1%D9%8A%D8%AE_%D8%A7%D9%84%D9%84%D9%8A%D8%A8%D9%8A002.jpg',
      'أعمدة عند الغروب',
      'Columns at sunset'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/d/de/%D9%85%D8%B3%D8%B1%D8%AD_%D8%A7%D8%BA%D8%B1%D9%8A%D9%82%D9%8A_%D9%85%D8%B7%D9%84_%D8%B9%D9%84%D9%89_%D8%A7%D9%84%D8%A8%D8%AD%D8%B1.jpg/960px-%D9%85%D8%B3%D8%B1%D8%AD_%D8%A7%D8%BA%D8%B1%D9%8A%D9%82%D9%8A_%D9%85%D8%B7%D9%84_%D8%B9%D9%84%D9%89_%D8%A7%D9%84%D8%A8%D8%AD%D8%B1.jpg',
      'المسرح الإغريقي المطل على البحر',
      'Greek theatre facing the sea'
    ),
  ],
  'qasralhaj': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/3/37/Gasr_Al-Hajj.jpg/960px-Gasr_Al-Hajj.jpg',
      'قصر الحاج من الخارج',
      'Qasr al-Hajj from outside'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/3/37/Gasr_Al-Hajj_-_inside.jpg/960px-Gasr_Al-Hajj_-_inside.jpg',
      'الفناء الدائري وغرف التخزين',
      'Circular courtyard and storage cells'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/2/27/Nalut_old_20.jpg/960px-Nalut_old_20.jpg',
      'غرف تخزين في قصر نالوت',
      'Storage cells at Nalut'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c7/Nalut1.jpg/960px-Nalut1.jpg',
      'مخازن قصر نالوت',
      'Granary cells of Nalut'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/5/54/Nalut_ruins.jpg/960px-Nalut_ruins.jpg',
      'قصر نالوت في جبل نفوسة',
      'Nalut ksar, Nafusa Mountains'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9f/Nalut_old_2.jpg/960px-Nalut_old_2.jpg',
      'بقايا نالوت القديمة',
      'Old Nalut remains'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/1/1f/Nalut_Ksar.jpg',
      'قصر نالوت: مخزن جبلي شقيق',
      'Nalut ksar, a sister mountain granary'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/8/80/%D9%82%D8%B5%D8%B1_%D9%83%D8%A7%D8%A8%D8%A7%D9%88_2024.jpg/960px-%D9%82%D8%B5%D8%B1_%D9%83%D8%A7%D8%A8%D8%A7%D9%88_2024.jpg',
      'قصر كاباو: مخزن جبلي مماثل',
      'Qasr Kabaw, a sister mountain granary'
    ),
  ],
  'garama': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/5/50/Garma_%28Garama%29_-_Ruinen_der_antiken_Stadt_Garama.jpg/960px-Garma_%28Garama%29_-_Ruinen_der_antiken_Stadt_Garama.jpg',
      'أطلال مدينة جرمة القديمة',
      'Ruins of old Germa'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/a/ac/Germa_-_Garamantengr%C3%A4ber.jpg/960px-Germa_-_Garamantengr%C3%A4ber.jpg',
      'أهرامات وقبور الجرمنتيين',
      'Garamantian pyramid tombs'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c4/Garma_%28Garama%29_-_Ruinen_der_antiken_Stadt_Garma_02.jpg/960px-Garma_%28Garama%29_-_Ruinen_der_antiken_Stadt_Garma_02.jpg',
      'جدران من الطوب اللبن',
      'Mudbrick walls'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6b/Garma_%28Garama%29_-_Ruinen_der_antiken_Stadt_Garma_03.jpg/960px-Garma_%28Garama%29_-_Ruinen_der_antiken_Stadt_Garma_03.jpg',
      'بقايا البيوت الطينية',
      'Remains of mud houses'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/9/96/Garma_%28Garama%29_-_Ruinen_der_antiken_Stadt_Garama_05.jpg/960px-Garma_%28Garama%29_-_Ruinen_der_antiken_Stadt_Garama_05.jpg',
      'أزقة المدينة المتهدمة',
      'Crumbling lanes of the old town'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e9/Echoes_of_Garama%2C_Timeless_Heritage_in_the_Libyan_Sahara.jpg/960px-Echoes_of_Garama%2C_Timeless_Heritage_in_the_Libyan_Sahara.jpg',
      'جرمة في قلب الصحراء الليبية',
      'Germa in the Libyan Sahara'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/9/91/Germa_-_Talsohle_des_Wadi_Mathandous.jpg/960px-Germa_-_Talsohle_des_Wadi_Mathandous.jpg',
      'وادي متخندوش القريب',
      'The nearby Wadi Mathendous'
    ),
  ],
  'silin': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/d/dc/Villa_of_the_Nile_Mosaic_fishermen.jpg/960px-Villa_of_the_Nile_Mosaic_fishermen.jpg',
      'فسيفساء الصيادين من فيلا النيل - لبدة',
      'Fishermen mosaic, Villa of the Nile, Leptis'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/1/12/Musicians_from_the_Zliten_mosaic_2.JPG',
      'موسيقيون في فسيفساء زليتن المجاورة',
      'Musicians, neighbouring Zliten villa mosaic'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/8/8d/Bestiarii.jpg',
      'إفريز صيد من فسيفساء زليتن',
      'Hunting frieze from the Zliten mosaic'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/a/ae/Leptis_Magna_%2861%29_%288288891269%29.jpg/960px-Leptis_Magna_%2861%29_%288288891269%29.jpg',
      'ساحل لبدة القريب من سيلين',
      'The Leptis coast near Silin'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/4/42/25_Eastern_Baths.jpg/960px-25_Eastern_Baths.jpg',
      'حمّامات رومانية في لبدة',
      'Roman baths at Leptis'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d4/1010_Kreuzfahrt_G_503_%285129697978%29.jpg/960px-1010_Kreuzfahrt_G_503_%285129697978%29.jpg',
      'فسيفساء سفينة رومانية',
      'Roman ship mosaic'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9a/Red_Castle_Museum.jpg/960px-Red_Castle_Museum.jpg',
      'متحف السرايا الحمراء - طرابلس',
      'Red Castle Museum, Tripoli'
    ),
  ],
  'gaberoun': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/0/07/Lake_Gaberoun_%285282881127%29.jpg/960px-Lake_Gaberoun_%285282881127%29.jpg',
      'بحيرة قبرعون',
      'Lake Gaberoun'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/2/22/Gaberoun.jpg/960px-Gaberoun.jpg',
      'البحيرة بين الكثبان',
      'The lake among the dunes'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8d/Alfejej_-_Oase_Gabrun%2C_See%2C_von_Palmen_ums%C3%A4umt.jpg/960px-Alfejej_-_Oase_Gabrun%2C_See%2C_von_Palmen_ums%C3%A4umt.jpg',
      'بحيرة يحفّها النخيل',
      'Palm-fringed lake'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8e/Alfejej_-_Oase_Gabrun%2C_Dattelpalme_mit_See.jpg/960px-Alfejej_-_Oase_Gabrun%2C_Dattelpalme_mit_See.jpg',
      'نخلة على ضفة البحيرة',
      'A palm on the shore'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/7/78/Alfejej_-_Oase_Gabrun%2C_Dattelpalmen.jpg/960px-Alfejej_-_Oase_Gabrun%2C_Dattelpalmen.jpg',
      'بساتين النخيل',
      'Palm groves'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/2/28/Libya_5391_Ubari_Lakes_Luca_Galuzzi_2007.jpg/960px-Libya_5391_Ubari_Lakes_Luca_Galuzzi_2007.jpg',
      'بحيرات أوباري',
      'The Ubari lakes'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/6/60/The_Mandara_Lakes.jpg/960px-The_Mandara_Lakes.jpg',
      'بحيرة مندرة',
      'Mandara lake'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/a/ab/Um_el_Maa_Libya_2002_a.jpg/960px-Um_el_Maa_Libya_2002_a.jpg',
      'بحيرة أم الماء',
      'Umm al-Maa lake'
    ),
  ],
  'waw': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/e/ec/Wau-en-Namus-1.jpg/960px-Wau-en-Namus-1.jpg',
      'المخروط البركاني والبحيرات',
      'Volcanic cone and lakes'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/1/15/Wau-en-Namus-2.jpg/960px-Wau-en-Namus-2.jpg',
      'بحيرة زرقاء ونخيل في الفوهة',
      'Blue lake and palms in the crater'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d8/Waw_an-Namus-gr%C3%BCner_See.jpg/960px-Waw_an-Namus-gr%C3%BCner_See.jpg',
      'البحيرة الخضراء',
      'The green lake'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/7/76/Waw_an-Namus-roter_See.jpg/960px-Waw_an-Namus-roter_See.jpg',
      'البحيرة الحمراء',
      'The red lake'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/d/dd/Waw_an-Namus-Zentrum.jpg/960px-Waw_an-Namus-Zentrum.jpg',
      'مركز الفوهة',
      'The centre of the caldera'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/3/32/Waw_an-Namus-zentraler_Krater.jpg/960px-Waw_an-Namus-zentraler_Krater.jpg',
      'الفوهة المركزية',
      'The central crater'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/2/22/Wau-en-Namus_%28crop%29.jpg/960px-Wau-en-Namus_%28crop%29.jpg',
      'المخروط البركاني',
      'The volcanic cone'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/5/53/ISS-65_Waw_an_Namus%2C_Libya.jpg/960px-ISS-65_Waw_an_Namus%2C_Libya.jpg',
      'الفوهة من محطة الفضاء الدولية',
      'The caldera seen from the ISS'
    ),
  ],
  'medusa': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/7/7c/Gorgone_libia_by_marcotambara.jpg',
      'رأس ميدوسا عن قرب',
      'The Medusa head up close'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/9/95/Leptis_Magna_-_Fragment_Kopf.jpg/960px-Leptis_Magna_-_Fragment_Kopf.jpg',
      'رأس ميدوسا في الحجر',
      'Medusa head in stone'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/6/62/Forum_Leptis_Magna_04.JPG/960px-Forum_Leptis_Magna_04.JPG',
      'رؤوس ميدوسا بين أطلال المنتدى',
      'Medusa heads among the forum ruins'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e2/Libya_5420_Leptis_Magna_Luca_Galuzzi_2007.jpg/960px-Libya_5420_Leptis_Magna_Luca_Galuzzi_2007.jpg',
      'ميدالية حجرية في المنتدى السيفيري',
      'Stone medallion in the Severan Forum'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/7/76/7_Severan_Forum.jpg/960px-7_Severan_Forum.jpg',
      'جدران المنتدى السيفيري',
      'Walls of the Severan Forum'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/6/62/6_Severan_Forum.jpg/960px-6_Severan_Forum.jpg',
      'بوابة في المنتدى السيفيري',
      'A doorway in the Severan Forum'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8f/8_Severan_Forum.jpg/960px-8_Severan_Forum.jpg',
      'ممرات المنتدى',
      'Forum passageways'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/3/38/Fig06_Pg11Forum_%2850046550976%29.jpg/960px-Fig06_Pg11Forum_%2850046550976%29.jpg',
      'رسم للأقواس ورؤوس ميدوسا',
      'Drawing of the arcades with Medusa roundels'
    ),
  ],
  'severus': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/0/0a/Bust_of_Septimius_Severus_%28GL_357%29.jpg/960px-Bust_of_Septimius_Severus_%28GL_357%29.jpg',
      'تمثال نصفي لسبتيموس سيفيروس',
      'Bust of Septimius Severus'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/1/13/Septimius_Severus_busto-Musei_Capitolini.jpg/960px-Septimius_Severus_busto-Musei_Capitolini.jpg',
      'تمثال نصفي في متاحف الكابيتول',
      'Bust in the Capitoline Museums'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/f/f6/Leptis_Magna_Arch_of_Septimius_Severus.jpg/960px-Leptis_Magna_Arch_of_Septimius_Severus.jpg',
      'قوس سيبتيموس سيفيروس في لبدة',
      'Arch of Septimius Severus, Leptis'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8e/The_Arch_of_Septimius_Severus_%28Leptis_Magna%29.jpg/960px-The_Arch_of_Septimius_Severus_%28Leptis_Magna%29.jpg',
      'القوس الرباعي الواجهات',
      'The four-way arch'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/d/dd/The_upper_part_the_Arch_of_Septimius_Severus_%28Leptis_Magna%29.jpg/960px-The_upper_part_the_Arch_of_Septimius_Severus_%28Leptis_Magna%29.jpg',
      'الجزء العلوي المزخرف من القوس',
      'Ornate upper section of the arch'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a0/Leptis_Magna_-_Triumphbogen_des_Septimius_Severus_203_n._Chr..jpg/960px-Leptis_Magna_-_Triumphbogen_des_Septimius_Severus_203_n._Chr..jpg',
      'القوس على الطريق الرئيسي',
      'The arch on the main road'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/1/18/The_upper_part_the_Arch_of_Septimius_Severus_in_Leptis_Magna.jpg/960px-The_upper_part_the_Arch_of_Septimius_Severus_in_Leptis_Magna.jpg',
      'أفاريز القوس المنحوتة',
      'The arch\'s carved friezes'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/9/97/Severan_Basilica.JPG/960px-Severan_Basilica.JPG',
      'البازيليكا السيفيرية',
      'The Severan Basilica'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3c/Severan_Basilica_Lepcis_Magna_%2850115876476%29.jpg/960px-Severan_Basilica_Lepcis_Magna_%2850115876476%29.jpg',
      'أعمدة البازيليكا السيفيرية',
      'Columns of the Severan Basilica'
    ),
  ],
  'zliten': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/1/12/Musicians_from_the_Zliten_mosaic_2.JPG',
      'موسيقيون مع الأرغن المائي',
      'Musicians with a water organ'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/0/0d/Musicians_from_Zliten_mosaic.JPG/960px-Musicians_from_Zliten_mosaic.JPG',
      'فرقة موسيقية في الفسيفساء',
      'A band of musicians'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/7/7e/Gladiators_from_the_Zliten_mosaic_3.JPG',
      'مصارعون بدروعهم',
      'Gladiators with their shields'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/8/81/Gladiators_from_the_Zliten_mosaic_4.JPG/960px-Gladiators_from_the_Zliten_mosaic_4.JPG',
      'مشهد في الحلبة',
      'An arena scene'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/8/8d/Bestiarii.jpg',
      'إفريز الصيد والحيوانات',
      'Hunting frieze with animals'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/5/53/Besti%C3%A1rios.jpg',
      'تفاصيل إفريز الحيوانات',
      'Detail of the animal frieze'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d4/1010_Kreuzfahrt_G_503_%285129697978%29.jpg/960px-1010_Kreuzfahrt_G_503_%285129697978%29.jpg',
      'فسيفساء سفينة من متحف طرابلس',
      'Ship mosaic, Tripoli museum'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9a/Red_Castle_Museum.jpg/960px-Red_Castle_Museum.jpg',
      'متحف السرايا الحمراء حيث تُعرض',
      'Red Castle Museum, where it is displayed'
    ),
  ],
  'ghadames_ms': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/0/0e/Folio_in_Maghribi_Script_MET_LC-TR_190_19_1_2019-20190711-01.jpg/960px-Folio_in_Maghribi_Script_MET_LC-TR_190_19_1_2019-20190711-01.jpg',
      'ورقة بالخط المغربي',
      'Folio in Maghribi script'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2e/Maghribi_script.jpg/960px-Maghribi_script.jpg',
      'نموذج من الخط المغربي',
      'Maghribi script sample'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/8/89/Manuscrit_complet_du_Coran%2C_%C3%A9criture_maghr%C3%A9bine%2C_Tlemcen.jpg/960px-Manuscrit_complet_du_Coran%2C_%C3%A9criture_maghr%C3%A9bine%2C_Tlemcen.jpg',
      'مصحف كامل بالخط المغربي - تلمسان',
      'Complete Qur\'an in Maghribi script, Tlemcen'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e5/Coran_in_Kasbah_Museum_of_Tangier_2023.jpg/960px-Coran_in_Kasbah_Museum_of_Tangier_2023.jpg',
      'مصحف في متحف القصبة بطنجة',
      'Qur\'an, Kasbah Museum, Tangier'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/7/76/Folio_from_a_Qur%E2%80%99an%2C_sura_5%2C12-13_%28F1929.69%29.jpg/960px-Folio_from_a_Qur%E2%80%99an%2C_sura_5%2C12-13_%28F1929.69%29.jpg',
      'ورقة مذهّبة من مصحف مغربي',
      'Gilded Maghribi Qur\'an folio'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5c/On_the_Calculation_of_Numbers_in_the_Science_of_Astronomy_WDL466.jpg/960px-On_the_Calculation_of_Numbers_in_the_Science_of_Astronomy_WDL466.jpg',
      'مخطوط صحراوي في علم الفلك',
      'Saharan manuscript on astronomy'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c2/Askiyah%27s_Questions_and_al-Maghili%27s_Answers_%28al-Maghili%27s_Tract_on_Politics%29_WDL36.jpg/960px-Askiyah%27s_Questions_and_al-Maghili%27s_Answers_%28al-Maghili%27s_Tract_on_Politics%29_WDL36.jpg',
      'مخطوط أجوبة المغيلي',
      'Al-Maghili\'s Answers manuscript'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/f/f7/Ghadames_-_Altstadt.jpg/960px-Ghadames_-_Altstadt.jpg',
      'بيت غدامسي حُفظت فيه المخطوطات',
      'A Ghadamesi house where manuscripts were kept'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/f/f0/House_at_Ghadames_%285282834541%29.jpg/960px-House_at_Ghadames_%285282834541%29.jpg',
      'مجلس تقليدي في غدامس',
      'Traditional sitting room in Ghadames'
    ),
  ],
  'apollo_cyrene': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/5/55/Ancient_Stone_Gateway_and_Propylaeum_-_Sanctuary_of_Apollo_Cyrene_Shahat_Libya.jpg/960px-Ancient_Stone_Gateway_and_Propylaeum_-_Sanctuary_of_Apollo_Cyrene_Shahat_Libya.jpg',
      'بوابة حرم أبولون',
      'Gateway of the Sanctuary of Apollo'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/c/ca/Sanctuary_of_Apollo_from_Fountain_View_-_Cyrene_Shahat_Libya.jpg/960px-Sanctuary_of_Apollo_from_Fountain_View_-_Cyrene_Shahat_Libya.jpg',
      'الحرم من جهة النبع',
      'The sanctuary from the spring'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/2/21/CireneSantuarioApollo01.jpg/960px-CireneSantuarioApollo01.jpg',
      'مشهد عام للحرم',
      'Overview of the sanctuary'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/7/71/CireneTempioApollo.jpg/960px-CireneTempioApollo.jpg',
      'أعمدة معبد أبولون',
      'Columns of the Temple of Apollo'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e9/Roman_Propylea%2C_Shahhat%2C_Libya.jpg/960px-Roman_Propylea%2C_Shahhat%2C_Libya.jpg',
      'البوابة الرومانية',
      'The Roman propylaea'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/5/58/Temple_of_Apollo%2C_Cyrene_%2850144963856%29.jpg/960px-Temple_of_Apollo%2C_Cyrene_%2850144963856%29.jpg',
      'معبد أبولون وأعمدته',
      'Temple of Apollo and its columns'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/5/54/Temple_of_Apollo%2C_Cyrene.jpg/960px-Temple_of_Apollo%2C_Cyrene.jpg',
      'الحرم من الجو',
      'The sanctuary from the air'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/4/45/350A6967%D9%85%D8%AF%D9%8A%D9%86%D8%A9_%D8%B4%D8%AD%D8%A7%D8%AA_%D9%84%D9%8A%D8%A8%D9%8A%D8%A7.jpg/960px-350A6967%D9%85%D8%AF%D9%8A%D9%86%D8%A9_%D8%B4%D8%AD%D8%A7%D8%AA_%D9%84%D9%8A%D8%A8%D9%8A%D8%A7.jpg',
      'مدينة شحات الأثرية',
      'The ancient city of Shahat'
    ),
  ],
  // ── Batch 1: newer catalog entries (verified Wikimedia Commons) ──
  'leptis_theatre': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3f/Theatre%2C_Leptis_Magna%2C_Libya.jpg/960px-Theatre%2C_Leptis_Magna%2C_Libya.jpg',
      'مدرجات مسرح لبدة المطلة على البحر',
      'The seating of the Leptis theatre, facing the sea'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2c/Inscription_Theatre_Leptis_Magna_Libya.JPG/960px-Inscription_Theatre_Leptis_Magna_Libya.JPG',
      'نقش الإهداء على مسرح لبدة',
      'The dedicatory inscription of the theatre'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/4/48/Leptis_Magna_sc%C3%A8ne_du_theatre.jpg/960px-Leptis_Magna_sc%C3%A8ne_du_theatre.jpg',
      'واجهة منصة المسرح وأعمدتها',
      'The stage front and its columns'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/1/18/The_Theatre_of_Leptis_Magna.jpg/960px-The_Theatre_of_Leptis_Magna.jpg',
      'مسرح لبدة الكبرى',
      'The Theatre of Leptis Magna'
    ),
  ],
  'severus_arch': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/f/f6/Leptis_Magna_Arch_of_Septimius_Severus.jpg/960px-Leptis_Magna_Arch_of_Septimius_Severus.jpg',
      'قوس سبتيموس سيفيروس في لبدة',
      'The Arch of Septimius Severus at Leptis'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/b/be/Leptis_Magna_Severus_Septimius_Tak%C4%B1_tavan%C4%B1.jpg/960px-Leptis_Magna_Severus_Septimius_Tak%C4%B1_tavan%C4%B1.jpg',
      'سقف القوس من الداخل',
      'The vault of the arch from below'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/d/dd/The_upper_part_the_Arch_of_Septimius_Severus_%28Leptis_Magna%29.jpg/960px-The_upper_part_the_Arch_of_Septimius_Severus_%28Leptis_Magna%29.jpg',
      'الجزء العلوي من القوس ونقوشه',
      'The upper part of the arch and its reliefs'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a0/Leptis_Magna_-_Triumphbogen_des_Septimius_Severus_203_n._Chr..jpg/960px-Leptis_Magna_-_Triumphbogen_des_Septimius_Severus_203_n._Chr..jpg',
      'قوس النصر الذي شُيّد عام 203م',
      'The triumphal arch raised in 203 AD'
    ),
  ],
  'hadrian_baths': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/8/80/Latrines_Leptis_Magna.JPG/960px-Latrines_Leptis_Magna.JPG',
      'المراحيض الرخامية في حمامات هادريان',
      'The marble latrines of the Hadrianic Baths'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/1/1a/Leptis_Magna_-_Latrinen_in_den_hadrianischen_Thermen.jpg/960px-Leptis_Magna_-_Latrinen_in_den_hadrianischen_Thermen.jpg',
      'المراحيض العامة في حمامات هادريان',
      'The public latrines of the Hadrianic Baths'
    ),
  ],
  'severan_forum': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/7/76/7_Severan_Forum.jpg/960px-7_Severan_Forum.jpg',
      'أعمدة المنتدى وأقواسه',
      'Columns and arcades of the forum'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8f/8_Severan_Forum.jpg/960px-8_Severan_Forum.jpg',
      'أطلال المنتدى السيفيري',
      'Ruins of the Severan Forum'
    ),
  ],
  'sabratha_theatre': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a6/Theatre_of_Sabratha%2C_Libya.jpg/960px-Theatre_of_Sabratha%2C_Libya.jpg',
      'مسرح صبراتة وواجهته ذات الطوابق الثلاثة',
      'Sabratha theatre and its three-storey stage front'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8f/Sabratha_Theatre_-_007.JPG/960px-Sabratha_Theatre_-_007.JPG',
      'أعمدة واجهة المسرح',
      'Columns of the stage front'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Sabratha_theatre_14.jpg/960px-Sabratha_theatre_14.jpg',
      'مسرح صبراتة',
      'The Theatre of Sabratha'
    ),
  ],
  'tripoli_medina': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/3/36/Street_in_old_Tripoli_%285282720373%29.jpg/960px-Street_in_old_Tripoli_%285282720373%29.jpg',
      'زقاق في المدينة القديمة بطرابلس',
      'A lane in the Old City of Tripoli'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/f/f6/Jammah_An-Naggah.JPG/960px-Jammah_An-Naggah.JPG',
      'جامع الناقة في المدينة القديمة',
      'Al-Naqa Mosque in the Old City'
    ),
  ],
  'national_museum': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9a/Red_Castle_Museum.jpg/960px-Red_Castle_Museum.jpg',
      'متحف السرايا الحمراء',
      'The Red Castle Museum'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3a/Artifact_at_Tripoli_Museum.jpg/960px-Artifact_at_Tripoli_Museum.jpg',
      'قطعة أثرية في متحف طرابلس',
      'An artifact in the Tripoli museum'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/7/72/Roman_mosaic%2C_Tripoli_Museum%2C_Libya.jpg/960px-Roman_mosaic%2C_Tripoli_Museum%2C_Libya.jpg',
      'فسيفساء رومانية في متحف طرابلس',
      'A Roman mosaic in the Tripoli museum'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/6/67/Three_Graces%2C_Tripoli_Museum%2C_Libya_%283042179766%29.jpg/960px-Three_Graces%2C_Tripoli_Museum%2C_Libya_%283042179766%29.jpg',
      'منحوتة الحسناوات الثلاث',
      'The Three Graces sculpture'
    ),
  ],
  'dragut_mosque': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/0/02/Fonds_Andr%C3%A9_Raymond_%281925-2011%29_-_Libye_-_Tripoli_-_Mosqu%C3%A9e_Dargut_-_Mihrab_%28M%C3%A9diHAL_4232835%29.jpg/960px-Fonds_Andr%C3%A9_Raymond_%281925-2011%29_-_Libye_-_Tripoli_-_Mosqu%C3%A9e_Dargut_-_Mihrab_%28M%C3%A9diHAL_4232835%29.jpg',
      'محراب جامع درغوت',
      'The mihrab of the Dragut Mosque'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/1/13/Fonds_Andr%C3%A9_Raymond_%281925-2011%29_-_Libye_-_Tripoli_-_Mosqu%C3%A9e_Dargut_-_Toit_et_minaret_%28M%C3%A9diHAL_4232895%29.jpg/960px-Fonds_Andr%C3%A9_Raymond_%281925-2011%29_-_Libye_-_Tripoli_-_Mosqu%C3%A9e_Dargut_-_Toit_et_minaret_%28M%C3%A9diHAL_4232895%29.jpg',
      'سقف الجامع ومئذنته',
      'The mosque roof and minaret'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/9/99/Fonds_Andr%C3%A9_Raymond_%281925-2011%29_-_Libye_-_Tripoli_-_Mosqu%C3%A9e_Dargut_-_Fa%C3%A7ade_nord-ouest_%28M%C3%A9diHAL_4232785%29.jpg/960px-Fonds_Andr%C3%A9_Raymond_%281925-2011%29_-_Libye_-_Tripoli_-_Mosqu%C3%A9e_Dargut_-_Fa%C3%A7ade_nord-ouest_%28M%C3%A9diHAL_4232785%29.jpg',
      'الواجهة الشمالية الغربية للجامع',
      'The north-west facade of the mosque'
    ),
  ],
  'gurgi_mosque': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c3/Gurgi_Mosque_Exterior_Tripoli_Libya.JPG/960px-Gurgi_Mosque_Exterior_Tripoli_Libya.JPG',
      'جامع قرجي من الخارج',
      'Gurgi Mosque from outside'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/0/06/Gurgi_Mosque_Interior_Tripoli_Libya.JPG/960px-Gurgi_Mosque_Interior_Tripoli_Libya.JPG',
      'قاعة الصلاة في جامع قرجي',
      'The prayer hall of the Gurgi Mosque'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6c/Tripoli_-_Gurgi-Moschee_1833_bis_34_erbaut%2C_Wand_mit_Fayencen.jpg/960px-Tripoli_-_Gurgi-Moschee_1833_bis_34_erbaut%2C_Wand_mit_Fayencen.jpg',
      'جدار مكسوّ بالبلاط الخزفي',
      'A wall clad in ceramic tiles'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/9/90/Gurji_Mosque_from_Marcous_Arch%2C_Tripoli_-_Libya.jpg/960px-Gurji_Mosque_from_Marcous_Arch%2C_Tripoli_-_Libya.jpg',
      'جامع قرجي من جهة قوس ماركوس أوريليوس',
      'Gurgi Mosque seen from the Arch of Marcus Aurelius'
    ),
  ],
  'karamanli_mosque': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/6/65/Ahmed_Pasha_Karamanli_Mosque_on_Souq_El_Mushir_Street_Tripoli_Libya.JPG/960px-Ahmed_Pasha_Karamanli_Mosque_on_Souq_El_Mushir_Street_Tripoli_Libya.JPG',
      'جامع أحمد باشا القرمانلي في شارع سوق المشير',
      'The Karamanli Mosque on Souq al-Mushir street'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/4/49/Ahmed_Pasha_Karamanli_Mosque_Interior_Tripoli_Libya.JPG/960px-Ahmed_Pasha_Karamanli_Mosque_Interior_Tripoli_Libya.JPG',
      'داخل جامع القرمانلي',
      'Inside the Karamanli Mosque'
    ),
  ],
  'ghirza': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3f/Ghirza_NecropoliS_Tomba1.jpg/960px-Ghirza_NecropoliS_Tomba1.jpg',
      'ضريح في المقبرة الجنوبية بغيرزة',
      'A tomb in the southern necropolis of Ghirza'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/5/56/Mausoleum_at_Ghirza%2C_Libya_%286224198960%29.jpg/960px-Mausoleum_at_Ghirza%2C_Libya_%286224198960%29.jpg',
      'ضريح في وادي غيرزة',
      'A mausoleum in Wadi Ghirza'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/1/1e/Ghirza_NecropoliN_TombaA_LatoS.jpg/960px-Ghirza_NecropoliN_TombaA_LatoS.jpg',
      'ضريح في المقبرة الشمالية بغيرزة',
      'A tomb in the northern necropolis of Ghirza'
    ),
  ],
  'nalut': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c7/Nalut1.jpg/960px-Nalut1.jpg',
      'نالوت على حافة الجبل',
      'Nalut on the mountain edge'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/5/54/Nalut_ruins.jpg/960px-Nalut_ruins.jpg',
      'أطلال نالوت القديمة',
      'Ruins of old Nalut'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9f/Nalut_old_2.jpg/960px-Nalut_old_2.jpg',
      'البلدة القديمة في نالوت',
      'The old town of Nalut'
    ),
  ],
  'jadu': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7e/Near_Jadu_1_-_panoramio.jpg/960px-Near_Jadu_1_-_panoramio.jpg',
      'طبيعة الجبل قرب جادو',
      'Mountain landscape near Jadu'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/9/96/Jadu%2Csouth_side_-_panoramio.jpg/960px-Jadu%2Csouth_side_-_panoramio.jpg',
      'الجهة الجنوبية من جادو',
      'The south side of Jadu'
    ),
  ],
  'matkhandouch': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/1/11/Mathendous_giraffes.jpg/960px-Mathendous_giraffes.jpg',
      'نقش الزرافات في وادي متخندوش',
      'Giraffe engravings in Wadi Mathendous'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/9/99/Mathendous_elephant.jpg/960px-Mathendous_elephant.jpg',
      'نقش فيل',
      'An elephant engraving'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/8/83/Mathendous_fighting_cats.jpg/960px-Mathendous_fighting_cats.jpg',
      'نقش «القطط المتقاتلة» الشهير',
      'The famous “fighting cats” engraving'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4e/Wadi_Mathandous%2C_Felsgravur_Krokodil.jpg/960px-Wadi_Mathandous%2C_Felsgravur_Krokodil.jpg',
      'نقش تمساح',
      'A crocodile engraving'
    ),
  ],
  'teshuinat': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/c/ce/Rock-Art_Sites_of_Tadrart_Acacus-109792.jpg/960px-Rock-Art_Sites_of_Tadrart_Acacus-109792.jpg',
      'موقع فن صخري في تادرارت أكاكوس',
      'A rock-art site in the Tadrart Acacus'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/9/91/Tadrart_Acacus_1.jpg/960px-Tadrart_Acacus_1.jpg',
      'جبال تادرارت أكاكوس',
      'The Tadrart Acacus mountains'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/9/93/Libya_4924_Pictograms_Tadrart_Acacus_Luca_Galuzzi_2007.jpg/960px-Libya_4924_Pictograms_Tadrart_Acacus_Luca_Galuzzi_2007.jpg',
      'رسوم صخرية في أكاكوس',
      'Rock paintings in the Acacus'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/c/cc/Libya_5041_Petroglyphs_Tadrart_Acacus_Luca_Galuzzi_2007.jpg/960px-Libya_5041_Petroglyphs_Tadrart_Acacus_Luca_Galuzzi_2007.jpg',
      'نقوش صخرية في أكاكوس',
      'Rock engravings in the Acacus'
    ),
  ],
  // ── Batch 2: verified Wikimedia Commons ──
  'ubari_sand_sea': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b3/Libya_4709_Idehan_Ubari_Luca_Galuzzi_2007.jpg/960px-Libya_4709_Idehan_Ubari_Luca_Galuzzi_2007.jpg',
      'بحر الرمال في أوباري',
      'The Ubari sand sea'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/f/f8/Ubari_and_Murzuq_sand_seas%2C_Libya_ESA237892.jpg/960px-Ubari_and_Murzuq_sand_seas%2C_Libya_ESA237892.jpg',
      'رملتا أوباري ومرزق من الفضاء',
      'The Ubari and Murzuq sand seas from space'
    ),
  ],
  'umm_alma': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7e/Um_El_Ma.jpg/960px-Um_El_Ma.jpg',
      'بحيرة أم الماء بين الكثبان',
      'Umm al-Maa lake among the dunes'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/a/ab/Um_el_Maa_Libya_2002_a.jpg/960px-Um_el_Maa_Libya_2002_a.jpg',
      'بحيرة أم الماء عام 2002',
      'Umm al-Maa lake in 2002'
    ),
  ],
  'mandara': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/2/28/Libya_5391_Ubari_Lakes_Luca_Galuzzi_2007.jpg/960px-Libya_5391_Ubari_Lakes_Luca_Galuzzi_2007.jpg',
      'بحيرات أوباري',
      'The Ubari lakes'
    ),
  ],
  'ghat_old': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b0/%D9%82%D9%84%D8%B9%D8%A9_%D8%BA%D8%A7%D8%AA_%D8%A7%D9%84%D8%A3%D8%AB%D8%B1%D9%8A%D8%A9.jpg/960px-%D9%82%D9%84%D8%B9%D8%A9_%D8%BA%D8%A7%D8%AA_%D8%A7%D9%84%D8%A3%D8%AB%D8%B1%D9%8A%D8%A9.jpg',
      'قلعة غات الأثرية',
      'The historic fort of Ghat'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b2/Ghat_-_Gasse_in_der_Altstadt.jpg/960px-Ghat_-_Gasse_in_der_Altstadt.jpg',
      'زقاق في البلدة القديمة',
      'A lane in the old town'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Ghat_-_Sicht_von_der_Festung_02.jpg/960px-Ghat_-_Sicht_von_der_Festung_02.jpg',
      'غات كما تُرى من القلعة',
      'Ghat seen from the fort'
    ),
  ],
  'murzuq_old': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/0/05/%D8%A7%D9%84%D9%82%D9%84%D8%B9%D8%A9_%D9%88_%D8%A7%D9%84%D9%85%D8%B3%D8%AC%D8%AF_%D8%A7%D9%84%D8%B9%D8%AA%D9%8A%D9%82_%D9%85%D8%B1%D8%B2%D9%82_%D9%84%D9%8A%D8%A8%D9%8A%D8%A7.jpg/960px-%D8%A7%D9%84%D9%82%D9%84%D8%B9%D8%A9_%D9%88_%D8%A7%D9%84%D9%85%D8%B3%D8%AC%D8%AF_%D8%A7%D9%84%D8%B9%D8%AA%D9%8A%D9%82_%D9%85%D8%B1%D8%B2%D9%82_%D9%84%D9%8A%D8%A8%D9%8A%D8%A7.jpg',
      'القلعة والمسجد العتيق في مرزق',
      'The fort and old mosque of Murzuq'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/a/ab/Murzuq_-_Durchgang_zur_Festung_Qala_at_Turk.jpg/960px-Murzuq_-_Durchgang_zur_Festung_Qala_at_Turk.jpg',
      'ممر إلى القلعة التركية',
      'A passage to the Turkish fort'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c7/Murzuq_-_Eingangstor_der_Festung_Quala_at_Turk.jpg/960px-Murzuq_-_Eingangstor_der_Festung_Quala_at_Turk.jpg',
      'بوابة القلعة التركية',
      'The gate of the Turkish fort'
    ),
  ],
  'zeus_temple': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/8/82/Temple_of_Zeus_-_Cyrene.jpg/960px-Temple_of_Zeus_-_Cyrene.jpg',
      'معبد زيوس في قورينا',
      'The Temple of Zeus at Cyrene'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/6/62/Ville_de_Cyr%C3%A8ne_en_Libye_._Temple_de_Zeus_int%C3%A9rieur.jpg/960px-Ville_de_Cyr%C3%A8ne_en_Libye_._Temple_de_Zeus_int%C3%A9rieur.jpg',
      'داخل معبد زيوس',
      'Inside the Temple of Zeus'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c0/Temple_of_Zeus_in_Cyrene.jpg/960px-Temple_of_Zeus_in_Cyrene.jpg',
      'معبد زيوس الدوري',
      'The Doric Temple of Zeus'
    ),
  ],
  'apollo_temple': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/5/58/Temple_of_Apollo%2C_Cyrene_%2850144963856%29.jpg/960px-Temple_of_Apollo%2C_Cyrene_%2850144963856%29.jpg',
      'معبد أبولو في قورينا',
      'The Temple of Apollo at Cyrene'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/7/74/CireneSantuarioApolloPortico.jpg/960px-CireneSantuarioApolloPortico.jpg',
      'رواق في حرم أبولو',
      'A portico in the sanctuary of Apollo'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/5/54/Temple_of_Apollo%2C_Cyrene.jpg/960px-Temple_of_Apollo%2C_Cyrene.jpg',
      'أطلال معبد أبولو',
      'Ruins of the Temple of Apollo'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d3/Temple_of_Apollo_Columns_and_Hillside_View_-_Cyrene_Shahat_Libya.jpg/960px-Temple_of_Apollo_Columns_and_Hillside_View_-_Cyrene_Shahat_Libya.jpg',
      'أعمدة المعبد وسفح التل',
      'Temple columns and the hillside'
    ),
  ],
  'aphrodite_temple': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/2/21/CireneSantuarioApollo01.jpg/960px-CireneSantuarioApollo01.jpg',
      'حرم أبولو في قورينا',
      'The sanctuary of Apollo at Cyrene'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/c/ce/CireneSantuarioApollo02.jpg/960px-CireneSantuarioApollo02.jpg',
      'معابد الحرم ومذابحه',
      'Temples and altars of the sanctuary'
    ),
  ],
  'cyrene_theatre': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/c/cd/Greek_Theatre%2C_Cyrene_%2850144938256%29.jpg/960px-Greek_Theatre%2C_Cyrene_%2850144938256%29.jpg',
      'مدرجات المسرح المطلة على السهل',
      'The theatre seats overlooking the plain'
    ),
  ],
  'cyrene_agora': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8f/CireneAgor%C3%A0Altari.jpg/960px-CireneAgor%C3%A0Altari.jpg',
      'مذابح في الأغورا',
      'Altars in the Agora'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a3/CireneAgor%C3%A0MonVittoriaNavale1999.jpg/960px-CireneAgor%C3%A0MonVittoriaNavale1999.jpg',
      'نصب النصر البحري',
      'The Naval Victory monument'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/5/57/29_W_Agora_propylaeum.jpg/960px-29_W_Agora_propylaeum.jpg',
      'المدخل الغربي للأغورا',
      'The western gateway of the Agora'
    ),
  ],
  'tocra': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/5/55/Tocra_old_entrance.jpg/960px-Tocra_old_entrance.jpg',
      'المدخل القديم لتوكرة',
      'The old entrance of Tocra'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/0/09/TOCRA_CASTLE.jpg/960px-TOCRA_CASTLE.jpg',
      'قلعة توكرة',
      'Tocra castle'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/1/1f/General_view_of_Tocra_Castle_ruins_and_defensive_tower%2C_Libya.jpg/960px-General_view_of_Tocra_Castle_ruins_and_defensive_tower%2C_Libya.jpg',
      'أطلال القلعة وبرجها الدفاعي',
      'The castle ruins and defensive tower'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/3/39/Ancient_Greek_inscription_on_rock-cut_tomb_in_Tocra%2C_Libya.jpg/960px-Ancient_Greek_inscription_on_rock-cut_tomb_in_Tocra%2C_Libya.jpg',
      'نقش إغريقي على مقبرة منحوتة في الصخر',
      'A Greek inscription on a rock-cut tomb'
    ),
  ],
  'jebel_akhdar': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/7/76/Jabal_Akhdar_near_Cyrene_Eastern_Libya.jpg/960px-Jabal_Akhdar_near_Cyrene_Eastern_Libya.jpg',
      'الجبل الأخضر قرب قورينا',
      'Jebel Akhdar near Cyrene'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/4/46/A_Wadi_el_Kouf_cave.jpg/960px-A_Wadi_el_Kouf_cave.jpg',
      'كهف في وادي الكوف',
      'A cave in Wadi al-Kuf'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5d/Wadi_Al-Kuf_Bridge%2C_Jebel_Al-Akhdar%2C_Libya.jpg/960px-Wadi_Al-Kuf_Bridge%2C_Jebel_Al-Akhdar%2C_Libya.jpg',
      'جسر وادي الكوف',
      'The Wadi al-Kuf bridge'
    ),
  ],
  'derna': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/5/56/Port_of_Derna.jpg/960px-Port_of_Derna.jpg',
      'ميناء درنة',
      'The port of Derna'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Mosque_and_Shrine_of_Sahaba_in_Derna%2C_Libya.jpg/960px-Mosque_and_Shrine_of_Sahaba_in_Derna%2C_Libya.jpg',
      'مسجد الصحابة وأضرحتهم في درنة',
      'The Sahaba Mosque and shrine in Derna'
    ),
  ],
  'benghazi_museum': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/6/63/Hesperides_ruins.JPG/960px-Hesperides_ruins.JPG',
      'أطلال يوسبيريدس، بنغازي القديمة',
      'Ruins of Euesperides, ancient Benghazi'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7b/Bengasi_%28cirenaica%29%2C_donne_danzanti%2C_200_ac..JPG/960px-Bengasi_%28cirenaica%29%2C_donne_danzanti%2C_200_ac..JPG',
      'نقش الراقصات من بنغازي (نحو 200 ق.م)',
      'Relief of dancing women from Benghazi (c. 200 BC)'
    ),
  ],
  'venus_cyrene': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/9/90/Roma._M._Naz._Venere_di_Cirene_-_DPLA_-_f846df05f556bfb05e69147adaa86920_%28page_1%29.jpg/960px-Roma._M._Naz._Venere_di_Cirene_-_DPLA_-_f846df05f556bfb05e69147adaa86920_%28page_1%29.jpg',
      'فينوس قورينا في المتحف الوطني بروما',
      'The Venus of Cyrene in the National Museum, Rome'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8b/Roma._M._Naz._Venere_di_Cirene_-_DPLA_-_f846df05f556bfb05e69147adaa86920_%28page_2%29.jpg/960px-Roma._M._Naz._Venere_di_Cirene_-_DPLA_-_f846df05f556bfb05e69147adaa86920_%28page_2%29.jpg',
      'فينوس قورينا من زاوية أخرى',
      'The Venus of Cyrene from another angle'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d9/Esquiline_Venus_en_Venus_van_Cyrene%2C_GD000095.jpg/960px-Esquiline_Venus_en_Venus_van_Cyrene%2C_GD000095.jpg',
      'فينوس الإسكويلين وفينوس قورينا',
      'The Esquiline Venus and the Venus of Cyrene'
    ),
  ],
  // ── Batch 3: verified Wikimedia Commons ──
  'asclepius_cyrene': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7a/1._Marble_statue_of_Asklepios%2C_god_of_medicine._From_Cyrene_%28Libya%29%2C_2nd_century_CE._Museum_of_Scotland%2C_Edinburgh.jpg/960px-1._Marble_statue_of_Asklepios%2C_god_of_medicine._From_Cyrene_%28Libya%29%2C_2nd_century_CE._Museum_of_Scotland%2C_Edinburgh.jpg',
      'تمثال أسكليبيوس الرخامي من قورينا',
      'The marble Asclepius from Cyrene'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c4/4._Marble_statue_of_Asklepios%2C_god_of_medicine._From_Cyrene_%28Libya%29%2C_2nd_century_CE._Museum_of_Scotland%2C_Edinburgh.jpg/960px-4._Marble_statue_of_Asklepios%2C_god_of_medicine._From_Cyrene_%28Libya%29%2C_2nd_century_CE._Museum_of_Scotland%2C_Edinburgh.jpg',
      'تفاصيل تمثال أسكليبيوس',
      'Detail of the Asclepius statue'
    ),
  ],
  'dionysus_sabratha': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e1/Sabratha_-_Museum_mit_Funden_aus_der_R%C3%B6merzeit%2C_Mosaik_05.jpg/960px-Sabratha_-_Museum_mit_Funden_aus_der_R%C3%B6merzeit%2C_Mosaik_05.jpg',
      'فسيفساء في متحف صبراتة',
      'A mosaic in the Sabratha museum'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/4/41/Sabratha_-_Museum_mit_Funden_aus_der_R%C3%B6merzeit%2C_Mosaik_06.jpg/960px-Sabratha_-_Museum_mit_Funden_aus_der_R%C3%B6merzeit%2C_Mosaik_06.jpg',
      'لوحة فسيفساء من صبراتة',
      'A mosaic panel from Sabratha'
    ),
  ],
  'hadrian_statue': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/1/10/Marble_torso_of_the_Emperor_Hadrian_in_military_dress%2C_from_Cyrene%2C_ca._130-138%2C_British_Museum%2C_London_%2814186692364%29.jpg/960px-Marble_torso_of_the_Emperor_Hadrian_in_military_dress%2C_from_Cyrene%2C_ca._130-138%2C_British_Museum%2C_London_%2814186692364%29.jpg',
      'جذع تمثال هادريان بالزي العسكري من قورينا',
      'Torso of Hadrian in military dress, from Cyrene'
    ),
  ],
  'sabratha_marine': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b5/Mosaic_Sabratha_09.JPG/960px-Mosaic_Sabratha_09.JPG',
      'فسيفساء من صبراتة',
      'Mosaic from Sabratha'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/4/48/Mosaic_-_Sabratha_museum.JPG/960px-Mosaic_-_Sabratha_museum.JPG',
      'فسيفساء في متحف صبراتة',
      'Mosaic in the Sabratha museum'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d7/Mosaic_Sabratha_02.JPG/960px-Mosaic_Sabratha_02.JPG',
      'تفاصيل فسيفساء صبراتة',
      'Detail of a Sabratha mosaic'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/c/cf/Mosaic_Sabratha_01.JPG/960px-Mosaic_Sabratha_01.JPG',
      'أرضية فسيفساء من صبراتة',
      'A mosaic floor from Sabratha'
    ),
  ],
  'silphium_coin': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c4/Kyrene_-_435-375_BC_-_silver_tetradrachm_-_silphium_plant_-_head_of_Zeus_Ammon_-_M%C3%BCnchen_SMS.jpg/960px-Kyrene_-_435-375_BC_-_silver_tetradrachm_-_silphium_plant_-_head_of_Zeus_Ammon_-_M%C3%BCnchen_SMS.jpg',
      'عملة قورينا: السلفيوم ورأس زيوس آمون',
      'Cyrene coin: silphium and head of Zeus Ammon'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3f/Kyrene_-_480-460_BC_-_silver_tetradrachm_-_silphium_plant_-_head_of_Zeus_Ammon_-_Berlin_MK_AM_18216670.jpg/960px-Kyrene_-_480-460_BC_-_silver_tetradrachm_-_silphium_plant_-_head_of_Zeus_Ammon_-_Berlin_MK_AM_18216670.jpg',
      'تترادرخما من قورينا (480–460 ق.م)',
      'Tetradrachm of Cyrene (480–460 BC)'
    ),
  ],
  'ptolemaic_coins': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c0/Monnaie_-_1-3_de_stat%C3%A8re%2C_or%2C_Cyr%C3%A8ne_%28%3F%29_Cyr%C3%A9na%C3%AFque%2C_Magas_-_btv1b84810292_%281_of_2%29.jpg/960px-Monnaie_-_1-3_de_stat%C3%A8re%2C_or%2C_Cyr%C3%A8ne_%28%3F%29_Cyr%C3%A9na%C3%AFque%2C_Magas_-_btv1b84810292_%281_of_2%29.jpg',
      'ثلث ستاتير ذهبي من عهد ماغاس',
      'Gold third-stater of Magas'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/2/22/Monnaie_-_1-3_de_stat%C3%A8re%2C_or%2C_Cyr%C3%A8ne_%28%3F%29_Cyr%C3%A9na%C3%AFque%2C_Magas_-_btv1b84810292_%282_of_2%29.jpg/960px-Monnaie_-_1-3_de_stat%C3%A8re%2C_or%2C_Cyr%C3%A8ne_%28%3F%29_Cyr%C3%A9na%C3%AFque%2C_Magas_-_btv1b84810292_%282_of_2%29.jpg',
      'الوجه الآخر لعملة ماغاس الذهبية',
      'Reverse of the gold coin of Magas'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2d/Kyrene_-_king_Magas_-_308-277_BC_-_gold_tetrobol_-_youth_on_horseback_-_silphium_plant_-_M%C3%BCnchen_SMS.jpg/960px-Kyrene_-_king_Magas_-_308-277_BC_-_gold_tetrobol_-_youth_on_horseback_-_silphium_plant_-_M%C3%BCnchen_SMS.jpg',
      'عملة ذهبية لماغاس: فارس ونبات السلفيوم',
      'Gold coin of Magas: horseman and silphium'
    ),
  ],
  'leptis_coins': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/7/75/Monnaie_-_Bronze%2C_Leptis_Magna%2C_Syrtique_-_btv1b11318816x_%281_of_2%29.jpg/960px-Monnaie_-_Bronze%2C_Leptis_Magna%2C_Syrtique_-_btv1b11318816x_%281_of_2%29.jpg',
      'عملة برونزية من لبدة',
      'Bronze coin of Leptis Magna'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/4/47/Monnaie_-_Bronze%2C_Leptis_Magna%2C_Syrtique_-_btv1b8483482f_%281_of_2%29.jpg/960px-Monnaie_-_Bronze%2C_Leptis_Magna%2C_Syrtique_-_btv1b8483482f_%281_of_2%29.jpg',
      'عملة برونزية أخرى من دار سك لبدة',
      'Another bronze coin from the Leptis mint'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/e/ef/Monnaie_-_Bronze%2C_Leptis_Magna%2C_Syrtique_-_btv1b8483471n_%281_of_2%29.jpg/960px-Monnaie_-_Bronze%2C_Leptis_Magna%2C_Syrtique_-_btv1b8483471n_%281_of_2%29.jpg',
      'برونزية من لبدة في المكتبة الوطنية الفرنسية',
      'Bronze of Leptis in the Bibliothèque nationale de France'
    ),
  ],
  'cyrene_inscriptions': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/5/54/Hadrian_Inschrift_Kyrene.JPG/960px-Hadrian_Inschrift_Kyrene.JPG',
      'نقش باسم هادريان في قورينا',
      'An inscription naming Hadrian at Cyrene'
    ),
  ],
  'dedication_inscriptions': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/5/54/Hadrian_Inschrift_Kyrene.JPG/960px-Hadrian_Inschrift_Kyrene.JPG',
      'نقش إهداء للإمبراطور هادريان في قورينا',
      'A dedication to Emperor Hadrian at Cyrene'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3e/Leptis_Magna_bilingual_inscription%2C_Delaporte_1806.jpg/960px-Leptis_Magna_bilingual_inscription%2C_Delaporte_1806.jpg',
      'نقش لبدة الثنائي اللغة (رسم من عام 1806)',
      'The bilingual Leptis inscription (1806 drawing)'
    ),
  ],
  'garama_pottery': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/a/ac/Germa_-_Garamantengr%C3%A4ber.jpg/960px-Germa_-_Garamantengr%C3%A4ber.jpg',
      'مقابر الجرمنت في جرمة',
      'Garamantian tombs at Germa'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c4/Garma_%28Garama%29_-_Ruinen_der_antiken_Stadt_Garma_02.jpg/960px-Garma_%28Garama%29_-_Ruinen_der_antiken_Stadt_Garma_02.jpg',
      'أطلال مدينة جرمة القديمة',
      'Ruins of ancient Garama'
    ),
  ],
  'garamantes_jewelry': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/a/ac/Germa_-_Garamantengr%C3%A4ber.jpg/960px-Germa_-_Garamantengr%C3%A4ber.jpg',
      'مقابر الجرمنت حيث عُثر على الخرز والحلي',
      'Garamantian tombs, where beads and jewellery were found'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c4/Garma_%28Garama%29_-_Ruinen_der_antiken_Stadt_Garma_02.jpg/960px-Garma_%28Garama%29_-_Ruinen_der_antiken_Stadt_Garma_02.jpg',
      'أطلال جرمة عاصمة الجرمنت',
      'Ruins of Garama, the Garamantian capital'
    ),
  ],
  'amazigh_bronze': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4e/Bronze_head%2C_north_African%2C_300_BC%2C_Cyrene%2C_BM_Bronze_268%2C_143107.jpg/960px-Bronze_head%2C_north_African%2C_300_BC%2C_Cyrene%2C_BM_Bronze_268%2C_143107.jpg',
      'الرأس البرونزي لرجل ليبي من قورينا (نحو 300 ق.م)',
      'Bronze head of a Libyan man from Cyrene (c. 300 BC)'
    ),
  ],
  'ghadames_vessels': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/0/06/Libya_4432_Ghadames_Luca_Galuzzi_2007.jpg/960px-Libya_4432_Ghadames_Luca_Galuzzi_2007.jpg',
      'البلدة القديمة في غدامس',
      'The old town of Ghadames'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/a/af/Ghadames.jpg/960px-Ghadames.jpg',
      'غدامس',
      'Ghadames'
    ),
  ],
  'mathendous_herders': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/4/46/Wadi_Mathandous%2C_Felsgravur_Rind.jpg/960px-Wadi_Mathandous%2C_Felsgravur_Rind.jpg',
      'نقش بقرة في وادي متخندوش',
      'Engraving of a cow, Wadi Mathendous'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/3/32/Wadi_Mathandous%2C_Felsgravur_Antilope.jpg/960px-Wadi_Mathandous%2C_Felsgravur_Antilope.jpg',
      'نقش ظبي',
      'Engraving of an antelope'
    ),
  ],
  // ── Batch 5: verified Wikimedia Commons ──
  'acacus_giraffes': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e4/Libya_4870_Pictograms_Tadrart_Acacus_Luca_Galuzzi_2007.jpg/960px-Libya_4870_Pictograms_Tadrart_Acacus_Luca_Galuzzi_2007.jpg',
      'رسوم ملونة على جدار ملجأ صخري في أكاكوس',
      'Painted figures on a rock-shelter wall in the Acacus'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/c/cc/Libya_5041_Petroglyphs_Tadrart_Acacus_Luca_Galuzzi_2007.jpg/960px-Libya_5041_Petroglyphs_Tadrart_Acacus_Luca_Galuzzi_2007.jpg',
      'نقوش صخرية لحيوانات في أكاكوس',
      'Animal engravings in the Acacus'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/c/ce/Rock-Art_Sites_of_Tadrart_Acacus-109792.jpg/960px-Rock-Art_Sites_of_Tadrart_Acacus-109792.jpg',
      'موقع فن صخري في تادرارت أكاكوس',
      'A rock-art site in the Tadrart Acacus'
    ),
  ],
  'acacus_chariots': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/9/93/Libya_4924_Pictograms_Tadrart_Acacus_Luca_Galuzzi_2007.jpg/960px-Libya_4924_Pictograms_Tadrart_Acacus_Luca_Galuzzi_2007.jpg',
      'رسوم صخرية في أكاكوس',
      'Rock paintings in the Acacus'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/c/cc/Libya_5041_Petroglyphs_Tadrart_Acacus_Luca_Galuzzi_2007.jpg/960px-Libya_5041_Petroglyphs_Tadrart_Acacus_Luca_Galuzzi_2007.jpg',
      'نقوش صخرية في أكاكوس',
      'Rock engravings in the Acacus'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/c/ce/Rock-Art_Sites_of_Tadrart_Acacus-109792.jpg/960px-Rock-Art_Sites_of_Tadrart_Acacus-109792.jpg',
      'ملجأ صخري برسومه في تادرارت أكاكوس',
      'A painted rock shelter in the Tadrart Acacus'
    ),
  ],
  'teshuinat_art': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/9/93/Libya_4924_Pictograms_Tadrart_Acacus_Luca_Galuzzi_2007.jpg/960px-Libya_4924_Pictograms_Tadrart_Acacus_Luca_Galuzzi_2007.jpg',
      'رسوم بالمغرة في ملاجئ أكاكوس',
      'Ochre paintings in the Acacus shelters'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e4/Libya_4870_Pictograms_Tadrart_Acacus_Luca_Galuzzi_2007.jpg/960px-Libya_4870_Pictograms_Tadrart_Acacus_Luca_Galuzzi_2007.jpg',
      'مشهد مرسوم على جدار ملجأ صخري',
      'A painted scene on a shelter wall'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/c/ce/Rock-Art_Sites_of_Tadrart_Acacus-109792.jpg/960px-Rock-Art_Sites_of_Tadrart_Acacus-109792.jpg',
      'موقع فن صخري في تادرارت أكاكوس',
      'A rock-art site in the Tadrart Acacus'
    ),
  ],
  'cyrene_sarcophagi': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/4/41/CireneNecropoli01.jpg/960px-CireneNecropoli01.jpg',
      'مقابر منحوتة في سفوح قورينا',
      'Rock-cut tombs on the slopes of Cyrene'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/d/dc/CireneNecropoli03.jpg/960px-CireneNecropoli03.jpg',
      'واجهات مقابر في جبانة قورينا',
      'Tomb facades in the Cyrene necropolis'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5b/North_Necropolis%2C_Cyrene_%2850144946601%29.jpg/960px-North_Necropolis%2C_Cyrene_%2850144946601%29.jpg',
      'الجبانة الشمالية في قورينا',
      'The North Necropolis of Cyrene'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/9/98/Rock-tombs-in-the-Necropolis-of-Cyrene-Wanderings-in-North-Africa-1856.jpg',
      'مقابر قورينا الصخرية في رسم من عام 1856',
      'Cyrene’s rock tombs in an 1856 engraving'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e1/Peinture_murale_dans_une_grotte_de_la_n%C3%A9cropole_de_Cyr%C3%A8ne%2C_par_J.R_Pacho_%2819e_si%C3%A8cle%29.jpg/960px-Peinture_murale_dans_une_grotte_de_la_n%C3%A9cropole_de_Cyr%C3%A8ne%2C_par_J.R_Pacho_%2819e_si%C3%A8cle%29.jpg',
      'رسم جداري من مقبرة كهفية في قورينا، نقله باشو في القرن التاسع عشر',
      'Wall painting from a cave tomb at Cyrene, copied by Pacho in the 19th century'
    ),
  ],
  'ghirza_goods': [
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/b/bf/23_tomb_N_A.jpg/960px-23_tomb_N_A.jpg',
      'الضريح (أ) في المقبرة الشمالية بغيرزة',
      'Tomb A in the northern necropolis of Ghirza'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d9/29_tomb_N_C.jpg/960px-29_tomb_N_C.jpg',
      'الضريح (ج) في المقبرة الشمالية بغيرزة',
      'Tomb C in the northern necropolis of Ghirza'
    ),
    (
      'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4d/41_S_tombs_from_A.jpg/960px-41_S_tombs_from_A.jpg',
      'أضرحة المقبرة الجنوبية بغيرزة',
      'Tombs of the southern necropolis of Ghirza'
    ),
  ],
};
