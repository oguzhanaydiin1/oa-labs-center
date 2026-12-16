import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'catalog.dart';
import 'version.dart';

/// GitHub'daki bir sürüm.
class Release {
  const Release({
    required this.version,
    required this.date,
    required this.notes,
    required this.prerelease,
    required this.assets,
    required this.url,
  });
  final String version;
  final DateTime? date;

  /// Sürüm notu (GitHub'daki metin).
  final String notes;
  final bool prerelease;

  /// Dosya adı → (indirme adresi, boyut).
  final Map<String, ({String url, int size})> assets;

  /// Sürümün GitHub sayfası.
  final String url;
}

/// Bir uygulamanın bu cihaza uygun en yeni sürüm dosyası.
class ReleaseInfo {
  const ReleaseInfo({required this.version, required this.url, required this.fileName, required this.size, this.prerelease = false});
  final String version;
  final String url;
  final String fileName;
  final int size;
  final bool prerelease;
}

class _Hit {
  _Hit(this.at, this.list);
  final DateTime at;
  final List<Release> list;
}

/// Sürüm listeleri. Önce OA sunucusundan (api.oalabs.dev, önbellekli) alınır; GitHub'ın girişsiz
/// isteklere koyduğu saatte 60 istek sınırına takılmamak için. Sunucuya ulaşılamazsa doğrudan
/// GitHub denenir; o da olmazsa son okunan liste (cihazda saklı) kullanılır.
/// Sonuç 10 dakika bellekte tutulur.
class Releases {
  Releases._();
  static final _cache = <String, _Hit>{};
  static final _inFlight = <String, Future<List<Release>>>{};

  /// Son denemede hiçbir kaynaktan taze liste alınamayan uygulamalar.
  static final failed = <String>{};

  /// Uygulamanın son sürümleri (en yeni önce). Ağ yoksa son okunan, o da yoksa boş.
  /// Aynı anda gelen istekler tek istekte birleşir.
  static Future<List<Release>> list(OAApp app, {bool force = false}) {
    final repo = app.repo;
    if (repo == null) return Future.value(const []);
    final hit = _cache[app.id];
    if (!force && hit != null && DateTime.now().difference(hit.at) < const Duration(minutes: 10)) return Future.value(hit.list);
    return _inFlight[app.id] ??= _fetch(app, repo, hit, force).whenComplete(() => _inFlight.remove(app.id));
  }

  /// Son hatanın kısa açıklaması (boş ekranda gösterilir).
  static String lastError = '';

  static Future<String?> _get(Uri uri) async {
    try {
      final r = await http.get(uri, headers: {
        'Accept': 'application/vnd.github+json',
        'User-Agent': 'OALabsCenter/$appVersion',
      }).timeout(const Duration(seconds: 12));
      if (r.statusCode != 200) {
        lastError = '${uri.host} → ${r.statusCode}';
        return null;
      }
      return utf8.decode(r.bodyBytes);
    } catch (e) {
      lastError = '${uri.host}: ${e.toString().split('\n').first}';
      return null;
    }
  }

  static Future<List<Release>> _fetch(OAApp app, String repo, _Hit? hit, bool force) async {
    final server = Uri.parse('https://api.oalabs.dev/v1/releases?repo=${Uri.encodeQueryComponent(repo)}');
    final github = Uri.parse('https://api.github.com/repos/$repo/releases?per_page=12');
    // Elle yenilemede önce GitHub'a bakılır: sunucunun önbelleği eski kalabiliyor.
    // Normal denetimde sunucu önce gelir (GitHub'ın saatlik istek sınırına takılmamak için).
    // Biri açılmazsa ya da okunamazsa öbürü denenir.
    final order = force ? [github, server] : [server, github];
    String? body;
    List<Release>? parsed;
    for (final u in order) {
      final b = await _get(u);
      final p = b == null ? null : _parse(b);
      if (p != null) {
        body = b;
        parsed = p;
        break;
      }
      if (b != null) lastError = '${u.host}: liste okunamadı';
    }
    if (parsed != null) {
      failed.remove(app.id);
      _cache[app.id] = _Hit(DateTime.now(), parsed);
      _save(app.id, body!);
      return parsed;
    }
    failed.add(app.id);
    if (hit != null) return hit.list;
    final saved = await _load(app.id);
    if (saved != null) _cache[app.id] = _Hit(DateTime.now().subtract(const Duration(minutes: 9)), saved);
    return saved ?? const [];
  }

  static List<Release>? _parse(String body) {
    try {
      final data = jsonDecode(body);
      if (data is! List) return null;
      final out = <Release>[];
      for (final rel in data.whereType<Map>()) {
        if (rel['draft'] == true) continue;
        final assets = <String, ({String url, int size})>{};
        for (final a in (rel['assets'] as List? ?? const []).whereType<Map>()) {
          assets[(a['name'] ?? '').toString()] =
              (url: (a['browser_download_url'] ?? '').toString(), size: a['size'] is int ? a['size'] as int : 0);
        }
        out.add(Release(
          version: (rel['tag_name'] ?? '').toString().replaceFirst(RegExp(r'^v'), ''),
          date: DateTime.tryParse((rel['published_at'] ?? rel['created_at'] ?? '').toString()),
          notes: (rel['body'] ?? '').toString(),
          prerelease: rel['prerelease'] == true,
          assets: assets,
          url: (rel['html_url'] ?? '').toString(),
        ));
      }
      return out;
    } catch (_) {
      return null;
    }
  }

  static Future<void> _save(String id, String body) async {
    try {
      final p = await SharedPreferences.getInstance();
      await p.setString('releases_$id', body);
    } catch (_) {}
  }

  static Future<List<Release>?> _load(String id) async {
    try {
      final p = await SharedPreferences.getInstance();
      final s = p.getString('releases_$id');
      return s == null ? null : _parse(s);
    } catch (_) {
      return null;
    }
  }

  /// [app] için bu platformdaki en yeni dosya. [beta]: deneme sürümleri de sayılır.
  static Future<ReleaseInfo?> latest(OAApp app, {bool force = false, bool beta = false}) async {
    final pattern = app.asset;
    if (pattern == null) return null;
    final re = RegExp(pattern);
    for (final rel in await list(app, force: force)) {
      if (rel.prerelease && !beta) continue;
      for (final e in rel.assets.entries) {
        if (re.hasMatch(e.key)) {
          return ReleaseInfo(version: rel.version, url: e.value.url, fileName: e.key, size: e.value.size, prerelease: rel.prerelease);
        }
      }
    }
    return null;
  }
}
