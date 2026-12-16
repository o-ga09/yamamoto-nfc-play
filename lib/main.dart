import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'application/daily_reward_service.dart';
import 'application/history_service.dart';
import 'data/card_reader/card_reader.dart';
import 'data/card_reader/felica_card_reader.dart';
import 'data/clock/clock.dart';
import 'data/store/history_store.dart';
import 'data/store/receipt_store.dart';
import 'presentation/app_shell.dart';
import 'presentation/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final history = HistoryService(
    SharedPreferencesHistoryStore(SharedPreferencesAsync()),
  );
  await history.load();
  runApp(
    App(
      reader: FeliCaCardReader(),
      history: history,
      rewards: DailyRewardService(
        clock: const SystemClock(),
        store: SharedPreferencesReceiptStore(SharedPreferencesAsync()),
      ),
    ),
  );
}

class App extends StatelessWidget {
  const App({
    super.key,
    required this.reader,
    required this.rewards,
    required this.history,
  });

  final CardReader reader;
  final DailyRewardService rewards;
  final HistoryService history;

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      title: 'yamamoto-nfc-play',
      theme: appTheme,
      home: AppShell(reader: reader, rewards: rewards, history: history),
    );
  }
}
