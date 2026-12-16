import 'package:cupertino_ui/cupertino_ui.dart';

import '../application/daily_reward_service.dart';
import '../application/history_service.dart';
import '../data/card_reader/card_reader.dart';
import 'app_theme.dart';
import 'result_screen.dart';
import 'widgets.dart';

/// ① ホーム(読み取り待ち)と ④ 読み取りエラー。
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.reader,
    required this.rewards,
    required this.history,
  });

  final CardReader reader;
  final DailyRewardService rewards;
  final HistoryService history;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _reading = false;
  CardReadFailure? _failure;

  Future<void> _read() async {
    if (_reading) return;
    setState(() {
      _reading = true;
      _failure = null;
    });
    try {
      final result = await widget.reader.read();
      if (!mounted) return;
      setState(() => _reading = false);
      await widget.history.add(result.readAt);
      if (!mounted) return;
      await Navigator.of(context, rootNavigator: true).push(
        CupertinoPageRoute<void>(
          fullscreenDialog: true,
          builder: (_) => ResultScreen(
            result: result,
            rewards: widget.rewards,
            onRetry: _read,
          ),
        ),
      );
    } on CardReadException catch (e) {
      if (!mounted) return;
      setState(() {
        _reading = false;
        // キャンセルはエラー扱いにしない。
        _failure = e.failure == CardReadFailure.cancelled ? null : e.failure;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final failure = _failure;
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text('ホーム')),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.s4),
          child: failure == null ? _waiting() : _error(failure),
        ),
      ),
    );
  }

  Widget _waiting() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const _Ring(),
        const SizedBox(height: 36),
        const Text(
          'カードをかざす',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: AppSpacing.s2),
        const Text(
          'iPhoneの上部に、会員ICカードを近づけてください。',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 15, color: AppColors.sub),
        ),
        const SizedBox(height: AppSpacing.s6),
        AppButton(
          label: _reading ? '読み取り中…' : '読み取りを始める',
          onPressed: _reading ? null : _read,
        ),
      ],
    );
  }

  Widget _error(CardReadFailure failure) {
    final message = switch (failure) {
      CardReadFailure.unavailable =>
        'この端末ではNFCを使えないか、設定で無効になっています。設定を確認してください。',
      CardReadFailure.unsupported =>
        'このカードには対応していません。山本彩ファンクラブの会員ICカードをお試しください。',
      _ => 'カードがずれた可能性があります。iPhoneの上部にカードを当てたまま、もう一度お試しください。',
    };
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppSpacing.s4),
          decoration: BoxDecoration(
            color: AppColors.accentBg,
            borderRadius: BorderRadius.circular(AppSpacing.radius3xl),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('⚠', style: TextStyle(color: AppColors.primary)),
              const SizedBox(width: AppSpacing.s3),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    children: [
                      const TextSpan(
                        text: '読み取れませんでした\n',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      TextSpan(text: message),
                    ],
                  ),
                  style: const TextStyle(fontSize: 15, color: AppColors.ink),
                ),
              ),
            ],
          ),
        ),
        const Spacer(),
        AppButton(label: 'もう一度読み取る', onPressed: _reading ? null : _read),
      ],
    );
  }
}

class _Ring extends StatelessWidget {
  const _Ring();

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'カードをかざす位置',
      child: Container(
        width: 168,
        height: 168,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.primary, width: 2),
        ),
        alignment: Alignment.center,
        child: Container(
          width: 104,
          height: 66,
          decoration: BoxDecoration(
            color: AppColors.tile,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.ink, width: 2),
          ),
        ),
      ),
    );
  }
}
