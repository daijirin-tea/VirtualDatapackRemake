# VirtualDatapackRemake

Minecraft Java Edition 26.4.1 用の仮想データパック実行環境です。初版は `mc26.4.1-v0.1.0` です。

`nbt_util`、`mc_fs`、このパックをワールドのデータパックとして有効にしてください。ロードの1ティック後に、mc_fs 内の `datapacks/` を初期化して読み込みます。

[配置例と実行方法](data/vdp_remake/README.md)

## コマンド実行数上限の推奨設定

仮想パックの解析には多数のコマンドを使います。初期値の 65,536 では再読込が途中で止まるため、**1,000,000 への引き上げを推奨します**。現在値がこれより高い場合は下げる必要はありません。

```mcfunction
/gamerule minecraft:max_command_sequence_length 1000000
/function vdp_remake:reload
```

この設定はワールド全体に適用されます。パックが自動で変更することはありません。上限を上げると、処理が長引いたときにサーバーの負荷が増える場合があります。再読込後はサーバーログで実行上限による中断がないか確認してください。

旧版 [VirtualDatapack](https://github.com/daijirin-tea/VirtualDatapack) の解析・実行処理を移植しています。[MIT ライセンス](LICENSE)
