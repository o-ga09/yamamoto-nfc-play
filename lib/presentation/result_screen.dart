import 'package:cupertino_ui/cupertino_ui.dart';

import '../application/daily_reward_service.dart';
import '../domain/card_read_result.dart';
import 'app_theme.dart';
import 'reward_screen.dart';
import 'widgets.dart';

String formatDateTime(DateTime t) =>
    '${t.year}年${t.month}月${t.day}日 ${t.hour}:${t.minute.toString().padLeft(2, '0')}';

/// ② 読み取り結果。
class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.result,
    required this.rewards,
    required this.onRetry,
  });

  final CardReadResult result;
  final DailyRewardService rewards;
  final VoidCallback onRetry;

  Future<void> _openReward(BuildContext context) async {
    final claim = await rewards.claim();
    if (!context.mounted) return;
    await Navigator.of(context).push(
      CupertinoPageRoute<void>(builder: (_) => RewardScreen(claim: claim)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final rows = <(String, String, bool)>[
      ('カード種別', result.cardType, false),
      if (result.memberNumber case final n?) ('会員番号', n, true),
      ('カードID', result.maskedCardId, true),
      ('読み取り日時', formatDateTime(result.readAt), false),
    ];
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: const Text('読み取り結果'),
        leading: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('閉じる'),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.s4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const StatusChip('✓ 読み取りできました'),
              const SizedBox(height: AppSpacing.s4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4),
                decoration: BoxDecoration(
                  color: AppColors.tile,
                  borderRadius: BorderRadius.circular(AppSpacing.radius3xl),
                ),
                child: Column(
                  children: [
                    for (var i = 0; i < rows.length; i++)
                      _Row(
                        label: rows[i].$1,
                        value: rows[i].$2,
                        mono: rows[i].$3,
                        last: i == rows.length - 1,
                      ),
                  ],
                ),
              ),
              const Spacer(),
              AppButton(
                label: '今日の特典を見る',
                onPressed: () => _openReward(context),
              ),
              const SizedBox(height: AppSpacing.s3),
              AppButton(
                label: 'もう一度読み取る',
                secondary: true,
                onPressed: () {
                  Navigator.of(context).pop();
                  onRetry();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.label,
    required this.value,
    required this.mono,
    required this.last,
  });

  final String label;
  final String value;
  final bool mono;
  final bool last;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.s3),
      decoration: BoxDecoration(
        border: last
            ? null
            : const Border(bottom: BorderSide(color: AppColors.line)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 15, color: AppColors.sub),
          ),
          const SizedBox(width: AppSpacing.s3),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(
                fontSize: mono ? 14 : 15,
                fontFamily: mono ? 'Menlo' : null,
                color: AppColors.ink,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
