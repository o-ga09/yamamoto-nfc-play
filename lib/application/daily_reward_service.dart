import '../data/clock/clock.dart';
import '../data/store/receipt_store.dart';

class RewardClaim {
  const RewardClaim({required this.date, required this.alreadyReceived});

  /// 特典の日付(端末のローカル日付)。
  final DateTime date;

  /// 同じ日に受け取り済みか。
  final bool alreadyReceived;
}

/// 1日1回の特典判定。「1日」は端末ローカル時刻の0:00区切り(要件U3の仮置き)。
class DailyRewardService {
  const DailyRewardService({required this.clock, required this.store});

  final Clock clock;
  final ReceiptStore store;

  static String dateKey(DateTime t) =>
      '${t.year.toString().padLeft(4, '0')}-'
      '${t.month.toString().padLeft(2, '0')}-'
      '${t.day.toString().padLeft(2, '0')}';

  Future<RewardClaim> claim() async {
    final now = clock.now();
    final today = dateKey(now);
    final already = await store.lastReceivedDate() == today;
    if (!already) await store.saveReceivedDate(today);
    return RewardClaim(
      date: DateTime(now.year, now.month, now.day),
      alreadyReceived: already,
    );
  }
}
