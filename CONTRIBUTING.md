# Contributing to iecf

## Every change is documented, in the same commit

Every addition to iecf and every fix is documented where its reader will
look, in the commit that makes it - never later, never only in the
commit message:

- **The book** (`docs/`, published at
  <https://wasmplc.github.io/iecf/>): the page that describes what
  changed. What a program gives - the behaviour reference
  (`docs/behaviour/`), with a checked example where it shows a value; a
  diagnostic - its page in `docs/errors/` and its line in
  `docs/SUMMARY.md`; an extension - `docs/extensions.md`; the C or the
  runtime header - `docs/c-output.md`; a choice Ed.3 leaves open -
  `docs/dependencies.md`; a test program - `harness/README.md`'s list of
  cases; a measurement - `docs/testing/performance.md`. A fix that
  changes what a page says corrects the page.
- **The README**, when the change alters what iecf is, does or can be
  used for: its state, its numbers (the harness's count of programs,
  the performance figures), its commands.
- **The introduction** (`docs/introduction.md`, the book's first page),
  when it changes what iecf covers.

A summary page goes stale quietly - a count, "not yet", a size - so a
change that moves one of its facts updates it too. The book is built by
CI (`book.yml`) and its examples are run (`iecf-harness book`); a page
that names a commit or a number names the current one.

## Before a commit

What CI runs (`.github/workflows/ci.yml`): `cargo fmt --check`,
`tools/check-docs.sh`, `cargo clippy --all-targets -- -D warnings`,
`cargo test`, and the harness (`harness/README.md`: iecf's C on its
programs, beside matiec's where matiec compiles them, under several C
compilers and standards). A fix comes with a test that fails without it.

## Two builds that must be one

`cargo build --release` makes the compiler. The checker a browser runs is
built from `iecf-driver` by
[wasmplc-toolchain](https://github.com/wasmplc/wasmplc-toolchain). Both
report `<version>+<commit>` (`crates/iecf-driver/build.rs`), so a platform
that uses both can refuse two that differ. CI builds `iecf-driver` for
WebAssembly: a change it cannot run (files, threads) fails here first.

## A release

1. The version in `Cargo.toml` and `docs/compliance.md`, and its section in
   `CHANGELOG.md`, in one commit on `main`.
2. A tag of that commit, `v<version>`, pushed. `release.yml` waits for CI on
   the commit, builds the compiler for Linux on x86_64 and ARM64, and
   publishes both with their checksums and the changelog's section.
