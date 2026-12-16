import 'package:cupertino_ui/cupertino_ui.dart';

import 'data/card_reader/card_reader.dart';
import 'data/card_reader/fake_card_reader.dart';
import 'presentation/app_shell.dart';
import 'presentation/app_theme.dart';

void main() {
  // 実機のFeliCa実装(Spike)は別PR。それまではダミーを返すフェイクで画面を確認する。
  runApp(App(reader: FakeCardReader()));
}

class App extends StatelessWidget {
  const App({super.key, required this.reader});

  final CardReader reader;

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      title: 'yamamoto-nfc-play',
      theme: appTheme,
      home: AppShell(reader: reader),
    );
  }
}
