import 'package:flutter_test/flutter_test.dart';
import 'package:yamamoto_nfc_play/application/daily_reward_service.dart';
import 'package:yamamoto_nfc_play/application/history_service.dart';
import 'package:yamamoto_nfc_play/data/card_reader/card_reader.dart';
import 'package:yamamoto_nfc_play/data/card_reader/fake_card_reader.dart';
import 'package:yamamoto_nfc_play/data/store/history_store.dart';
import 'package:yamamoto_nfc_play/data/store/receipt_store.dart';
import 'package:yamamoto_nfc_play/main.dart';

import '../fake_clock.dart';

void main() {
  final fixed = DateTime(2026, 12, 10, 9, 41);

  App app(CardReader reader, {ReceiptStore? store, HistoryService? history}) =>
      App(
        history: history ?? HistoryService(InMemoryHistoryStore()),
        reader: reader,
        rewards: DailyRewardService(
          clock: FakeClock(fixed),
          store: store ?? InMemoryReceiptStore(),
        ),
      );

  testWidgets('同じ日の2回目は「受け取り済み」と表示する', (tester) async {
    final store = InMemoryReceiptStore('2026-12-10');
    await tester.pumpWidget(
      app(FakeCardReader(now: () => fixed), store: store),
    );

    await tester.tap(find.text('読み取りを始める'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('今日の特典を見る'));
    await tester.pumpAndSettle();

    expect(find.textContaining('受け取り済み'), findsOneWidget);
  });

  testWidgets('ホームに読み取り開始ボタンとタブが出る', (tester) async {
    await tester.pumpWidget(app(FakeCardReader(now: () => fixed)));

    expect(find.text('カードをかざす'), findsOneWidget);
    expect(find.text('読み取りを始める'), findsOneWidget);
    expect(find.text('履歴'), findsOneWidget);
    expect(find.text('特典'), findsOneWidget);
  });

  testWidgets('成功: 結果画面に伏せ字のカードIDが出て、特典画面へ進める', (tester) async {
    final reader = FakeCardReader(now: () => fixed);
    await tester.pumpWidget(app(reader));

    await tester.tap(find.text('読み取りを始める'));
    await tester.pumpAndSettle();

    expect(reader.readCount, 1);
    expect(find.text('読み取り結果'), findsOneWidget);
    expect(find.text('01 2E 4A •• •• •• •• ••'), findsOneWidget);
    expect(find.text('2026年12月10日 9:41'), findsOneWidget);

    await tester.tap(find.text('今日の特典を見る'));
    await tester.pumpAndSettle();
    expect(find.textContaining('12月10日の特典'), findsOneWidget);
  });

  testWidgets('結果画面の「もう一度読み取る」で再読み取りする', (tester) async {
    final reader = FakeCardReader(now: () => fixed);
    await tester.pumpWidget(app(reader));

    await tester.tap(find.text('読み取りを始める'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('もう一度読み取る'));
    await tester.pumpAndSettle();

    expect(reader.readCount, 2);
  });

  testWidgets('失敗: エラー表示と再試行ができる', (tester) async {
    final reader = FakeCardReader(failure: CardReadFailure.lost);
    await tester.pumpWidget(app(reader));

    await tester.tap(find.text('読み取りを始める'));
    await tester.pumpAndSettle();
    expect(find.textContaining('読み取れませんでした'), findsOneWidget);

    reader.failure = null;
    await tester.tap(find.text('もう一度読み取る'));
    await tester.pumpAndSettle();
    expect(find.text('読み取り結果'), findsOneWidget);
  });

  testWidgets('キャンセルはエラー表示にしない', (tester) async {
    final reader = FakeCardReader(failure: CardReadFailure.cancelled);
    await tester.pumpWidget(app(reader));

    await tester.tap(find.text('読み取りを始める'));
    await tester.pumpAndSettle();

    expect(find.textContaining('読み取れませんでした'), findsNothing);
    expect(find.text('読み取りを始める'), findsOneWidget);
  });

  testWidgets('NFC利用不可は専用の文言を出す', (tester) async {
    final reader = FakeCardReader(failure: CardReadFailure.unavailable);
    await tester.pumpWidget(app(reader));

    await tester.tap(find.text('読み取りを始める'));
    await tester.pumpAndSettle();

    expect(find.textContaining('NFCを使えない'), findsOneWidget);
  });

  testWidgets('非対応カードは専用の文言を出す', (tester) async {
    final reader = FakeCardReader(failure: CardReadFailure.unsupported);
    await tester.pumpWidget(app(reader));

    await tester.tap(find.text('読み取りを始める'));
    await tester.pumpAndSettle();

    expect(find.textContaining('対応していません'), findsOneWidget);
  });

  testWidgets('会員番号が読めないときは行を出さない', (tester) async {
    final reader = FakeCardReader(memberNumber: null, now: () => fixed);
    await tester.pumpWidget(app(reader));

    await tester.tap(find.text('読み取りを始める'));
    await tester.pumpAndSettle();

    expect(find.text('カードID'), findsOneWidget);
    expect(find.text('会員番号'), findsNothing);
  });

  testWidgets('読み取りに成功すると履歴タブに日時が並ぶ', (tester) async {
    await tester.pumpWidget(app(FakeCardReader(now: () => fixed)));
    await tester.tap(find.text('履歴'));
    await tester.pumpAndSettle();
    expect(find.text('まだ読み取りの記録がありません'), findsOneWidget);

    await tester.tap(find.text('ホーム'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('読み取りを始める'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('閉じる'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('履歴'));
    await tester.pumpAndSettle();

    expect(find.text('2026年12月10日 9:41'), findsOneWidget);
  });
}
