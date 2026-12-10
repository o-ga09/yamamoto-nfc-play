import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yamamoto_nfc_play/main.dart';

void main() {
  testWidgets('App renders a Cupertino shell', (tester) async {
    await tester.pumpWidget(const App());

    expect(find.byType(CupertinoApp), findsOneWidget);
    expect(find.text('yamamoto-nfc-play'), findsOneWidget);
  });
}
