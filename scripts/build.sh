#!/bin/sh
# Writes the website to out/pages.
set -eu
cd "$(dirname "$0")/.."
rm -rf out/pages
blood build . --release -o out/home
./out/home
cp -R assets/pictures out/pages/pictures
# Names the version of the pictures in their addresses, so that a browser does not show an old one that it kept.
id=$(cat assets/pictures/* | shasum -a 256 | cut -c1-10)
for file in out/pages/*.html; do
  sed -E "s/(pictures\/[a-z-]+\.jpg)\"/\1?v=$id\"/g" "$file" > out/new && mv out/new "$file"
done
chmod -R a+rX out/pages
