#!/usr/bin/env bash
# 使用 PYTHONPATH + 父目录 docreader 符号链接，以模块方式启动 docreader（避免直接 python main.py 报 No module named 'docreader'）
set -e
DIR="$(cd "$(dirname "$0")" && pwd)"
PARENT="$(dirname "$DIR")"
# 使父目录下存在 docreader -> 当前目录，便于 import docreader
if [ ! -e "$PARENT/docreader" ]; then
  ln -sf "$(basename "$DIR")" "$PARENT/docreader"
fi
export PYTHONPATH="$PARENT"
exec "$DIR/.venv/bin/python" -m docreader.main "$@"
