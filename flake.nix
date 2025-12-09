{
  description = "AtCoder C++ & Python Development Environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };

        # --- Python環境 (ライブラリのみ) ---
        pythonPackages = pkgs.python311.withPackages (ps: with ps; [
          # 必須/便利ライブラリ
          numpy
          scipy
          networkx
          scikit-learn
          sortedcontainers
          more-itertools
          bitarray
          numba

          # ツール類 (Python製)
          online-judge-tools
          selenium
        ]);

      in
      {
        devShells.default = pkgs.mkShell {
          buildInputs = [
            # --- Python環境 ---
            pythonPackages

            # --- C++ & システムツール (ここに入れるのが正解！) ---
            pkgs.gcc          # コンパイラ
            pkgs.gdb          # デバッガ
            pkgs.clang-tools  # エディタ用 (LSP/Formatter)

            # --- CLIツール ---
            pkgs.nodejs       # acc用

            # --- Python用エディタツール ---
            pkgs.pyright
            pkgs.ruff
            pkgs.black
          ];

          shellHook = ''
            export LANG=C.UTF-8

            # --- atcoder-cli (acc) 設定 ---
            mkdir -p .npm-global
            export NPM_CONFIG_PREFIX=$PWD/.npm-global
            export PATH=$NPM_CONFIG_PREFIX/bin:$PATH

            if ! command -v acc &> /dev/null; then
              echo "⚠️  atcoder-cli not found. Installing via npm..."
              npm install -g atcoder-cli
            fi

            echo "========================================"
            echo "Environment Loaded"
            echo "Python: $(python --version)"
            echo "GCC:    $(g++ --version | head -n 1)"
            echo "GDB:    $(gdb --version | head -n 1)"
            echo "========================================"
          '';
        };
      }
    );
}
