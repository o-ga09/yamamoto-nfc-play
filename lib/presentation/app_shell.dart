import 'package:cupertino_ui/cupertino_ui.dart';

import '../application/daily_reward_service.dart';
import '../application/history_service.dart';
import '../data/card_reader/card_reader.dart';
import 'home_screen.dart';
import 'history_screen.dart';

/// タブ「ホーム / 履歴 / 特典」。履歴・特典タブの中身は後続PR。
class AppShell extends StatelessWidget {
  const AppShell({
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
    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(
        items: const [
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.dot_radiowaves_left_right),
            label: 'ホーム',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.list_bullet),
            label: '履歴',
          ),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.star), label: '特典'),
        ],
      ),
      tabBuilder: (context, index) => switch (index) {
        0 => HomeScreen(reader: reader, rewards: rewards, history: history),
        1 => HistoryScreen(history: history),
        _ => const _Placeholder(title: '特典'),
      },
    );
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(middle: Text(title)),
      child: const Center(child: Text('準備中です')),
    );
  }
}
