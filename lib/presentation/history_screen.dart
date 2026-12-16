import 'package:cupertino_ui/cupertino_ui.dart';

import '../application/history_service.dart';
import 'app_theme.dart';
import 'result_screen.dart';

/// 履歴タブ。読み取り日時の一覧。
class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key, required this.history});

  final HistoryService history;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text('履歴')),
      child: SafeArea(
        child: ValueListenableBuilder<List<DateTime>>(
          valueListenable: history.entries,
          builder: (context, entries, _) {
            if (entries.isEmpty) {
              return const Center(
                child: Text(
                  'まだ読み取りの記録がありません',
                  style: TextStyle(color: AppColors.sub),
                ),
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.all(AppSpacing.s4),
              itemCount: entries.length,
              separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.s2),
              itemBuilder: (_, i) => Container(
                padding: const EdgeInsets.all(AppSpacing.s4),
                decoration: BoxDecoration(
                  color: AppColors.tile,
                  borderRadius: BorderRadius.circular(AppSpacing.radius3xl),
                ),
                child: Text(
                  formatDateTime(entries[i]),
                  style: const TextStyle(fontSize: 15),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
