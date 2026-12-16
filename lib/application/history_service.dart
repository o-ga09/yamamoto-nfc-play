import 'package:flutter/foundation.dart';

import '../data/store/history_store.dart';

/// 読み取り履歴(日時のみ、新しい順、最大 [maxEntries] 件)。
class HistoryService {
  HistoryService(this._store);

  static const maxEntries = 50;

  final HistoryStore _store;
  final ValueNotifier<List<DateTime>> entries = ValueNotifier(const []);

  Future<void> load() async {
    entries.value = await _store.load();
  }

  Future<void> add(DateTime readAt) async {
    final next = [readAt, ...entries.value].take(maxEntries).toList();
    await _store.save(next);
    entries.value = next;
  }
}
