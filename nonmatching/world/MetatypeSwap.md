# GetMetatype(int) (`_Z11GetMetatypei`, 0x32beec, 72 B)

- Source: `MetatypeSwap.cpp` (this directory, attempt 3 form).
- Flags: usual Thumb flags plus `-fno-rtti`, `verification_mode: miami_got_generic_v1`.
- GOT: gPhonePerf (slot 0x674edc, bool at +40) and gMetatypeSwaps (slot
  0x6753b0, 14 {from, to} int pairs).

## Result

The semantics match, but retail peels the first loop iteration. It compares
`gMetatypeSwaps[0]` before the loop, then runs `ptr += 8; i = 1`, and only then
enters the rotated loop. That makes it 72 B.

## Attempts

1. `for (i = 0; i < 14; ++i) if (from == m) return to;`: 64 B, plain rotated
   loop.
2. `while (from != m) { if (++i == 14) return m; }`: 64 B, same shape.
3. `for (i = 0; i < 14 && from != m; ++i);` with a post-check: 68 B, an extra
   `cmp i, #14` on the found path.

## Next hypothesis

The peeled first compare matches the known retail loop-header-copy pattern
(see DropAllInOne, TrailMgr::AllocTrail). Try a do-while whose first
iteration is written out by hand, or a pointer-walk loop with an index kept
for the found path.
