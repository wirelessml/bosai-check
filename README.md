# AltStore PAL 配布検証プロジェクト「防災チェック」

作成: 2026-07-29。目的: スマホ新法下の日本で、自作iOSアプリを
AltStore PAL経由で配布する全工程を一度通して検証する。

## Mac版（プレビュー配布）

Releases に macOS 版（Apple Silicon, macOS 14+）の zip があります。
**未署名（ad-hoc署名）のため、初回起動時は Gatekeeper にブロックされます。**

1. zip を展開して `防災チェック.app`（BosaiCheck.app）をアプリケーションフォルダ等へ移動
2. **右クリック →「開く」→ ダイアログでもう一度「開く」**（初回のみ）
   - それでも開けない場合: システム設定 → プライバシーとセキュリティ → 「このまま開く」
   - ターミナル派: `xattr -dr com.apple.quarantine BosaiCheck.app`

iOS版はAltStore PAL経由での配布を準備中です（下記工程表を参照）。

## アプリ概要

- 名称: 防災チェック（BosaiCheck）
- 内容: 非常持ち出し品チェックリスト（5分類・完全オフライン・登録不要）
- Bundle ID: `com.wirelessml.bosaicheck`
- Deployment Target: iOS 17.0（配布対象は日本のiOS 26.2+のiPhone）
- プロジェクト生成: XcodeGen（`project.yml` を編集後 `xcodegen generate`）

## 工程チェックリスト

- [x] 1. プロジェクト雛形作成（XcodeGen + SwiftUI）
  - [x] Swiftコード型チェック通過（CLT・macOS SDKで検証済み 2026-07-29）
  - [x] macOSプレビュー版ビルド（`build/BosaiCheck-mac`、実行するとMacでUI確認可）
  - [x] アプリアイコン生成（`tools/make_icon.swift` → Assets.xcassets、単一1024px方式）
  - [x] AltStoreソースJSON雛形（`distribution/source-template.json`、REPLACE_ME箇所は
        Developer Program登録後に確定: marketplaceID＝App Store ConnectのApple ID等）
- [ ] 2. Xcode導入（`sudo mas install 497799835` または App Store GUI）
- [ ] 3. Apple Developer Program 登録（年99ドル・個人でOK）
      https://developer.apple.com/programs/enroll/
- [ ] 4. 改定DPLA（日本向け Attachment 12 含む）に同意
      ※Account Holderのみ同意可。EU向けAddendumは日本のみ配布なら不要
- [ ] 5. `project.yml` に DEVELOPMENT_TEAM（Team ID）を設定して再生成
- [ ] 6. Xcodeでアーカイブ → App Store Connect にアップロード
- [ ] 7. App Store Connect で Review Type を「Notarization」にして提出
- [ ] 8. 公証通過後、ADP（Alternative Distribution Package）をダウンロード
      ※manifest.json は改変禁止
- [ ] 9. ADPをHTTPSでホスト（GitHub Releases 可）
- [ ] 10. ソースJSON（アプリ名・bundleID・アイコンURL・ADPのURL）を作成して公開
- [ ] 11. iPhone（iOS 26.2+）にAltStore PALを導入し、ソース追加 → インストール検証
- [ ] 12. 導入摩擦（ステップ数・警告文言）を記録して総括

## 参考

- 開発者向け手順: https://faq.altstore.io/developers/distribute-with-altstore-pal
- ソースJSONの作り方: https://faq.altstore.io/developers/make-a-source
- Apple公式（日本の代替配布）: https://developer.apple.com/support/app-distribution-in-japan/
- 日本の個人開発者の先行事例:
  - https://zenn.dev/cizzuk/articles/9636f9dba0acf4
  - https://note.com/0nji/n/n183fa258401e （AltStudioのソースJSON生成に空文字列バグ、
    Patreon設定を空オブジェクトで残すと無料表示なのにDL制限がかかる点に注意）

## 費用メモ

- Apple Developer Program: 年99ドル（唯一の固定費）
- CTC 5%: 無料アプリ（デジタル販売なし）なので0円
- AltStore PAL側手数料: 0（€0コミッション方針）
- ADPホスティング: GitHub Releasesなら0円
