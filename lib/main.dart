import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'application/daily_reward_service.dart';
import 'data/card_reader/card_reader.dart';
import 'data/card_reader/fake_card_reader.dart';
import 'data/clock/clock.dart';
import 'data/store/receipt_store.dart';
import 'presentation/app_shell.dart';
import 'presentation/app_theme.dart';

void main() {
  // 実機のFeliCa実装(Spike)は別PR。それまではダミーを返すフェイクで画面を確認する。
  runApp(
    App(
      reader: FakeCardReader(),
      rewards: DailyRewardService(
        clock: const SystemClock(),
        store: SharedPreferencesReceiptStore(SharedPreferencesAsync()),
      ),
    ),
  );
}

class App extends StatelessWidget {
  const App({super.key, required this.reader, required this.rewards});

  final CardReader reader;
  final DailyRewardService rewards;

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      title: 'yamamoto-nfc-play',
      theme: appTheme,
      home: AppShell(reader: reader, rewards: rewards),
    );
  }
}
