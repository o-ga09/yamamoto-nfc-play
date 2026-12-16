import '../../domain/card_read_result.dart';
import 'card_reader.dart';

/// テスト・画面確認用。ダミー値だけを返す(実カードには依存しない)。
class FakeCardReader implements CardReader {
  FakeCardReader({this.failure, DateTime Function()? now})
    : _now = now ?? DateTime.now;

  /// 非nullなら、読み取りがこの理由で失敗する。
  CardReadFailure? failure;
  final DateTime Function() _now;
  int readCount = 0;

  @override
  Future<CardReadResult> read() async {
    readCount++;
    final f = failure;
    if (f != null) throw CardReadException(f);
    return CardReadResult(
      cardType: 'FeliCa',
      memberNumber: 'FC-0000-0000',
      cardId: '012E4A0000000000',
      readAt: _now(),
    );
  }
}
