import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:yamamoto_nfc_play/data/card_reader/felica_card_reader.dart';

void main() {
  test('bytesToHex は1バイトを2桁の16進にする', () {
    expect(
      bytesToHex(Uint8List.fromList([0x01, 0x2e, 0x4a, 0x00])),
      '012e4a00',
    );
    expect(bytesToHex(Uint8List(0)), '');
  });
}
