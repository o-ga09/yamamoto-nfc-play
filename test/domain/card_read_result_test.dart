import 'package:flutter_test/flutter_test.dart';
import 'package:yamamoto_nfc_play/domain/card_read_result.dart';

void main() {
  test('maskedCardId は先頭3バイト以外を伏せる', () {
    final r = CardReadResult(
      cardType: 'FeliCa',
      memberNumber: 'FC-0000-0000',
      cardId: '012e4a0000000000',
      readAt: DateTime(2026, 12, 10, 9, 41),
    );
    expect(r.maskedCardId, '01 2E 4A •• •• •• •• ••');
    expect(r.maskedCardId, isNot(contains('00')));
  });
}
