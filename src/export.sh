#!/bin/sh
set -eu
here=$(cd "$(dirname "$0")/.." && pwd)
format=${WORKBENCH_FORMAT:-cat}
[ -s "$1" ] || exit 0
printf '# workbench-app %s\n' "$(cat "$here/VERSION")"
$format < "$1"
