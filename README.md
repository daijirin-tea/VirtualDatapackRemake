# mc_fs の使い方

`mc26.4.1-v0.1.0` は `nbt_util` の型判定と文字列分割を利用します。名前空間だけを取り込む場合はロード時に `mc_fs:load` と `nbt_util:load` を呼び出してください。

## チャットからの操作

関数の実行権限を持つプレイヤーが `/function mc_fs:ui/open/main` を実行すると、ルートが開きます。

- フォルダーの `[+]` で子を展開し、`[-]` で折りたたみます。現在地は変わりません。親を開き直すと子孫の展開状態も戻ります。「すべて閉じる」で全階層の展開を解除できます。
- 見出しの先頭の `/` でルートへ、各フォルダー名でその階層へ移動します。例えば `/demo/data/a.txt` の `demo/` を押すと `/demo/` が開きます。
- 名前をクリックすると、そのフォルダーに移動するかファイルの本文を表示します。新規作成先は見出しのフォルダーです。
- ツリーは1ページ8行です。「前の8件」「次の8件」でページを移動し、「再表示」で先頭に戻ります。
- 「＋ ファイル」「＋ フォルダー」で現在の階層に作成します。名前は128文字までで、区切りの `/` は使えません。既存の項目は上書きしません。
- 「本文を編集」で文字列を編集できます。入力欄は8192文字までです。その他の NBT 型は閲覧専用です。
- ファイルまたは空フォルダーの削除には確認画面が出ます。

見出しには現在地のパス、各行にはその項目の名前を表示します。操作ボタンは一覧や本文の下にあります。黄色がフォルダー、白がファイルです。画面を切り替えるときは空行で前の表示を押し上げます。

通常のボタンは `/trigger mc_fs.ui set <番号>` を使います。起動と、名前や本文を送信する操作には関数の実行権限が必要です。名前空間だけを取り込む場合は毎ティック `mc_fs:tick` を実行してください。

`storage mc_fs: sessions."<UUID>"` に表示中のパス、一覧、操作番号と処理の対応表を保存します。UUID は整数配列の文字列表現です。クリック時は実行者の画面に登録された操作だけを受け付けます。

ファイルは全員で共有します。操作画面はプレイヤーごとに最新のものだけが有効です。再読込後は開き直してください。

## パスとファイル内容

ルートは空文字列 `""`、その下は `demo/data` のように指定します。大文字と小文字を区別します。先頭・末尾のスラッシュ、連続するスラッシュ、要素としての `.` と `..` は無効です。親ディレクトリは先に作成してください。

本文には文字列、行のリスト、複合タグ、バイト配列など任意の NBT を指定できます。拡張子による変換は行いません。

## 使用例

```mcfunction
data modify storage mc_fs: frames append value {input:{path:"demo"}}
function mc_fs:mkdir/main
data get storage mc_fs: frames[-1].output

data modify storage mc_fs: frames[-1].input set value {path:"demo/hello.mcfunction",content:["say こんにちは"]}
function mc_fs:write/main
data get storage mc_fs: frames[-1].output

function mc_fs:read/main
data get storage mc_fs: frames[-1].output
data remove storage mc_fs: frames[-1]
```

各呼び出しで `frames[-1].output` が置き換わります。結果を使い終えたら呼び出し側でフレームを削除します。

## 関数一覧

共通入力は `{path:string}` です。成功時は `{ok:1b}` に表の項目が加わります。失敗時は `{ok:0b,error:string}` が返ります。

| 関数 | 操作と成功時の追加項目 |
| --- | --- |
| `mc_fs:mkdir/main` | ディレクトリを1階層作成 |
| `mc_fs:write/main` | 入力の `content` で新規作成または上書き |
| `mc_fs:read/main` | 本文を `content` に返す |
| `mc_fs:list/main` | 直下のファイルとディレクトリをルートからのパスで `paths` に返す |
| `mc_fs:exists/main` | 存在すれば `exists:1b` と `kind`（`file` または `directory`）、なければ `exists:0b` |
| `mc_fs:delete/main` | ファイルまたは空ディレクトリを削除 |

入力不備は `invalid_path` または `missing_content`、親がないかファイルなら `missing_parent`、作成先の重複は `already_exists` です。対象がない場合は `not_found`、種類が違う場合は `is_directory` または `not_directory` です。ルートの削除は `root`、子が残るディレクトリの削除は `not_empty` で拒否します。
