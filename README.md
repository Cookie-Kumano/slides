# Cookie's Slides

Marp でのスライドの作成から公開までを一気にやれるリポジトリです。

## 成果物

- [自作 PC から Windows を追い出した話](https://cookie-kumano.github.io/slides/2602-osc-tkdlug/)
  - [東海道らぐライトニングトーク大会 (オープンソースカンファレンス2026 Tokyo/Spring)](https://tokaidolug.connpass.com/event/385471/)
    で発表した

## 使い方

### Dev Containers でスライドを作成する

- リポジトリを clone して Dev
  Containers で開くと、marp-vscode と prettier-vscode が有効になった状態で上がってくる
- `materials` 配下に `yyMM-イベント略称` とかでディレクトリを切り `index.md`
  を作成、ガツガツとスライドを書くだけ

Dockerfile があるので、自分でビルドしてコンテナを起動、その中でスライドを書くこともできる

### 用意しているコマンド

- `npm run themes:update`
  - リポジトリが依存している Marp テーマを所定のディレクトリに落としてくる
- `npm run build`
  - HTML と PDF を作成する
- `npm run build:html`
  - HTML のみ作成する
- `npm run build:pdf`
  - PDF のみ作成する
- `npm run preview`
  - サーバモードで起動する

### GitHub Workflows

main ブランチに混ざると GitHub Pages にデプロイされるだけ
