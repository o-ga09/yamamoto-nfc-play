# yamamoto-nfc-play

山本彩ファンクラブ会員ICカード(FeliCa)を読み取って遊ぶ、Flutter製のiOSアプリ。
将来機能: NFC(FeliCa)読み取り / 読み取り情報の表示 / 日次の特典画像表示。

詳細ルールは `.claude/rules/` を参照。

## 基本ルール
- 対象はiOSのみ。UIはCupertino(`package:cupertino_ui/cupertino_ui.dart`)前提。Materialは使わない
- iOSのFeliCa読み取りは実機のみ。シミュレータでは読めないため、テストはNFC層をインターフェースで抽象化してモックする
- **Publicリポジトリ**。秘密情報・個人情報・会員番号・IDm・カードの実データは絶対にコミットしない(テストデータ・ログ・スクリーンショット含む)
- 1PR1目的。無関係な変更を混ぜない
- 変更には必ずテストを付ける。`flutter analyze` と `flutter test` が通らない状態でPRを出さない

## コマンド
```sh
flutter pub get
dart format .
flutter analyze
flutter test
```
