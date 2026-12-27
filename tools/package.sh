#!/bin/sh
# The compiler as a release has it: built for a target, run once on a
# program, and packed with its licences.
#   tools/package.sh x86_64-unknown-linux-musl dist
set -e
target=${1:?usage: tools/package.sh <target> <folder>}
out=$(mkdir -p "${2:?usage: tools/package.sh <target> <folder>}" && cd "$2" && pwd)
cd "$(dirname "$0")/.."
version=$(sed -n 's/^version = "\(.*\)"$/\1/p' Cargo.toml)

# No folder of the building machine in the file.
RUSTFLAGS="--remap-path-prefix=$PWD=/iecf --remap-path-prefix=$(rustc --print sysroot)=/rustc" \
  cargo build --locked --release --target "$target" -p iecf-cli

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
name=iecf-$version-${target%%-*}-linux
mkdir "$work/$name"
cp "target/$target/release/iecf" README.md CHANGELOG.md LICENSE-APACHE LICENSE-MIT "$work/$name/"
strip "$work/$name/iecf"
"$work/$name/iecf" --version
"$work/$name/iecf" --version | grep -q "^iecf $version+[0-9a-f]*$"
"$work/$name/iecf" build -o "$work/c" harness/cases/methods.st
[ -s "$work/c/iecf.h" ]
tar czf "$out/$name.tar.gz" -C "$work" "$name"
ls -l "$out/$name.tar.gz"
