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

4. (r5) Inside tu-spawn-point, `for` with `break` after storing the result: 60 against 68
   (last instruction offsets), 6 diff lines, only the peeled iteration is missing.
5. (r5) `while (i < 14 && from != m) ++i; if (i < 14) m = to;`: 64, 8 lines, a second bound
   test on the found path.

## Next hypothesis

Retail's shape is header copying (`i < 14` and the first compare) followed by threading of
the second bound test. Here VRP threads the constant first bound test before the `ch` pass, so
the loop already looks like a do-while and is not copied. A form whose first bound test VRP
cannot fold, but a later pass can, should give retail's code. One attempt is left.
