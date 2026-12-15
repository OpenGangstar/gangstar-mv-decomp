# ASpriteData::Module::Swap checkpoint (C6)

- Symbol: `_ZN11ASpriteData6Module4SwapEv`, retail 0x365599 (Thumb), 234 bytes. No calls.
- Source: `ASpriteDataModuleSwap.cpp` (attempt 5; same object as attempt 2).
- Flags: standard Miami Thumb set (`-O2 -march=armv5te -mthumb -fPIC -ffunction-sections
  -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
  -mtune=xscale -fno-strict-aliasing`), GCC 4.4.0.

Miami differs from WCH: non-image modules (`kind != 0`) byte-swap a 4-byte word at
+1 instead of the two shorts at +2/+4. The swap helper must be `*first ^= *last`
(WCH's `*first = *last ^ *first` loads the operands in the wrong order).

## Attempts (6/6, budget used)

1. WCH body plus packed union: compile error (packed field binding to `short&`).
2. Aligned struct, word swap through `ModuleWord*` at `&unknown1`: equal size 234;
   load-order diff in the swap helper only.
3. Helper `*first ^= *last`: every instruction matches retail; only the two cold
   blocks are in swapped order (retail: `unknown4` swap at +0x9a, `kind != 0` word
   swap at +0xbc; here the word swap is at +0x9a and `unknown4` at +0xc8). This
   changes four branch offsets.
4. `if (__builtin_expect(kind == 0, 1))`: `unknown4` swap moves inline; worse.
5. `switch (kind) { case 0: ...; default: ... }`: identical to attempt 3.
6. Inverted `if (__builtin_expect(kind != 0, 0))`: same as attempt 4.

## Next hypothesis

Only basic-block order of the two cold blocks differs. Try making the word swap
a separately inlined helper declared after `Module` (different inline order), or
an explicit `swapOnBigEndian<unsigned int>` on a packed `unsigned int` overlay,
which may change the CFG creation order that bb-reorder uses for cold traces.
