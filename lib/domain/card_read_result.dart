/// 読み取り結果。画面に表示したら破棄する(保存・ログ出力しない)。
class CardReadResult {
  const CardReadResult({
    required this.cardType,
    required this.memberNumber,
    required this.cardId,
    required this.readAt,
  });

  final String cardType;

  /// 読み取れない場合は null(要件U1)。
  final String? memberNumber;

  /// 16進のカードID(区切りなし)。表示には [maskedCardId] を使う。
  final String cardId;
  final DateTime readAt;

  /// 先頭3バイトだけ見せ、残りを伏せる。例: `01 2E 4A •• •• •• •• ••`
  String get maskedCardId {
    final bytes = <String>[
      for (var i = 0; i + 1 < cardId.length; i += 2)
        cardId.substring(i, i + 2).toUpperCase(),
    ];
    return [for (var i = 0; i < bytes.length; i++) i < 3 ? bytes[i] : '••']
        .join(' ');
  }
}
