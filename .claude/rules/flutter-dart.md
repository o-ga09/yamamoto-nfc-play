# Flutter / Dart 規約

- Dart公式スタイルに従う。`dart format .` を通す(CIでも検査)
- `analysis_options.yaml`(flutter_lints)の警告を残さない。`// ignore:` は理由を添えた場合のみ
- UIはCupertinoウィジェットを使う。`package:flutter/cupertino.dart` は非推奨のため `package:cupertino_ui/cupertino_ui.dart` をimportする
- Widgetは可能な限り `const`。巨大な `build` は小さなWidgetに分割する
- `lib/` 配下はファイル名 `snake_case`、型は `UpperCamelCase`、変数・関数は `lowerCamelCase`
- ハードウェア依存(NFC等)は抽象クラス越しに扱い、実装を注入できるようにする
- 非同期処理後に `BuildContext` を使う場合は `mounted` を確認する
- 依存追加は必要最小限にし、PR説明に理由を書く。`pubspec.lock` はコミットする
