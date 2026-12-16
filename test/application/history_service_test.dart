import 'package:flutter_test/flutter_test.dart';
import 'package:yamamoto_nfc_play/application/history_service.dart';
import 'package:yamamoto_nfc_play/data/store/history_store.dart';

void main() {
  test('新しい順に追加され、保存済みを読み込める', () async {
    final store = InMemoryHistoryStore();
    final service = HistoryService(store);
    await service.add(DateTime(2026, 12, 10));
    await service.add(DateTime(2026, 12, 11));
    expect(service.entries.value, [
      DateTime(2026, 12, 11),
      DateTime(2026, 12, 10),
    ]);

    final reloaded = HistoryService(store);
    await reloaded.load();
    expect(reloaded.entries.value, service.entries.value);
  });

  test('最大件数を超えると古いものから捨てる', () async {
    final service = HistoryService(InMemoryHistoryStore());
    for (var i = 0; i < HistoryService.maxEntries + 5; i++) {
      await service.add(DateTime(2026, 1, 1).add(Duration(days: i)));
    }
    expect(service.entries.value.length, HistoryService.maxEntries);
    expect(
      service.entries.value.first,
      DateTime(
        2026,
        1,
        1,
      ).add(const Duration(days: HistoryService.maxEntries + 4)),
    );
  });
}
