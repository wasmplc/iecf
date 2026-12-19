# Handoff - iecf (2026-12-01)

For whoever continues this repository with the repository and nothing
else. iecf is the IEC 61131-3 compiler the first user builds with: ST and SFC
checked against Ed.3 and written as portable C, with a symbol table and
explained diagnostics. `README.md` is what it is and can do;
`CONTRIBUTING.md` is how a change is made; the book (`docs/`) is the
reference.

## Getting it, and how work is done here

    git clone https://github.com/wasmplc/iecf && cd iecf
    cargo build --release
    rustup target add wasm32-unknown-unknown       # for the browser's checker

It stands alone: nothing else is needed to build or test it. The first user's
own repositories reach it through their umbrella's `west.yml`, whose
`toolchain` group pins the commit the first user was last tested with and puts
a checkout in `tools/iecf`.

- **Every change is documented in the commit that makes it**: the book
  page that describes what changed, `README.md` when it changes what
  iecf is or does (CONTRIBUTING.md has where each kind of change goes).
- **Before a commit, what CI runs** (`.github/workflows/ci.yml`):
  `cargo fmt --check`, `tools/check-docs.sh`, `cargo clippy --all-targets
  -- -D warnings`, `cargo test`, the browser module's build, and the
  harness (`harness/README.md`: iecf's C on its programs, beside matiec's
  where matiec compiles them, under several C compilers and standards).
- A fix comes with a test that fails without it.
- Commit and push only when asked. This repository's remote is
  **`origin`** (`wasmplc/iecf`); it has no release tags yet.
- `.github/workflows/` is not to be changed without florin saying so.

## Where it stands

`main` is `352910c`, pushed - the commit the first user's 1.0.3 was checked
with, and the one its umbrella pins. The last work (2026-11-30): a value
its type does not hold is reported without needing a CONFIGURATION and
in each program, and code generation goes on past a program that
failed; mutated programs are answered (no panic) and a large project
takes time in proportion; a declaration missing its `;` does not take
the next one with it; an array variable is at most 2 GiB.

**Two builds, and they must be one.** `cargo build --release` makes the
compiler, `target/release/iecf`. The checker the first user's server hands
to the browser is built from `iecf-driver` by the
[wasmplc-browser-toolchain](https://github.com/wasmplc/wasmplc-browser-toolchain) repository (since
2026-12-19; `crates/iecf-wasm` before), from an iecf checkout at the commit
it pins. Both report `<version>+<commit>` (`iecf --version`, the checker's
`iecf_version` and its `checker.identity` section;
`crates/iecf-driver/build.rs` stamps it), and the first user's Workbench
refuses a checker of another build than the server's compiler and says so.
CI builds `iecf-driver` for wasm32, so a change that WebAssembly cannot
run (files, threads) fails here and not later in the checkers.

## Open

- **Ed.4** (2025): its additions are not in yet (`docs/compliance.md`).
- **What the C generator does not compile yet** is diagnostic E0009
  (`docs/errors/E0009.md`).
- **A typed intermediate form** between the checker and the C
  generator, raised in a review as a large refactor; not started, and
  not to be started without a reason a test can show.
