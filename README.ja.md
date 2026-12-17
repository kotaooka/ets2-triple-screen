# ETS2 Triple Screen

[English](README.md) | 日本語

**Euro Truck Simulator 2 を、並べた画面いっぱいに広げて起動するツールです。** Windows 用です。

枠なしウィンドウの ETS2 を、いちばん左の画面からいちばん右の画面までぴったりの位置に動かします。ゲームの設定ファイルは変えません。ほかに入れるものはありません。

## 入れ方

1. [リリース](https://github.com/kotaooka/ets2-triple-screen/releases/latest)から `ETS2-Triple-Screen-（版番号）.zip` をダウンロードする
2. 好きな場所に展開する。2つのファイルは同じフォルダに置いておく

はじめて開くときに Windows の警告が出たら、「詳細情報」→「実行」を押します。

## 準備

ETS2 を次の設定にしておきます。

- 解像度：全部の画面の合計（1920×1080 が3枚なら 5760×1080）
- フルスクリーン：オフ
- マルチモニター：画面の並びに合わせる

解像度の一覧に出ないときは、マイドキュメントの `Euro Truck Simulator 2\config.cfg` で、次の値を書き換えます。

```
uset r_mode_width "5760"
uset r_mode_height "1080"
uset r_fullscreen "0"
uset r_windowed_borderless "1"
uset r_multimon_mode "2"
```

## 使い方

`ETS2 Triple Screen.cmd` をダブルクリックすると、Steam から ETS2 が起動し、ウィンドウが全画面に広がります。黒い窓は、位置が合って 30 秒ほどたつか、ETS2 を終えると、自動で閉じます。

ETS2 がもう動いているときは、起動せずに位置だけを合わせます。

### 別のツールから ETS2 を起動するとき

そのツールのファイルを `ETS2 Triple Screen.cmd` の上にドラッグ＆ドロップするか、引数に渡します。Steam の代わりに、そのツールを動かして ETS2 を待ちます。

```powershell
& ".\ETS2 Triple Screen.cmd" "C:\path\to\launcher.cmd"
```

## 制限

- 全部の画面の高さがそろっていて、横一列に並んでいることを前提にしています
- 画面の一部だけを使う配置には対応していません

## ライセンス

[MIT License](LICENSE)。非公式のツールで、SCS Software とは関係ありません。
