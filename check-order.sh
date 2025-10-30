#!/usr/bin/env bash
set -eou pipefail
cd $(dirname $0)

source ./common.sh

find . -type f -name '*.mp3' -printf '%T@ %p\n' | sort -nr | cut -d' ' -f2-
