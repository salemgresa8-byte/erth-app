import 'dart:convert';
import 'dart:io';

import 'package:erth_project/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('DiagnosisReport.fromJson', () {
    test('parses a full report', () {
      final r = DiagnosisReport.fromJson({
        'status': 'ok',
        'material': {'name': 'Limestone', 'confidence': 0.8},
        'damages': [
          {'type': 'salt', 'label': 'Efflorescence', 'location': 'base',
            'severity': 'critical', 'confidence': 0.7},
        ],
        'overall_severity': 'critical',
        'overall_confidence': 0.75,
        'summary': 'Salt damage at the base.',
        'first_aid': ['Document it'],
        'avoid': ['Do not wet it'],
      });
      expect(r.usable, isTrue);
      expect(r.material, 'Limestone');
      expect(r.damages.single.severity, DiagSeverity.critical);
      expect(r.severity, DiagSeverity.critical);
      expect(r.firstAid, ['Document it']);
    });

    test('tolerates junk and clamps confidence', () {
      final r = DiagnosisReport.fromJson({
        'status': 'unclear',
        'overall_confidence': 7,
        'damages': 'nope',
        'first_aid': [1, '', 'ok'],
      });
      expect(r.usable, isFalse);
      expect(r.confidence, 1.0);
      expect(r.damages, isEmpty);
      expect(r.firstAid, ['ok']);
      expect(r.severity, DiagSeverity.medium);
    });
  });

  group('Wisdom of the day', () {
    test('has 60+ short quotes', () {
      expect(kWisdom.length, greaterThanOrEqualTo(60));
      for (final w in kWisdom) {
        expect(w.ar.split(RegExp(r'\s+')).length, lessThanOrEqualTo(25), reason: w.ar);
        expect(w.en.split(RegExp(r'\s+')).length, lessThanOrEqualTo(25), reason: w.en);
      }
    });

    test('index is cached for the day', () async {
      final now = DateTime.now();
      SharedPreferences.setMockInitialValues({
        'wisdomDate': '${now.year}-${now.month}-${now.day}',
        'wisdomIdx': 3,
      });
      expect(await todayWisdomIndex(), 3);
    });

    test('new day recomputes and stores the index', () async {
      SharedPreferences.setMockInitialValues({'wisdomDate': '1999-1-1', 'wisdomIdx': 3});
      final i = await todayWisdomIndex();
      expect(i, inInclusiveRange(0, kWisdom.length - 1));
      final p = await SharedPreferences.getInstance();
      expect(p.getInt('wisdomIdx'), i);
    });
  });

  test('discovery flows have 10+ questions with valid answers', () {
    for (final f in kDiscoveryFlows) {
      expect(f.questions.length, greaterThanOrEqualTo(10), reason: f.id);
      for (final q in f.questions) {
        if (q.answer != null) {
          expect(q.answer, inInclusiveRange(0, q.options.length - 1));
        } else {
          expect(q.options.length, ExplorerTrait.values.length);
        }
      }
    }
  });

  test('guide opens via the nav tab with a pending question', () async {
    SharedPreferences.setMockInitialValues({});
    final s = AppState();
    await s.loadPrefs();
    s.openGuide('hello');
    expect(s.tab, s.guideTab);
    expect(s.takeGuideQuestion(), 'hello');
    expect(s.takeGuideQuestion(), isNull);
  });

  test('every narrative belongs to a catalog entry and has all five beats', () {
    final ids = {for (final x in [...kSites, ...kSitesExtra]) x.id};
    for (final e in kNarratives.entries) {
      expect(ids, contains(e.key));
      final n = e.value;
      for (final b in [n.hook, n.story, n.see, n.fact, n.tips]) {
        expect(b.$1.trim(), isNotEmpty, reason: e.key);
        expect(b.$2.trim(), isNotEmpty, reason: e.key);
      }
    }
  });

  group('grounded guide', () {
    final all = [...kSites, ...kSitesExtra];
    List<String> ids(String q) => [for (final x in guideSources(q, all)) x.id];

    test('retrieves the entries a question names', () {
      expect(ids('من بنى قوس سبتيموس سيفيروس في لبدة ولماذا؟'), contains('severus_arch'));
      expect(ids('Who built the Arch of Septimius Severus and why?'), contains('severus_arch'));
      expect(ids('ما هي غدامس؟'), contains('ghadames'));
      expect(ids('Tell me about the Temple of Zeus in Cyrene'), contains('zeus_temple'));
    });

    test('unrelated questions get no reference', () {
      expect(ids('Who built the pyramids of Giza?'), isEmpty);
    });

    test('questions to the guide about itself find its own entries', () {
      List<String> forGuide(GuideId g, String q) =>
          [for (final x in guideSourcesFor(g, q, all)) x.id];
      // "your arch": the possessive ending must not hide the arch entry.
      expect(forGuide(GuideId.severus, 'حدثني عن قوسك في لبدة الكبرى'),
          containsAll(['severus_arch', 'severus']));
      expect(forGuide(GuideId.severus, 'Tell me about your arch in Leptis Magna'),
          containsAll(['severus_arch', 'severus']));
      expect(forGuide(GuideId.severus, 'من أنت؟'), contains('severus'));
      expect(forGuide(GuideId.medusa, 'من أنتِ؟'), contains('medusa'));
    });

    test('writes the exact request bodies (for live checks)', () {
      final cases = {
        'arch_ar': ('من بنى قوس سبتيموس سيفيروس في لبدة ولماذا؟', true),
        'zeus_en': ('Tell me about the Temple of Zeus in Cyrene', false),
        'ghadames_ar': ('لماذا تمشي النساء فوق الأسطح في غدامس؟', true),
        'unknown_en': ('Who built the pyramids of Giza?', false),
      };
      final out = <String, Object>{};
      cases.forEach((k, v) {
        final (q, ar) = v;
        final hits = guideSources(q, all);
        out[k] = {
          'messages': [
            {
              'role': 'system',
              'content': groundedSystemPrompt(
                  guideName: ar ? 'سيبتيموس سيفيروس' : 'Septimius Severus',
                  reference: guideReference(hits, ar),
                  ar: ar,
                  langName: ar ? 'العربية' : 'English'),
            },
            {'role': 'user', 'content': q},
          ],
        };
      });
      Directory('build').createSync(recursive: true);
      File('build/grounding_requests.json').writeAsStringSync(jsonEncode(out));
    });
  });

  test('every catalog entry has a story and 2+ photos (Orpheus excepted)', () {
    for (final x in [...kSites, ...kSitesExtra]) {
      expect(kNarratives, contains(x.id), reason: 'story missing: ${x.id}');
      if (x.id != 'orpheus_mosaic') {
        expect(x.photos.length, greaterThanOrEqualTo(2), reason: 'photos: ${x.id}');
      }
    }
  });
}
