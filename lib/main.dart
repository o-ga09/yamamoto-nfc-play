import 'package:cupertino_ui/cupertino_ui.dart';

void main() {
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      title: 'yamamoto-nfc-play',
      home: CupertinoPageScaffold(
        navigationBar: CupertinoNavigationBar(
          middle: Text('yamamoto-nfc-play'),
        ),
        child: SizedBox.shrink(),
      ),
    );
  }
}
