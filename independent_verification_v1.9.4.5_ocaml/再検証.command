#!/bin/sh
set -eu
cd "$(dirname "$0")"
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
export PYTHONDONTWRITEBYTECODE=1
if ! command -v ocamlopt >/dev/null || ! command -v python3 >/dev/null; then
    echo "OCaml の ocamlopt と Python 3 が必要です。" >&2
    exit 1
fi
dest=$(mktemp -d "$PWD/new-run.XXXXXX")
printf '出力先  %s\n' "$dest"
python3 src/verify.py all --rebuild -o "$dest"
python3 src/safeguards.py > "$dest/safeguards.json"
python3 src/mutations.py > "$dest/mutations.json"
if [ "$#" = 1 ] && [ "$1" = "--extended" ]; then
    printf '別のプロセスで逆順の要求を検査します。\n'
    python3 src/recheck.py ../interpreter_v1.9.4.5 "$dest" > "$dest/recheck.json" 2> "$dest/recheck.log"
    printf 'メモリ上で名前を置き換え、再度検査します。\n'
    python3 src/renamed.py ../interpreter_v1.9.4.5 "$dest" > "$dest/renamed.json" 2> "$dest/renamed.log"
    python3 src/alternate.py ../interpreter_v1.9.4.5 "$dest" > "$dest/alternate.json"
    printf '行列の例と第35章の定理を用いた検査を行います。\n'
    python3 src/examples.py > "$dest/matrices.json"
fi
printf '全モジュールと追加検査が完了しました。\n結果  %s\n' "$dest"

