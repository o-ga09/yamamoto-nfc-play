import 'package:flutter_test/flutter_test.dart';
import 'package:yamamoto_nfc_play/data/card_reader/card_reader.dart';
import 'package:yamamoto_nfc_play/data/card_reader/fake_card_reader.dart';
import 'package:yamamoto_nfc_play/main.dart';

void main() {
  final fixed = DateTime(2026, 12, 10, 9, 41);

  testWidgets('ホームに読み取り開始ボタンとタブが出る', (tester) async {
    await tester.pumpWidget(App(reader: FakeCardReader(now: () => fixed)));

    expect(find.text('カードをかざす'), findsOneWidget);
    expect(find.text('読み取りを始める'), findsOneWidget);
    expect(find.text('履歴'), findsOneWidget);
    expect(find.text('特典'), findsOneWidget);
  });

  testWidgets('成功: 結果画面に伏せ字のカードIDが出て、特典画面へ進める', (tester) async {
    final reader = FakeCardReader(now: () => fixed);
    await tester.pumpWidget(App(reader: reader));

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
    await tester.pumpWidget(App(reader: reader));

    await tester.tap(find.text('読み取りを始める'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('もう一度読み取る'));
    await tester.pumpAndSettle();

    expect(reader.readCount, 2);
  });

  testWidgets('失敗: エラー表示と再試行ができる', (tester) async {
    final reader = FakeCardReader(failure: CardReadFailure.lost);
    await tester.pumpWidget(App(reader: reader));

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
    await tester.pumpWidget(App(reader: reader));

    await tester.tap(find.text('読み取りを始める'));
    await tester.pumpAndSettle();

    expect(find.textContaining('読み取れませんでした'), findsNothing);
    expect(find.text('読み取りを始める'), findsOneWidget);
  });

  testWidgets('NFC利用不可は専用の文言を出す', (tester) async {
    final reader = FakeCardReader(failure: CardReadFailure.unavailable);
    await tester.pumpWidget(App(reader: reader));

    await tester.tap(find.text('読み取りを始める'));
    await tester.pumpAndSettle();

    expect(find.textContaining('NFCを使えない'), findsOneWidget);
  });
}
