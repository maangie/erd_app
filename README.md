# erd_app

## 動作環境
- ruby 4.0.10
- rails 8.1.4.1
- [Graphviz](https://graphviz.org/) (ER 図の出力に使う。macOS なら `brew install graphviz`)

## 使い方
```bash
% git clone git@github.com:maangie/erd_app.git
% cd erd_app
% bin/setup --skip-server
% bin/rails erd
% open erd.pdf
```

## テスト
```bash
% bin/rails test
% bundle exec guard  # ファイルの変更を監視してテストを自動で実行する
```

カバレッジは `coverage/index.html` に出力される。
