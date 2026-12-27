# Changes

## 0.1.0

The first release.

- **The checker**: ST and SFC against IEC 61131-3 Ed.3 - declarations,
  types, statements, classes, interfaces, namespaces and CONFIGURATION -
  with every diagnostic explained (`iecf explain E0006`).
- **The C generator** (`iecf build`): portable C99, with a symbol table and
  a runtime header. An overflow wraps and is flagged; a division by zero
  faults.
- **Extensions** beyond Ed.3, off unless named, for code written for CODESYS
  and TwinCAT (`--extension codesys` for those it uses).
- **Compared with matiec** on every test program matiec compiles, under gcc
  and zig cc.

Not in it: Ed.4's additions, IL, and the constructs E0009 names.
