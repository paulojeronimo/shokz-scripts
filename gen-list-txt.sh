#!/usr/bin/env bash
set -eou pipefail
cd $(dirname $0)

source ./common.sh

echo Generating \"$list_txt\"...
find . -type f -name '*.mp3' -print0 | xargs -0 -I '{}' echo '{}' | sort >$list_txt
