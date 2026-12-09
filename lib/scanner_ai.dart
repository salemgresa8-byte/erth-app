part of 'main.dart';

// ───────────────────── Artifact condition diagnosis (AI) ────────────────────
// The app sends the photo to the `diagnose` Supabase Edge Function, which
// holds the vision-model key server-side (see supabase/functions/diagnose).

enum DiagSeverity { low, medium, critical }

DiagSeverity _sev(Object? v) => switch (v) {
      'low' => DiagSeverity.low,
      'critical' => DiagSeverity.critical,
      _ => DiagSeverity.medium,
    };

double _conf(Object? v) => v is num ? v.toDouble().clamp(0.0, 1.0) : 0.0;

List<String> _strs(Object? v) =>
    v is List ? v.whereType<String>().where((x) => x.trim().isNotEmpty).toList() : const [];

class DiagDamage {
  final String type, label, location;
  final DiagSeverity severity;
  final double confidence;
  const DiagDamage(this.type, this.label, this.location, this.severity, this.confidence);
}

class DiagnosisReport {
  /// "ok", "unclear" or "not_artifact".
  final String status;
  final String unclearReason;
  final String material;
  final double materialConfidence;
  final List<DiagDamage> damages;
  final DiagSeverity severity;
  final double confidence;
  final String summary;
  final List<String> firstAid, avoid;

  const DiagnosisReport({
    required this.status,
    required this.unclearReason,
    required this.material,
    required this.materialConfidence,
    required this.damages,
    required this.severity,
    required this.confidence,
    required this.summary,
    required this.firstAid,
    required this.avoid,
  });

  bool get usable => status == 'ok';

  factory DiagnosisReport.fromJson(Map<String, dynamic> j) {
    final m = j['material'] is Map ? j['material'] as Map : const {};
    return DiagnosisReport(
      status: '${j['status'] ?? 'unclear'}',
      unclearReason: '${j['unclear_reason'] ?? ''}',
      material: '${m['name'] ?? ''}',
      materialConfidence: _conf(m['confidence']),
      damages: [
        for (final d in (j['damages'] is List ? j['damages'] as List : const []))
          if (d is Map)
            DiagDamage('${d['type'] ?? 'other'}', '${d['label'] ?? ''}',
                '${d['location'] ?? ''}', _sev(d['severity']), _conf(d['confidence'])),
      ],
      severity: _sev(j['overall_severity']),
      confidence: _conf(j['overall_confidence']),
      summary: '${j['summary'] ?? ''}',
      firstAid: _strs(j['first_aid']),
      avoid: _strs(j['avoid']),
    );
  }
}

/// Failure kinds the scanner shows distinct messages for.
enum DiagError { network, timeout, notConfigured, tooLarge, service }

class DiagnosisException implements Exception {
  final DiagError kind;
  const DiagnosisException(this.kind);
}

Future<DiagnosisReport> diagnoseArtifact(Uint8List bytes,
    {required String mime, required String lang}) async {
  if (!kBackendConfigured) throw const DiagnosisException(DiagError.notConfigured);
  final http.Response r;
  try {
    r = await http
        .post(
          Uri.parse(_fnUrl('diagnose')),
          headers: _fnHeaders,
          body: jsonEncode({
            'image': base64Encode(bytes),
            'mime': mime,
            'lang': lang == 'ar' ? 'ar' : 'en',
          }),
        )
        .timeout(const Duration(seconds: 60));
  } on TimeoutException {
    throw const DiagnosisException(DiagError.timeout);
  } catch (e) {
    debugPrint('[ERTH] diagnose request failed: $e');
    // Online but the function is unreachable (not deployed / no CORS on the
    // gateway's 404): report it as a disabled service, not a raw error.
    throw DiagnosisException(
        deviceOnline() ? DiagError.notConfigured : DiagError.network);
  }
  if (r.statusCode == 503 || r.statusCode == 404) {
    throw const DiagnosisException(DiagError.notConfigured);
  }
  if (r.statusCode == 413) throw const DiagnosisException(DiagError.tooLarge);
  if (r.statusCode != 200) {
    debugPrint('[ERTH] diagnose HTTP ${r.statusCode}: ${r.body}');
    throw const DiagnosisException(DiagError.service);
  }
  try {
    return DiagnosisReport.fromJson(
        jsonDecode(utf8.decode(r.bodyBytes)) as Map<String, dynamic>);
  } catch (e) {
    debugPrint('[ERTH] diagnose bad JSON: $e');
    throw const DiagnosisException(DiagError.service);
  }
}
