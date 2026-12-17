# CLAUDE.md

ETS2 のウィンドウを全画面に合わせて起動する PowerShell のツール。

- 作業の進め方は app-dev-workflow スキルに従う。ここにはこのリポジトリ固有のことだけを書く
- `triple-screen.ps1` は BOM 付き UTF-8 で保存する（Windows PowerShell で日本語が化けるため）
- ETS2 の `config.cfg` は読むだけで、書き換えない
- 起動中にウィンドウが作り直されても合うように、正しい位置のまま 30 秒続くまで見張る
- 試すときは `-Process` に代わりのプロセス名、`-Folder` に `config.cfg` の写しを置いたフォルダを渡す
- コミットの作者は `kotaooka <115392256+kotaooka@users.noreply.github.com>`
- PC のユーザー名を含むパスは入れない
- 表示する文は日本語と英語の両方を `$texts` に足す。README は英語（`README.md`）と日本語（`README.ja.md`）の内容をそろえる
- 版番号は `triple-screen.ps1` の `$version` だけに書く。`docs/releases/<版番号>.md` に説明を書き、版番号を上げて main にマージすると、GitHub Actions がリリースを作る
