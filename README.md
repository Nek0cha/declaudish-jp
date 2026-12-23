# declaudish-jp

Claude が書く日本語の不自然さを減らす Claude Code プラグインです。直訳っぽい言い回し、余計な読点、頼まれていない補足、ツールに付ける凝った名前やコンセプトを対象にしています。

## 機能

- セッションの開始時とサブエージェントの起動時に、日本語の書き方のルール（`rules/core.md`）を読み込みます。
- `/declaudish-jp:fix` で既存の文言から不自然な日本語を探し、修正案の一覧を出します。選んだものだけを直します。

## インストール

```powershell
claude plugin marketplace add C:/Users/mu580/0_WorkspaceWin/10_Active/declaudish-jp
claude plugin install declaudish-jp@declaudish-jp
```

インストール後に開いたセッションから有効になります。

## ルールの変更

`rules/core.md` を編集します。毎回読み込まれるため、短く保ちます。判断の根拠にした回答は `docs/examples.md` にあります。`picker/index.html` は回答を集めるための選択ページです。

## テスト

```powershell
bash tests/test-inject-rules.sh
```
