import 'package:flutter_test/flutter_test.dart';
import 'package:yamamoto_nfc_play/application/daily_reward_service.dart';
import 'package:yamamoto_nfc_play/data/store/receipt_store.dart';

import '../fake_clock.dart';

void main() {
  late FakeClock clock;
  late InMemoryReceiptStore store;
  late DailyRewardService service;

  setUp(() {
    clock = FakeClock(DateTime(2026, 12, 10, 9, 41));
    store = InMemoryReceiptStore();
    service = DailyRewardService(clock: clock, store: store);
  });

  test('初回は未受け取りで、日付が保存される', () async {
    final claim = await service.claim();
    expect(claim.alreadyReceived, isFalse);
    expect(claim.date, DateTime(2026, 12, 10));
    expect(await store.lastReceivedDate(), '2026-12-10');
  });

  test('同じ日の2回目は受け取り済み', () async {
    await service.claim();
    clock.current = DateTime(2026, 12, 10, 23, 59);
    expect((await service.claim()).alreadyReceived, isTrue);
  });

  test('日付をまたぐと再び受け取れる', () async {
    await service.claim();
    clock.current = DateTime(2026, 12, 11, 0, 0);
    final claim = await service.claim();
    expect(claim.alreadyReceived, isFalse);
    expect(await store.lastReceivedDate(), '2026-12-11');
  });

  test('月・日はゼロ埋めのyyyy-MM-ddになる', () {
    expect(DailyRewardService.dateKey(DateTime(2027, 1, 5)), '2027-01-05');
  });
}
