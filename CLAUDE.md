# CLAUDE.md

ETS2 のウィンドウを全画面に合わせて起動する PowerShell のツール。

- 作業の進め方は app-dev-workflow スキルに従う。ここにはこのリポジトリ固有のことだけを書く
- `triple-screen.ps1` は BOM 付き UTF-8 で保存する（Windows PowerShell で日本語が化けるため）
- ETS2 の `config.cfg` は読むだけで、書き換えない
- 起動中にウィンドウが作り直されても合うように、正しい位置のまま 30 秒続くまで見張る
- 試すときは `-Process` に代わりのプロセス名、`-Folder` に `config.cfg` の写しを置いたフォルダを渡す
- コミットの作者は `kotaooka <115392256+kotaooka@users.noreply.github.com>`
- PC のユーザー名を含むパスは入れない
