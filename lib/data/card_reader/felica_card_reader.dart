import 'dart:async';
import 'dart:typed_data';

import 'package:nfc_manager/nfc_manager.dart';
import 'package:nfc_manager/nfc_manager_ios.dart';
import 'package:nfc_manager_felica/nfc_manager_felica.dart';

import '../../domain/card_read_result.dart';
import 'card_reader.dart';

/// IDm(バイト列)を区切りなしの16進文字列にする。
String bytesToHex(Uint8List bytes) =>
    bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();

/// 実機のFeliCa読み取り(iOS Core NFC)。シミュレータでは動かない。
///
/// 読み取るのはIDmのみ。会員番号の格納場所は未確認(要件U1)のため `null`。
/// 読み取った値はログに出さず、保存もしない。
class FeliCaCardReader implements CardReader {
  FeliCaCardReader({DateTime Function()? now}) : _now = now ?? DateTime.now;

  final DateTime Function() _now;

  @override
  Future<CardReadResult> read() async {
    final availability = await NfcManager.instance.checkAvailability();
    if (availability != NfcAvailability.enabled) {
      throw const CardReadException(CardReadFailure.unavailable);
    }

    final completer = Completer<CardReadResult>();
    void fail(CardReadFailure f) {
      if (!completer.isCompleted) completer.completeError(CardReadException(f));
    }

    await NfcManager.instance.startSession(
      pollingOptions: {NfcPollingOption.iso18092},
      alertMessageIos: 'iPhoneの上部に会員ICカードを近づけてください',
      onDiscovered: (tag) async {
        final felica = FeliCa.from(tag);
        if (felica == null) {
          fail(CardReadFailure.unsupported);
          await NfcManager.instance.stopSession(
            errorMessageIos: '対応していないカードです',
          );
          return;
        }
        try {
          final result = CardReadResult(
            cardType: 'FeliCa',
            memberNumber: null,
            cardId: bytesToHex(felica.idm),
            readAt: _now(),
          );
          await NfcManager.instance.stopSession(alertMessageIos: '読み取りました');
          if (!completer.isCompleted) completer.complete(result);
        } catch (_) {
          fail(CardReadFailure.lost);
          await NfcManager.instance.stopSession(errorMessageIos: '読み取れませんでした');
        }
      },
      onSessionErrorIos: (e) => fail(
        e.code ==
                NfcReaderErrorCodeIos.readerSessionInvalidationErrorUserCanceled
            ? CardReadFailure.cancelled
            : CardReadFailure.lost,
      ),
    );
    return completer.future;
  }
}
