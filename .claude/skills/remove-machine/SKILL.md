---
name: remove-machine
description: 誰も使わなくなった機種をアプリから完全に削除する（アプリ容量を減らすため）。機種フォルダ（Swift＋xcassets）を削除し、pbxproj のグループ・参照を除去、commonVar（initMachine/バッジ/ロック/forcedUnlockReward）・ContentViewVer2.getLinkView・旧ホーム ContentView（リンク/お気に入り）から参照を外してフルビルドで確認する。複数機種まとめて可。「機種を削除」「使われていない機種を消して」等で起動。add-machine の逆。SetteiSaCountApp 専用。
---

# 機種の完全削除

撤去が進み誰も使わなくなった機種を、**容量が減る形で**完全に削除する（add-machine の逆）。容量に効くのは機種フォルダ（画像 xcassets と Swift）をプロジェクトから外すことで、ホーム一覧から外すだけでは1バイトも減らない。2026-11 に わた婚(4803)/ゴブスレ2(4950)/Re:ゼロ2(4658)/ルパン大航海(4689) で実施した手順の一般化。

スクリプト：`.claude/skills/remove-machine/scripts/`
- `remove_pbx_groups.py <pbxproj> <フォルダ名>...`：グループ配下（サブグループ含む）の FileReference / BuildFile / ビルドフェーズ参照 / 親 children / グループ定義を除去。残骸 ID があれば書き込まず中止。
- `remove_legacy_home.py <ContentView.swift> <FavoriteKey>...`：旧ホームのリンクブロック（アイコン・リスト両方）、お気に入り `@AppStorage`、お気に入り設定 `Toggle` を除去。

## 1. 対象の特定（読み取りのみ）
ユーザーが挙げた機種名から、`commonVar.swift` の `initMachine` を引いて **id / name / iconName** を確定し、各機種について次を表にする：
- **フォルダ名**：`SetteiSaCountApp/` 直下のディレクトリ（prefix と違うことがある。例 watakon → `watashiNoShiawasenaKekkon/`）。`iconName` 由来の prefix で `ls -d SetteiSaCountApp/*/` を当たり、中の `<prefix>ViewTop.swift` で確認。
- **prefix**（ファイル名・`<prefix>ViewTop` の接頭辞）と **FavoriteKey**（旧ホームの `isSelectedFavorite<Key>`。通常 prefix の先頭大文字）。
- フォルダ容量（`du -sk`）。
- **シリーズ機種に注意**：ジャグラー／ハナハナは `initMachine` ではなく `initJuglerMachine` / `initHanahanaMachine`、リンクは各シリーズページ側。対象に含まれる場合は参照箇所が別なので個別に洗い出す。

## 2. 参照の洗い出し（読み取りのみ）
```bash
# prefix ごとにフォルダ外の参照（大文字小文字無視）
grep -rn -i "<prefix>" SetteiSaCountApp --include="*.swift" | grep -v "^SetteiSaCountApp/<フォルダ名>/"
# フォルダ内で定義された型がフォルダ外・ContentView 以外で使われていないか
```
フォルダ内の `struct/class/enum` 名を列挙し、フォルダ外（ContentView 系を除く）で使われていないことを確認する。使われていたら削除前にユーザーへ報告。

想定される参照：
| 場所 | 内容 |
|---|---|
| `Common/class/commonVar.swift` | `initMachine` の `Machine(id: "<id>", …)` 行／`// ---- <機種名>` 配下の `@AppStorage("<prefix>…")`（isUnlocked・TempUnlockDateDouble・MachineIconBadge・Menu*Badge）と見出し行／`forcedUnlockReward()` の `<prefix>isUnlocked = true`／`machines.updateMachineIsUnlocked(id: "<id>", …)` |
| `ContentViewVer2.swift` | `getLinkView` の `case "<id>": return AnyView(<prefix>ViewTop(…))` |
| `ContentView.swift`（旧ホーム） | お気に入り `@AppStorage`、アイコン表示・リスト表示のリンクブロック、お気に入り設定の `Toggle` |
| `Common/class/verNNNN*.swift`・`Common/tipkit/verTip/*` | **コメントアウト済みなら触らない**（ビルドに無関係）。有効な参照があれば外す |
| 現行の `verNNNNFirstLaunch()` | 対象機種の `updateMachineBadgeStatus` / バッジ代入があれば外す |

**ユーザーに一覧（対象表＋削除する箇所＋残すもの）を提示し、承認を得てから手順3へ**。

### 既存ユーザーの保存データについて（質問されたら説明）
- `savedMachinesData`（機種一覧 JSON）に対象機種が残っていても、`loadMachines()` の `merged(saved:catalog:)` が `guard let base = byId[s.id] else { continue }` でカタログ（initMachine）に無い ID を除外するため、ホームには出ない。次回 `machines` 変更時の `didSet` 保存で JSON からも消える。
- 本質は **initMachine から消すこと**。getLinkView の case だけ消して initMachine に残すと、アイコンが出てタップで「準備中」になる。
- 機種ごとのカウント値・メモリー・バッジの AppStorage キーは端末の UserDefaults に残るが、参照されず数KBなので放置でよい。

## 3. 削除
1. **バックアップ**：`cp SetteiSaCountApp.xcodeproj/project.pbxproj <scratchpad>/pbxproj_remove.bak`
2. **pbxproj**：
   ```bash
   python3 .claude/skills/remove-machine/scripts/remove_pbx_groups.py SetteiSaCountApp.xcodeproj/project.pbxproj <フォルダ名1> <フォルダ名2> …
   plutil -lint SetteiSaCountApp.xcodeproj/project.pbxproj
   grep -c "<prefix>" SetteiSaCountApp.xcodeproj/project.pbxproj   # 各 prefix・フォルダ名で 0
   ```
   buildFiles が fileRefs より多いのは2ターゲット登録（KoyakuPattern テーブル等）があるため。正常。
3. **フォルダ**：`git rm -r -q SetteiSaCountApp/<フォルダ名>` → `.DS_Store` だけ残ってディレクトリが消えないことがあるので `ls` で確認し、残れば `rm -r`。
4. **commonVar.swift**：initMachine の行、`@AppStorage("<prefix>…")` 行、`// ---- <機種名>` 見出し（中身が空になったら見出しと直後の空行も）、`forcedUnlockReward()` の `<prefix>isUnlocked = true` / `updateMachineIsUnlocked(id: "<id>", …)` を削除。
5. **ContentViewVer2.swift**：`case "<id>":` 行を削除。
6. **ContentView.swift**：
   ```bash
   python3 .claude/skills/remove-machine/scripts/remove_legacy_home.py SetteiSaCountApp/ContentView.swift <Key1> <Key2> …
   ```
   出力の blocks は通常「機種数×2」（アイコン表示＋リスト表示）、toggles・appstorage は機種数。ずれていたら該当箇所を目視確認。
7. 手順2で見つけたその他の有効な参照を削除。

## 4. 検証
- `grep -rn -i -E "<prefix1>|<prefix2>|…" SetteiSaCountApp --include="*.swift"` → コメント行以外 0 件。pbxproj も 0 件。
- 編集した Swift を `xcrun swiftc -parse`。
- **フルビルドを行う**（多ファイル削除＋pbxproj 大量編集のため。add-machine と同じ扱いの例外）：
  `xcodebuild -scheme SetteiSaCountApp -destination 'generic/platform=iOS Simulator' -configuration Debug build`
  およそ10分。バックグラウンド実行して `error:|BUILD SUCCEEDED|BUILD FAILED` を確認。失敗したら原因を直すか、pbxproj をバックアップから戻し `git checkout`/`git restore --staged` で元に戻して報告。

## 5. 報告
- 削除した機種（id・フォルダ・容量）、各ファイルで外した箇所と件数、残したもの（コメントアウト済み参照など）、ビルド結果。
- 提案コミットメッセージ：`[整理]使われなくなった機種を削除（<機種名>、…）`（末尾に `Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>`）。**コミットはユーザー指示後**。

## 注意
- ホーム一覧から外すだけ（initMachine のみ削除）では容量は減らない。必ずフォルダ＋pbxproj まで消す。
- 古い機種ほど旧方式（`<prefix>isUnlocked`、旧ホームのリンク、`MachineIconBadge`）の参照が散らばっている。手順2の grep を省略しない。
- 他機種と共有している画像・部品がフォルダ内に無いか、手順2の型チェックで確認してから消す。
