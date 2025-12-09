# AtCoder Development Environment with Nix Flakes

C++ と Python を使用した競技プログラミング (AtCoder) のための、Nix Flakes を利用した再現可能な開発環境です。

## ✨ 特徴

- **再現可能な開発環境**: `flake.nix` により、誰でも同じバージョンのツールやライブラリを簡単にセットアップできます。
- **C++ & Python 対応**: GCC (C++20), Python3.11 と、競技プログラミングでよく使われるライブラリ (`numpy`, `scipy`, `networkx` など) が含まれています。
- **便利なツール群**:
  - `online-judge-tools`: テストケースのダウンロードとテストの実行を自動化します。
  - `atcoder-cli`: コンテストのテンプレート生成などをサポートします。
  - `gdb`: C++ のデバッグに使用します。
  - `clang-tools`, `pyright`, `ruff`, `black`: VSCode での快適なコーディングを支援する LSP やフォーマッタです。
- **VSCode との連携**: ビルド、テスト、デバッグを行うためのタスク (`.vscode/tasks.json`) とデバッグ構成 (`.vscode/launch.json`) がプリセットされています。

## 🛠️ 必要なもの

1.  **Nix**: Nix package manager をインストールし、Flakes を有効にしてください。

    ```sh
    # Nixのインストール後、設定ファイルに以下を追記
    # /etc/nix/nix.conf or ~/.config/nix/nix.conf
    experimental-features = nix-command flakes
    ```

2.  **direnv** (推奨): `nix develop` を自動で実行するために `direnv` の導入を推奨します。

    ```sh
    # direnvをインストール後、シェルの設定ファイル (.bashrc, .zshrc など) に以下を追記
    eval "$(direnv hook bash)" # bashの場合
    ```

## 🚀 使い方

1.  **リポジトリをクローンする**

2.  **開発環境に入る**

    `direnv` を設定している場合、リポジトリのディレクトリに移動するだけで自動的に環境が構築されます。

    ```sh
    cd atcoder-workspace
    direnv allow
    ```

    `direnv` を使わない場合は、手動で `nix develop` を実行してください。

    ```sh
    nix develop
    ```
    初回起動時、`atcoder-cli` が npm 経由でローカルにインストールされます。

3.  **VSCode でコーディングする**

    - **C++**:
      - ビルド: `Ctrl+Shift+B` を押し、`C/C++: g++ build active file` を選択します。
      - テスト: `F5` (またはテスト実行のショートカット) を押し、`AtCoder: Test C++` を実行します。`oj` が `tests/` ディレクトリにテストケースをダウンロードし、実行します。
      - デバッグ: `F5` (またはデバッグ開始のショートカット) を押し、`(gdb) Launch` を実行します。
    - **Python**:
      - テスト: `Ctrl+Shift+B` から `AtCoder: Test Python` を選択して実行します。
      - デバッグ: `F5` (またはデバッグ開始のショートカット) を押し、`Python Debugger: Current File` を実行します。
