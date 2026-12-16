import '../../domain/card_read_result.dart';

enum CardReadFailure {
  /// 読み取り中にカードがずれた、または通信が途切れた。
  lost,

  /// 利用者が読み取りをキャンセルした。
  cancelled,

  /// 端末がNFCに対応していない、または無効。
  unavailable,

  /// FeliCaではない、または対応していないカード。
  unsupported,
}

class CardReadException implements Exception {
  const CardReadException(this.failure);

  final CardReadFailure failure;
}

/// ハードウェア依存(NFC)の抽象。実装は注入する。
abstract class CardReader {
  /// カードを読み取る。失敗時は [CardReadException] を投げる。
  Future<CardReadResult> read();
}
