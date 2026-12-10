# テスト・Lint

- 機能追加・修正には必ずテストを書く(`test/`、`flutter_test`)
- NFC(FeliCa)は実機のみ。テストはモック/フェイクで行い、実カードの読み取りに依存しない
- テストデータはダミー値のみ。実在の会員番号・IDm・カード内容を使わない
- PR前に必ず以下がエラーなしであること:
  - `dart format --set-exit-if-changed .`
  - `flutter analyze`
  - `flutter test`
- CI(`.github/workflows/ci.yml`)は analyze / test / 依存脆弱性(OSV) / シークレット検出(gitleaks)。赤いままマージしない
