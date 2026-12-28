#!/bin/sh
set -eu
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir "$tmp/src"
cp src/export.sh "$tmp/src/"
cp VERSION API_VERSION samples/app.log "$tmp/"
mkdir "$tmp/caller"
cd "$tmp/caller"

[ "$(cat ../API_VERSION)" = 2 ]
for version in 2 17; do
  printf '%s\n' "$version" > ../API_VERSION
  WORKBENCH_FORMAT='tr a-z A-Z' sh "$PWD/../src/export.sh" ../app.log > actual
  {
    printf '# workbench-app %s\n# interface %s\n' "$(cat ../VERSION)" "$version"
    tr a-z A-Z < ../app.log
  } > expected
  diff -u expected actual
done
