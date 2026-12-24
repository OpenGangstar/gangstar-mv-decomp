# SoundManager::_getReadySound (0x36f2cc, 276 B)

Symbol: `_ZN12SoundManager14_getReadySoundEi`. Status: nonmatching after 6 attempts (got-tools-v3.1, GCC 4.4.0, standard Miami GOT flags).

Miami rewrites this function; WCH `SoundManager.cpp:717` is only a loose reference. The semantics are verified from retail:
- Up to 4 attempts rotate `soundEntries[id].channel` (entry stride 56, +4) through 0..3.
- A missing slot is filled from the free stack (`+36` count, `+40` array) or by `new CSound` (128 B, `SoundManager.cpp`:8675). It is initialised from `_getDataHandle(id, false)` and `FileManager::_GetDvdName(id)`.
- A slot whose byte +89 is set gets `Stop(0)` (vtable +12).

Best result: `SoundManagerGetReadySound.cpp`, 272/276 B with 193 non-relocation byte differences.

What made a difference: writing the increment as a separate statement, not `++x > 3`. That reproduces retail's reload of `soundEntries` after each store.

Remaining differences:
- Register assignment of the loop invariants. Retail keeps 592 in r1, the entry offset in r2 and the counter in ip; GCC uses ip, r1 and r2.
- Retail puts the Stop/return path inline and the `-1` exit out of line.
- Retail materialises the handle address in r2 before copying it to r0/r9.

These produced byte-identical output to each other:
- A `for` loop.
- A `do`/`while` loop.
- WCH's goto structure.
- An if/else on the slot.
- An in-loop `-1` return.

## Round 21 (r21-d21): cause found, proposal written

- With the unit flags the saved form has 328 bytes, because the char array in its own `DataHandle` view triggers the stack
  guard. The `vox::DataHandle` of the unit has no such array.
- The `finished` test leaves the loop, so GCC predicts it at 3% (loop exit). Retail's layout needs at least 50%. A
  `continue` for a slot that is still playing turns that prediction off and gives 50%.
- With the resulting frequencies the block reordering simulator gives retail's order exactly, and the attempt counter becomes
  the cheapest of the three loop registers, which puts it in ip as in retail.

Full text: round 21 proposal for 0x36f2cc, confidence medium to high for the layout and medium for the whole function. No new form was compiled in this round; the attempt count is unchanged.

## Round 22: the approved extra attempt (attempts so far: 7): miss, 280 of 276 bytes

The user approved one compile of the round 21 text. `round22.patch` is that text applied to `src/game/audio/SoundManager.cpp`, together
with `getPlaylistIndexFromString`; both were compiled once in the same build with the flags of `tu-sound-manager`. The other
73 compared functions of the unit did not change. 209 bytes differ outside relocated fields, from +0x0c on.

Confirmed:
- The order of the main path is retail's: loop, `Stop`, return, latch, `return -1`, then the creation path. The `continue` is right.
- The `finished` value is tested, the free list and `new CSound` follow in retail's order, and the calls are the same.

Remaining differences:
- The reset of `channel` to 0 is out of line (`bgt` to +0x74, after the return). Retail keeps it in line with `ble` over it.
- Registers of the loop: retail has 592 in r1, the entry offset in r2, `this` in r5, the channel in r4 and the counter in ip. Ours has
  592 in r3, the offset in r2, `this` in r4, the channel in r7 and the counter in fp.
- Frame of 92 bytes against 100. Retail keeps the GOT base in a stack slot and the first handle's address in r9; ours keeps the GOT
  base in r5 and that address in a slot.

The path string is a literal in this form. With it, the constructor also has to use the literal instead of `kSourcePath`, and stays
exact at object level. The pool was not checked by the linker.

## Round 24 (r24-d4, no new attempt; attempts so far: 7)

`round22.patch` was rebuilt unchanged: 280 bytes, 209 differ.

- Retail reads the channel once before the loop (`ldr r4,[r3,#4]`) and carries it and the entry address from one iteration to the next; the
  loop starts with `adds r4,#1`. Ours reads both again at the start of each iteration. This was not listed before. It looks like
  partial redundancy elimination moving the load to the loop entry; why ours does not do it is not known.
- The round 21 prediction for the `finished` test was wrong. In ours it goes on with the loop in 4% of the cases, not 50%, and the slot test
  has 97%. The latch then has frequency 310 and the creation path 240, and the register costs follow from that.

The causes in the source were not found. No proposal.

Free recheck 2026-12-25 (not counted), `SoundManager::_getReadySound` (0x36f2cc): `SoundManagerGetReadySound.cpp` in today's `tu-sound-manager`: 272/276, 193 differing bytes.
