part of 'main.dart';

// ─────────────────────── Grounded AI guide (no free-form history) ───────────
// The chat model may only use facts from the app's own catalog text. We find
// the entries a question is about, send their text as a REFERENCE block, and
// instruct the model to answer from it alone — or to say it doesn't know.

const int _kRefBudget = 4500; // chars; the chat function caps each message

String _norm(String s) {
  var t = s.toLowerCase();
  t = t.replaceAll(RegExp('[ً-ٰٟـ]'), ''); // tashkeel, tatweel
  t = t
      .replaceAll(RegExp('[أإآ]'), 'ا')
      .replaceAll('ة', 'ه')
      .replaceAll('ى', 'ي');
  return t.replaceAll(RegExp(r'[^\p{L}\p{N}\s]', unicode: true), ' ');
}

const _kStop = {
  'the', 'and', 'what', 'who', 'why', 'how', 'when', 'where', 'which', 'tell',
  'about', 'with', 'from', 'that', 'this', 'there', 'were', 'was', 'are', 'did',
  'does', 'libya', 'libyan', 'ancient', 'site', 'built', 'build',
  'ما', 'ماذا', 'من', 'متي', 'اين', 'كيف', 'لماذا', 'هل', 'عن', 'في', 'علي',
  'الي', 'التي', 'الذي', 'هذا', 'هذه', 'حدثني', 'ليبيا', 'الليبي', 'بني',
};

/// Tokens of length ≥ 3 with the Arabic article and common clitics removed.
Set<String> _tokens(String s) {
  final out = <String>{};
  for (var w in _norm(s).split(RegExp(r'\s+'))) {
    if (w.length > 4 && (w.startsWith('وال') || w.startsWith('بال') || w.startsWith('لل'))) {
      w = w.substring(w.startsWith('لل') ? 2 : 3);
    } else if (w.length > 3 && w.startsWith('ال')) {
      w = w.substring(2);
    }
    if (w.length >= 3 && !_kStop.contains(w)) out.add(w);
  }
  return out;
}

/// True when two words match exactly or differ by one edit (spelling variants
/// such as سيفيروس / سفيروس), for words long enough to be distinctive.
bool _close(String a, String b) {
  if (a == b) return true;
  if (a.length < 5 || b.length < 5 || (a.length - b.length).abs() > 1) return false;
  var i = 0, j = 0, edits = 0;
  while (i < a.length && j < b.length) {
    if (a[i] == b[j]) {
      i++;
      j++;
      continue;
    }
    if (++edits > 1) return false;
    if (a.length > b.length) {
      i++;
    } else if (b.length > a.length) {
      j++;
    } else {
      i++;
      j++;
    }
  }
  return edits + (a.length - i) + (b.length - j) <= 1;
}

int _hits(Set<String> q, Set<String> words) =>
    q.where((t) => words.any((w) => _close(t, w))).length;

/// Catalog entries the question is about, best first (at most [max]).
List<HeritageSite> guideSources(String question, List<HeritageSite> sites, {int max = 2}) {
  final q = _tokens(question);
  if (q.isEmpty) return const [];
  final scored = <(HeritageSite, int)>[];
  for (final x in sites) {
    final name = _tokens('${x.nameAr} ${x.nameEn}');
    final nameHits = _hits(q, name);
    if (nameHits == 0) continue; // only entries named in the question
    // Prefer entries whose name is covered more completely by the question.
    final score = nameHits * 10 - (name.length - nameHits);
    scored.add((x, score));
  }
  scored.sort((a, b) => b.$2.compareTo(a.$2));
  return [for (final e in scored.take(max)) e.$1];
}

/// The app's own text about [x] in one language.
String siteReference(HeritageSite x, bool ar) {
  String p((String, String) v) => ar ? v.$1 : v.$2;
  final b = StringBuffer()
    ..writeln('## ${x.name(ar)} — ${x.region(ar)} (${x.era(ar)})')
    ..writeln(x.story(ar));
  final n = kNarratives[x.id];
  if (n != null) {
    for (final v in [n.story, n.see, n.fact, n.tips]) {
      b.writeln(p(v));
    }
  }
  for (final sec in kRichStory[x.id] ?? const <(String, String)>[]) {
    b.writeln(p(sec));
  }
  for (final h in x.history) {
    b.writeln('- ${h.$1}: ${ar ? h.$2 : h.$3}');
  }
  return b.toString();
}

String guideReference(List<HeritageSite> hits, bool ar, {String extra = ''}) {
  final b = StringBuffer();
  for (final x in hits) {
    b.writeln(siteReference(x, ar));
  }
  if (extra.isNotEmpty) b.writeln(extra);
  final s = b.toString().trim();
  return s.length > _kRefBudget ? s.substring(0, _kRefBudget) : s;
}

/// System prompt: persona voice, but facts only from [reference].
String groundedSystemPrompt({
  required String guideName,
  required String reference,
  required bool ar,
  required String langName,
}) {
  final unknownAr = 'لا تتوفر لديّ معلومات موثّقة عن ذلك في محتوى التطبيق.';
  const unknownEn = "I don't have verified information about that in the app's content.";
  if (ar) {
    return 'أنت $guideName، مرشد في تطبيق «ERT» للتراث الليبي.\n'
        'القواعد الصارمة:\n'
        '1) أجب فقط بالمعلومات الواردة نصًّا في «المرجع» أدناه. لا تُضِف أي اسم أو تاريخ أو مكان أو حدث غير مذكور فيه، ولا تستنتج ما ليس فيه.\n'
        '2) إذا غطّى المرجع جزءًا من السؤال فأجب عن هذا الجزء منه، وقل إن الباقي غير متوفر في محتوى التطبيق. وإذا لم يكن في المرجع شيء ذو صلة، أو كان فارغًا، فأجب بهذه الجملة فقط: «$unknownAr» ثم اقترح سؤالًا عن أحد مواقع التطبيق.\n'
        '3) اكتب بعربية فصحى سليمة وبسيطة، بإيجاز (أقل من 120 كلمة)، نصًّا عاديًا بلا تنسيق Markdown، وراجع الإملاء.\n'
        '4) يمكنك التحدث بصيغة المتكلم بأسلوب الشخصية، لكن الحقائق كلها من المرجع.\n\n'
        'المرجع:\n${reference.isEmpty ? '(فارغ)' : reference}';
  }
  return 'You are $guideName, a guide in the ERT Libyan heritage app.\n'
      'Strict rules:\n'
      '1) Answer ONLY with facts stated in the REFERENCE below. Do not add any name, date, place or event that is not in it, and do not infer beyond it.\n'
      '2) If the REFERENCE covers part of the question, answer that part from it and say the rest is not in the app\'s content. If nothing in the REFERENCE is relevant, or it is empty, reply only: "$unknownEn" (translated into $langName), then suggest asking about one of the app\'s sites.\n'
      '3) Write correct, simple $langName, concisely (under 120 words), as plain text without Markdown, and check your spelling.\n'
      '4) You may speak in the first person in character, but every fact must come from the REFERENCE.\n\n'
      'REFERENCE:\n${reference.isEmpty ? '(empty)' : reference}';
}
