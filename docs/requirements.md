# 要件定義: yamamoto-nfc-play

- ステータス: ドラフト(オーナーの承認待ち)
- 作成日: 2026-12-10
- 関連: [DesignDoc](design-doc.md)
- 表記: 【事実】は根拠を示せるもの、【推測】は根拠が未確認のもの、【未確定】はオーナーの判断が要るもの。

## 1. 目的

山本彩ファンクラブの会員ICカード(FeliCa)を iPhone で読み取り、読み取った情報を画面に表示する。1日1回、読み取ると特典(画像など)を表示する。カードを「かざして遊ぶ」ためのアプリで、個人で使う想定。

## 2. 想定ユーザー

- 山本彩ファンクラブの会員で、会員ICカードを持っている人(まずはオーナー本人)
- iPhone(NFC対応機種)を使っている人

【未確定】配布範囲(オーナー本人のみか、ほかの会員にも渡すか)は決まっていない。本番公開・課金・外部公開は行わない(依頼の制約)。

## 3. 前提(確認できたこと)

| # | 内容 | 根拠 |
|---|---|---|
| F1 | 対象は iOS のみ。Flutter で作る。UI は Cupertino | [CLAUDE.md](../CLAUDE.md) |
| F2 | iOS の FeliCa 読み取りは実機のみ。シミュレータでは読めない | [CLAUDE.md](../CLAUDE.md)、依頼の仕様 |
| F3 | iOS で FeliCa を読むには、NFC の capability(NFC Tag Reading)と、Info.plist の FeliCa システムコード指定が要る | 依頼の仕様。plist のキー `com.apple.developer.nfc.readersession.felica.systemcodes` は [nfc_manager](https://pub.dev/packages/nfc_manager) と [flutter_nfc_kit](https://pub.dev/packages/flutter_nfc_kit) の README に記載(Apple の該当ページは未取得) |
| F4 | Core NFC の `NFCTagReaderSession` は ISO 7816、ISO 15693、FeliCa、MIFARE を読める。利用には entitlement と `NFCReaderUsageDescription` が必要 | [Apple: NFCTagReaderSession](https://developer.apple.com/documentation/corenfc/nfctagreadersession)、[Apple: NFCReaderUsageDescription](https://developer.apple.com/documentation/bundleresources/information_property_list/nfcreaderusagedescription) |
| F5 | `NFCFeliCaTag` から、IDm(`currentIDm`)、選択中のシステムコード(`currentSystemCode`)、Polling、Read Without Encryption などの FeliCa コマンドが使える | [Apple: NFCFeliCaTag](https://developer.apple.com/documentation/corenfc/nfcfelicatag) |
| F6 | リポジトリは Public。会員番号・IDm・システムコードなどカードの実データは、文書・コード・テスト・ログ・スクリーンショットのどれにも載せない | [.claude/rules/security.md](../.claude/rules/security.md) |

## 4. 機能要件

| ID | 要件 | 優先度 | 備考 |
|---|---|---|---|
| FR-01 | ホーム画面から、カードの読み取りを開始できる | 必須 | 画面イメージ①(ホーム) |
| FR-02 | iPhone で FeliCa カードを読み取る | 必須 | 実機のみ。読み取れる項目は FR-03 と【未確定】U1 |
| FR-03 | 読み取った情報を結果画面に表示する | 必須 | 表示項目は【未確定】U1 |
| FR-04 | 読み取りに失敗したとき、原因の見当と再試行の方法を表示する | 必須 | 画面イメージ④(エラー)。色だけでなく文言とマークでも伝える |
| FR-05 | 1日に1回、読み取りに成功すると、その日の特典を表示する | 必須 | 画面イメージ③(日次特典)。「1日」の区切りは【未確定】U3 |
| FR-06 | 同じ日に再度読み取った場合の挙動を決める(再表示する、または「受け取り済み」と表示する) | 必須 | 【未確定】U4 |
| FR-07 | 特典画像を端末に保存できる | 任意 | 画面イメージ③に「画像を保存する」がある。【未確定】U5 |
| FR-08 | 読み取りの履歴を表示する | 任意 | 画面イメージにタブ「履歴」がある。保存する項目は【未確定】U6 |
| FR-09 | 読み取れるカードかどうかを判定する(山本彩ファンクラブの会員カード以外を拒否するか) | 要判断 | 【未確定】U2 |

## 5. 非機能要件

| ID | 区分 | 要件 |
|---|---|---|
| NFR-01 | セキュリティ | カードの実データ(会員番号、IDm、PMm、システムコード、読み取りログ)をリポジトリに含めない。ログにも出さない(F6) |
| NFR-02 | プライバシー | カード情報は端末の外に送らない。通信は行わない(特典画像を端末内に持つ場合)。配信が必要になった場合は【未確定】U5 で再検討する |
| NFR-03 | テスト | NFC 層を抽象化し、テストはモック/フェイクで行う。実機での読み取りは手動確認とし、結果の実データは記録しない |
| NFR-04 | 品質 | `dart format`、`flutter analyze`、`flutter test` がエラーなし。CI(analyze / test / OSV / gitleaks)が緑 |
| NFR-05 | UI | Cupertino。共通デザインシステム「[o-ga09's Design System](https://claude.ai/artifact/DkZFCDCjSMUpF1a4271C4c)」を使い、変えるのはカラーだけ。文字と背景のコントラストは 4.5:1 以上(ミナトの画面イメージの確認結果) |
| NFR-06 | 対応環境 | iOS のみ。NFC 対応の iPhone の実機、縦向きのみ。最低 iOS バージョンは【未確定】U8 |
| NFR-07 | 依存 | 依存パッケージは必要最小限にし、追加理由を PR に書く。`pubspec.lock` はコミットする([.claude/rules/flutter-dart.md](../.claude/rules/flutter-dart.md)) |
| NFR-08 | 可用性 | 通信不要でオフラインでも動く |

## 6. 対象外

- Android 対応
- iPad、画面の横向き(iPhone の縦向きのみ。オーナー決定、カメ経由の伝聞)
- 本番公開(App Store 公開)、課金、外部公開
- カードへの書き込み、残高やポイントなど決済に関わる処理
- サーバーとの通信、アカウント登録、ログイン
- 他の種類のカード(ISO 15693、MIFARE など)の読み取り
- カードの実データを使った自動テスト

## 7. 未確定事項(オーナーに聞きたい点)

推測で埋めていない。回答をもらってから、本文を更新する。

| # | 質問 | なぜ必要か |
|---|---|---|
| U1 | 結果画面に何を表示したいか。画面イメージには「カード種別」「会員番号」「カードID」「読み取り日時」があるが、会員番号がカードのどの領域に入っているかは未確認。カード内の読み取れる項目を、実機で調べてよいか | 読める項目はカードの作りで決まる。会員番号が FeliCa の領域になく、券面の印字だけの場合は表示できない【推測】 |
| U2 | 山本彩ファンクラブの会員カード以外(交通系 IC など)をかざしたら、拒否するか、そのまま読み取るか | 判定には、そのカードのシステムコードなど固有の値が要る。ただし、この値はリポジトリに載せられない(F6) |
| U3 | 「日次」の区切りは、端末のローカル時刻の 0:00 か、日本時間の 0:00 か | 日付判定の実装が変わる。画面イメージには「次の特典は明日の0:00から」とある |
| U4 | 同じ日に2回目以降に読み取ったとき、同じ特典を再表示するか、「受け取り済み」と出すか | FR-06 の挙動 |
| U5 | 特典画像はどこから来るか。(a)アプリに同梱、(b)サーバーから配信、(c)別の方法。画像の権利(肖像権・著作権)の扱い、1日1枚の選び方(日付で固定、順番、ランダム)、全部で何枚か | 画像を Public リポジトリに置けるかが変わる。権利の問題があれば、リポジトリに置けない |
| U6 | 履歴タブは必要か。必要なら、何を保存するか(日付だけ、読み取り時刻、カードを識別する値) | カードを識別する値を保存すると、個人情報の扱いが重くなる |
| U7 | 複数のカードを使うか。カードごとに1日1回か、アプリ全体で1日1回か | 日次判定のキーが変わる |
| U8 | 最低サポートの iOS バージョンと、使う実機の機種 | Core NFC の対応範囲と、ビルド設定に影響する |
| U9 | 配布方法。オーナーの実機に直接ビルドするだけか、TestFlight を使うか | NFC の capability と署名の設定、Apple Developer Program の加入状況が関わる(必要な加入の種類は未確認) |
| U10 | Info.plist のシステムコードの扱い。システムコードはカードの実データとしてコミット禁止(F6)だが、ビルドには値が必要。値をリポジトリに入れない運用(ローカルのビルド設定に置く)でよいか | 規約と実装の食い違いを避ける。案は [DesignDoc §6](design-doc.md) |
| U11 | カードの読み取りと表示について、ファンクラブ側の規約上の制約を確認できているか | 個人利用でも規約に触れないかをオーナーが確認する必要がある。ぼくは規約を確認していない |
| U12 | (解決済み)カラーはクリムゾン案に決定。カメ経由の伝聞で、元の回答は未確認 | [DesignDoc §4](design-doc.md) に反映済み |
| U13 | アプリ名は「NFC Play」でよいか(画面イメージのタイトルは「NFC Play」だが、決定かどうかは未確認)。バンドル ID も未決 | Info.plist の表示名は雛形のまま(`Yamamoto Nfc Play`) |
