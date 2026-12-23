# FileManager constructors absorbed into tu-file-manager (nonmatching)

This attempt retires the bespoke profile unit `file-manager-constructors` into
the `miami_tu_v1` unit `tu-file-manager`. It needs got-tools v3.7.7 guarded-profile
retirement. It earns zero match credit.

- Symbols: `_ZN11FileManagerC1Eb` (0x281cbd, 328 bytes) and `_ZN11FileManagerC2Eb`
  (0x281e65, 328 bytes). They join the 22 functions `tu-file-manager` already selects.
- Source: `FileManager.cpp` here is the committed
  `src/game/persistence/FileManager.cpp` with these additions:
  - the Stream, BufferStream and DataStream declarations;
  - `Structs::FileEntry::Read`;
  - `operator new[]`;
  - the constructor from `src/game/persistence/FileManagerConstructors.cpp`.
  The default ResourceState constructor loop is written out by hand.
- Config changes tried in `config/android-arm.json`, unit `tu-file-manager`:
  - add the two constructor symbols;
  - append `-fstack-protector` to the flags (the 0x420-byte BufferStream is on the stack);
  - merge the profile's external_functions and external_globals, without the
    `_ZN11FileManagerC1Eb` self-binding.
  The profile unit, its objdiff entry, its tu-legacy-units line and its
  tu-profile-units line are removed.
- Reproduce with `python ../../tools/tryunit.py . tu-file-manager --measure`.

## Results (got-tools v3.7.7)

With `-fsigned-char -fno-ivopts -fstack-protector` and the source here:
- All 22 existing functions have no non-relocation diffs.
- Both constructors are 328 bytes (equal to retail) with exactly 1 non-relocation
  byte difference at +0xea.
  - Here: `cmp r4, r1` (count, counter).
  - Retail: `cmp r1, r4` (counter, count).
  This is the exit test of the ResourceState initialisation loop. The tree
  optimiser canonicalises the operand order (`count != built`). None of these
  helped:
  - `i != count` or `count != i`;
  - unsigned counter or unsigned count;
  - `(i ^ count) != 0`;
  - `count - i != 0`;
  - a counter declared at function scope;
  - `for` in place of `do`/`while`;
  - comparing with `(unsigned)count`.

With GCC's own `new ResourceState[count]` loop (a ResourceState constructor) under
`-fno-ivopts`, the constructors differ from +0xd4. The array-new loop counts down
(`subs r4, #1; bcc`), but retail has the ivopts shape: an up-counter compared
with count.

## The -fno-ivopts conflict

Without `-fno-ivopts` (default ivopts), both constructors measure clean, even with
the written-out loop. Three scans then mismatch:
- `_ZN11FileManager17_GetIdFromDvdNameEPKc`: 12 non-relocation bytes.
- `_ZN11FileManager21_GetFirstIdFromPrefixEPKc`: 88 bytes against 92.
- `_ZN11FileManager6_GetIdEPKc`: 72 bytes against 74.

In all three, ivopts strength-reduces `entries[i]` to a pointer increment
(`adds r5, #8`). Retail re-indexes on every iteration (`lsls r3, r4, #3`;
`ldr r0, [r3, r6]`).

Retail built the whole TU with one flag set. So either the scans or the
constructor loop have a source shape not found yet.

## Next hypotheses

1. Keep default ivopts and find a scan shape whose address use ivopts does not
   rewrite. That would also let the `file-manager-names` residual join the TU.
2. Keep `-fno-ivopts` and find a loop-exit form that keeps the counter as the
   first compare operand through to RTL.
