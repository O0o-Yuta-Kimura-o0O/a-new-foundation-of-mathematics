#!/bin/sh
# Compile only the sources listed below. No objects from earlier builds
# are linked, and a failed build never replaces a working executable.
set -eu
cd "$(dirname "$0")"
python3 - <<'PY'
from pathlib import Path
import shutil, subprocess, tempfile
src = Path.cwd()
units = ('syntax normal kernel context infer ring seek proof program observe main').split()
files = [u+'.ml' for u in units]
with tempfile.TemporaryDirectory(dir=src, prefix='.compiling-') as tmp:
    for name in files:
        shutil.copyfile(src/name, Path(tmp)/name)
    subprocess.run(['ocamlopt','-g','-w','+A-4-40-41-42-44-45-48-70',
                    '-I','+str','str.cmxa',*files,'-o','checker'],cwd=tmp,check=True)
    (Path(tmp)/'checker').replace(src/'checker')
PY
