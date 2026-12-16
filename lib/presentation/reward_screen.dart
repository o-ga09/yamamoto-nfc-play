import 'package:cupertino_ui/cupertino_ui.dart';

import '../application/daily_reward_service.dart';
import 'app_theme.dart';
import 'widgets.dart';

/// ③ 日次特典。画像は権利確認(要件U5)までプレースホルダー。
class RewardScreen extends StatelessWidget {
  const RewardScreen({super.key, required this.claim});

  final RewardClaim claim;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text('今日の特典')),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.s4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              StatusChip(
                '${claim.alreadyReceived ? '✓ 受け取り済み・' : '★ '}'
                '${claim.date.month}月${claim.date.day}日の特典',
              ),
              const SizedBox(height: AppSpacing.s4),
              AspectRatio(
                aspectRatio: 4 / 3,
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0xFFECECEC),
                    borderRadius: BorderRadius.circular(AppSpacing.radius3xl),
                  ),
                  child: const Text(
                    '特典画像(プレースホルダー)',
                    style: TextStyle(
                      color: AppColors.sub,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.s4),
              const Text(
                '壁紙をプレゼント',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: AppSpacing.s2),
              const Text(
                '毎日1回、カードを読み取ると新しい特典が届きます。次の特典は明日の0:00からです。',
                style: TextStyle(fontSize: 15, color: AppColors.sub),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
