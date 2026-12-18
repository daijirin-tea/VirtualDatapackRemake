# 仮想データパックの使い方

`mc26.4.1-v0.1.0` は mc_fs 上の `datapacks/` 直下をパック単位で読み込みます。仮想関数は実際のワールドでコマンドを実行します。信頼できるパックだけを配置してください。

## 配置

再読込の途中停止を避けるため、コマンド実行数上限を初期値の 65,536 から 1,000,000 に引き上げることを推奨します。ワールド全体の設定は `/gamerule minecraft:max_command_sequence_length 1000000` で変更できます。

`/function mc_fs:ui/open/main` でファイルシステムを開き、次のように作成します。各ファイルの本文は文字列で保存してください。

```text
datapacks/
└ demo/
  ├ pack.mcmeta
  └ data/
    ├ example/
    │ └ function/
    │   └ hello.mcfunction
    └ minecraft/
      └ tags/
        └ function/
          └ load.json
```

**pack.mcmeta**

```json
{"pack":{"description":"挨拶の例","min_format":129,"max_format":129}}
```

**hello.mcfunction**

```mcfunction
say こんにちは
return 7
```

**load.json**

```json
{"values":["example:hello"]}
```

## 再読込と実行

`/function vdp_remake:reload` で仮想パックの変更を反映します。上の例では再読込時に `#minecraft:load` が実行され、挨拶が表示されます。診断は `/data get storage vdp_remake: logs` で確認できます。毎ティック実行する場合は `tick.json` に関数を登録します。

任意の関数を呼び出す例です。

```mcfunction
data modify storage vdp_remake: frames append value {input:{path:"example:hello"}}
function vdp_remake:run/main
data get storage vdp_remake: frames[-1].output
data remove storage vdp_remake: frames[-1]
```

タグは `path:"#minecraft:load"` のように指定し、マクロ引数は `input.arguments_compound` に渡します。

### 戻り値

`function vdp_remake:run/main` の成否と戻り値は、仮想関数の結果に従います。

| 仮想関数の終了方法 | success | result | `frames[-1].output` |
| --- | --- | --- | --- |
| `return 7` | 1 | 7 | `{success:1b,result:7}` |
| `return 0` | 1 | 0 | `{success:1b,result:0}` |
| `return fail` または未登録の関数 | 0 | 0 | `{success:0b,result:0}` |
| `return` なし（void） | なし | なし | `{}` |

void の場合は `execute store` の保存先も更新されません。保存先を再利用する場合は呼び出し前に消去してください。フレーム出力は毎回初期化されるため、`execute unless data storage vdp_remake: frames[-1].output.success` で void を判定できます。

旧版の呼び出し規約を使う場合は `function_context` に `[{path:"example:hello"}]` を追加して `vdp_remake:execute_with_context/main` を呼び、追加した配列を削除します。仮想パックの再読込をフレームから呼ぶ場合は空のフレームを積み、`vdp_remake:v_reload/main` の `output.logs` を取得してから外します。

## 対応範囲

旧版の関数・関数タグの解析、マクロ、仮想関数呼び出し、予約実行を移植しています。ディレクトリ形式のパックが対象です。ZIP、非文字列の本文、関数以外のリソースは読み込みません。`filter`、`features`、`overlays` は未対応です。大規模なパックではサーバーのコマンド実行数上限に注意してください。

名前空間だけを取り込む場合は、依存パックとともに `vdp_remake:load` と `vdp_remake:tick` をそれぞれ実際のロード・ティック用関数タグに登録してください。
