#!/bin/sh
set -eu
cd "$(dirname "$0")/client"
PATH="$PATH:$HOME/.bun/bin"
mkdir -p build
bun build src/game.ts --target=browser --outfile=build/game.js
cp src/index.html src/*.js build/
for file in build/index.html build/*.js; do
  gzip -nc "$file" > "$file.gz"
done
