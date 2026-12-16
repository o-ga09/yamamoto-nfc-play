import 'package:shared_preferences/shared_preferences.dart';

/// 読み取り日時だけを保存する履歴。カードを識別する値は保存しない。
abstract class HistoryStore {
  /// 新しい順。
  Future<List<DateTime>> load();
  Future<void> save(List<DateTime> entries);
}

class InMemoryHistoryStore implements HistoryStore {
  List<DateTime> _entries = [];

  @override
  Future<List<DateTime>> load() async => List.of(_entries);

  @override
  Future<void> save(List<DateTime> entries) async =>
      _entries = List.of(entries);
}

class SharedPreferencesHistoryStore implements HistoryStore {
  const SharedPreferencesHistoryStore(this._prefs);

  static const _key = 'readHistory';
  final SharedPreferencesAsync _prefs;

  @override
  Future<List<DateTime>> load() async {
    final raw = await _prefs.getStringList(_key) ?? const [];
    return [for (final s in raw) ?DateTime.tryParse(s)];
  }

  @override
  Future<void> save(List<DateTime> entries) => _prefs.setStringList(_key, [
    for (final d in entries) d.toIso8601String(),
  ]);
}
