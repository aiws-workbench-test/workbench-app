#!/bin/sh
set -eu
here=$(CDPATH= cd "$(dirname "$0")/.." && pwd)
format=${WORKBENCH_FORMAT:-cat}
interface=$(cat "$here/API_VERSION")
printf '# workbench-app %s\n' "$(cat "$here/VERSION")"
printf '# interface %s\n' "$interface"
$format < "$1"
