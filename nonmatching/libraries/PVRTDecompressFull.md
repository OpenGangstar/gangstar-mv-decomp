# PVRTDecompress.cpp: TwiddleUV and PVRTCDecompress - nonmatching

Source: `PVRTDecompressFull.cpp`, the whole TU after the gangstar-wch source.
The other three functions are exact in `tu-pvrt-decompress`. Flags: those of
that unit (no `-fdata-sections`).

| Function | Retail | Ours |
| --- | ---: | ---: |
| `TwiddleUV` 0x4c4844 | 70 | 74 |
| `PVRTCDecompress` 0x4c488c | 1224 | 1232 |

- `TwiddleUV` without `noinline` is inlined four times, and PVRTCDecompress
  grows to 1564 B. Retail calls it, so the retail body is probably a little
  larger to the inliner than this one.
- `TwiddleUV` differs in the tail only: retail shifts the maximum in r0, ours
  copies it twice. Retail also sets the result to 0 after the other three
  counters. Earlier variants are in `PVRTDecompressTwiddleUV.md`.
- `PVRTCDecompress` has the frame 8 bytes larger, and most stack slots move
  with it. Two forms were tried in all (this one and a separate one earlier).

## Attempt count: 4 (limit 6)

PVRTCDecompress: one form is in the ledger, two are in this note (with and without noinline).
The fourth uses `-finline-limit=72` without noinline and gives 1572 of 1224 bytes, because
TwiddleUV is still inlined. Two attempts are left. The function also needs TwiddleUV, which is
unmatched and at its limit.
