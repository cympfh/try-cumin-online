# Try Cumin Online 🌿

This `cumin` works as wasm in your browser.

Check [cympfh.cc/try-cumin-online](https://cympfh.cc/try-cumin-online/).

### memo for @cympfh

#### ビルド・アップデート方法

`$GIT_ROOT/cumin` に cympfh/cumin があり,
`$GIT_ROOT/try-cumin-online` にこれがあるとする.
[wasm-pack](https://wasm-bindgen.github.io/wasm-pack/installer/) が必要.
後者をカレントディレクトリにして,

```bash
$ npm install
$ make build  # ../cumin をターゲットにした wasm ビルドを含む
```

を実行. バージョン表示は `../cumin/Cargo.toml` から取る.
`make serve` で動作確認.
