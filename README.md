# VirtualDatapackRemake

VirtualDatapackRemake のコードと文書は OpenAI の Codex が作成しました。[VirtualDatapack](https://github.com/daijirin-tea/VirtualDatapack) をもとに作成しています。同梱する mc_fs と nbt_util はそれぞれのプロジェクトです。

Minecraft Java Edition 26.4.1 用の仮想データパック実行環境です。初版は `mc26.4.1-v0.1.0` です。

このパックをワールドのデータパックとして有効にしてください。`nbt_util` と `mc_fs` の名前空間を同梱しています。ロードの1ティック後に、mc_fs 内の `datapacks/` を初期化して読み込みます。

同梱する [mc_fs](https://github.com/daijirin-tea/mc_fs) は `namespace-26.4.1` ブランチの `namespace-mc26.4.1-v0.1.0-r1`、[nbt_util](https://github.com/daijirin-tea/nbt_util) は `namespace-26.3` ブランチの `namespace-mc26.3-v1.0.0-r1` に対応します。各ライセンスは [mc_fs](data/mc_fs/LICENSE) と [nbt_util](data/nbt_util/LICENSE) を参照してください。

[配置例と実行方法](data/vdp_remake/README.md)

## コマンド実行数上限の推奨設定

仮想パックの解析には多数のコマンドを使います。初期値の 65,536 では再読込が途中で止まるため、**1,000,000 への引き上げを推奨します**。現在値がこれより高い場合は下げる必要はありません。

```mcfunction
/gamerule minecraft:max_command_sequence_length 1000000
/function vdp_remake:reload
```

この設定はワールド全体に適用されます。パックが自動で変更することはありません。上限を上げると、処理が長引いたときにサーバーの負荷が増える場合があります。再読込後はサーバーログで実行上限による中断がないか確認してください。

旧版 [VirtualDatapack](https://github.com/daijirin-tea/VirtualDatapack) の解析・実行処理を移植しています。[MIT ライセンス](LICENSE)
