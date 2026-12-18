#!/bin/zsh
cd "${0:A:h}/../../.." || exit 1
make render && open "$PWD/index.html"
