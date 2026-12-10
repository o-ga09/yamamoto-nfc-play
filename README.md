# yamamoto-nfc-play

山本彩ファンクラブ会員ICカード(FeliCa)を読み取って遊ぶ、Flutter製のiOSアプリ。

## 開発

```sh
flutter pub get
flutter analyze
flutter test
```

- iOSのFeliCa読み取りは実機のみ(シミュレータ不可)。テストはモック前提
- 開発ルールは [CLAUDE.md](CLAUDE.md) を参照
