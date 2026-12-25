# SoundManager::_getReadySound (0x36f2cc, 276 bytes): research history

## Update 2026-12-25: matched (attempt 17, 1 attempt in this visit, r31-w3)

`round29.patch` with one change: `ready` is set by an if/else chain with one assignment per case, not by
`!sound || sound->finished`. The exact source is in `src/game/audio/SoundManager.cpp`, unit `tu-sound-manager`.

Why it works. The scratch registers fit a rotation over r0, r2, r3 and r7 if the *first* block of the creation path (the call of `GetVoxEngine` and the first
handle) is the last block at reload and the rest of the creation path stays before the loop latch. So this first block had to be the copy that
jump threading makes at the end of the function. When all incoming edges of a tested block are threaded, the target of its first incoming edge
keeps the original block and every other target gets a copy at the end. With `||` the block after the loop had the "no sound" edge first; the
if/else chain changes the order of the predecessors and puts the "finished" edge first, so the creation path is copied. Nothing else changes.

`getPlaylistName` moved in front of `_getDataHandle`: the path of the file must be compiled into the literal pool before the playlist
names. The path is a literal now, and the pool is one block of 100 bytes at 0x5c53cc.

The older text below is kept as it was. The files it names were removed; they are in Git history.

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

## Round 29 (r29-w8): six attempts (attempts so far: 13), 276 of 276 bytes

`round29.patch` holds the best form (it also contains the literal path, like `round22.patch`; it was rebased when
`getPlaylistIndexFromString` was matched, with the same bytes for this function). Layout, frame, loop, register assignment and every call are retail's. Only the scratch registers of three
instructions groups differ, all in the creation path:

| Offset | Retail | Ours |
|---|---|---|
| +0x92, address of the first handle | `add r2, sp, #56` and `adds r0, r2, #0` | `add r0, sp, #56` (one instruction less) |
| +0xb2, address of the handle copy | `add r2, sp, #16` | `add r3, sp, #16` |
| +0xec, GOT base for the path string | `ldr r0, [sp, #4]` | `ldr r2, [sp, #4]` (with the order of the next three instructions) |

Forms compiled:

| Form | Size | Result |
|---|---|---|
| `do`/`while (++attempt < 4)`, ready path inside the loop | 272 | channel carried across iterations as in retail; `Stop` out of line |
| the same with `continue` for a busy slot, second null test with the creation first | 284 | retail block order; attempt counter in a stack slot |
| `break`, then `if (attempt == 4) return -1;` | 292 | the count test after the loop stays |
| `if (sound) { if (!finished) continue; Stop } else { create }` in the loop | 284 | retail block order; counter in a stack slot |
| `const bool ready = !sound || sound->finished; if (ready) {...}` in the loop | 276 | retail but for r8 and sl exchanged and the scratch registers |
| the same as `for` loop with `goto found` and the ready path after the loop | 276 | only the scratch registers above |

Confirmed causes:

- The load of the channel moves to the loop entry only if the latch edge has a frequency above 0. With the `for` loop of round 22 the loop header
  is copied, and the heuristic for the negative return value gives the latch 4%, so the remaining probability of the latch edge is
  rounded to 0 and partial redundancy elimination does not treat the edge as worth optimizing.
- The local `const bool` makes the test a PHI. It takes the loop-exit prediction (4.5%), so the loop is frequent and the entry is rare,
  while the test of `finished` stays at 50%. This gives the order `Stop`, return, latch, creation, and the registers r1, r2 and ip in the loop.
- `id` gets r8 and `id * 16` gets sl only if the entry has at least 28.4% of the loop frequency. The `do` loop gives 28.38%, the
  `for` loop 29.5%.

What is left: reload hands out the scratch registers in rotation (r0, r2, r3, r7), in the order of the blocks before block reordering.
Ours starts the creation path after r7 and gets r0, r2, r3, r0. Retail has r2, r0, r2, r0 in program order. r2 for the first one is what the rotation gives
if the loop latch comes before the creation path at that point; in ours the latch block follows it. Look for a source order that
puts the latch first, for example the creation code in a branch that is laid out after the loop. The second value (r0) is not
explained by this alone.

## Round 30 (r30-w8): three attempts (attempts so far: 16), round29.patch still the best form

`round29.patch` was rebased on the unit that now holds `playEx`; same bytes for this function (276 of 276, 76 at other offsets than retail's because of the
shifted instructions). All forms below have 276 bytes.

| Form | Differing bytes | Result |
|---|---|---|
| `goto found` in a `do`/`while (++attempt != 4)` loop | 80 | `id` and `id * 16` exchanged as in the other `do` form, same scratch registers |
| `for` loop with `const bool busy = sound && !sound->finished; if (!busy) goto found;` | 118 | the latch now lies before the creation path at reload, but also before `Stop` in the final layout |
| the same, `Stop` and its return in the loop, the creation after it | 118 | same bytes |

- Why the latch moved behind the creation path in the older forms: vrp1 threads the jumps through the test of the flag. The block keeps its place only for the
  path of its *first* predecessor, the other path gets a copy at the end of the function. With `ready` the first predecessor is the ready path, with
  `busy` it is the busy one. This controls block order in other loops with a stored condition too.
- The proposal of round 29 (latch before the creation path) is **wrong**: the scratch registers of the creation path did not change, and in the latch
  r0 and r7 were exchanged against retail.
- Reload takes the scratch registers in rotation from the set {r0, r2, r3, r7}. Retail's sequence is r2 (first handle), r0 (path), r2 (handle copy), r0
  (file manager), then r7 and r0 in the latch. That is a rotation over r0, r2 and r7 without r3, with the latch *after* the creation path as in
  `round29.patch`. In ours r3 is in the set because the two handle addresses (insns 60 and 96) and the path take it as their first choice.
- So look for a form in which the two handle addresses need no reload, for example because each is first computed into a temporary (r2) and then copied into r9
  and fp, or in which r3 is occupied there.
