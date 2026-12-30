#!/bin/sh
# Writes the website to out/pages.
set -eu
cd "$(dirname "$0")/.."
rm -rf out/pages
blood build . --release -o out/home
./out/home
cp -R assets/pictures out/pages/pictures
chmod -R a+rX out/pages
