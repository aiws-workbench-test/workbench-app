#!/bin/sh
set -eu
here=$(CDPATH= cd "$(dirname "$0")/.." && pwd)
format=${WORKBENCH_FORMAT:-cat}
interface=$(cat "$here/API_VERSION")
last=
if [ "${1:-}" = --last ]; then last=$2; shift; fi
printf '# workbench-app %s\n# interface %s\n' "$(cat "$here/VERSION")" "$interface"
if [ -n "$last" ]; then tail -n "$last" "$1" | $format; else $format < "$1"; fi
