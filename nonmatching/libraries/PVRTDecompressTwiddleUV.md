# TwiddleUV (_ZL9TwiddleUVmmmm, 0x4c4844, 70 B), nonmatching

Source: `PVRTDecompressTwiddleUV.cpp`. This would be a plain unit: there
are no GOT references, and the function is a file-local static marked used.

Best result, from a local opcode diff only (the harness was not run):
38 instructions against retail's 35, with a 13-line diff. The loop and
the initial dimension select match. The tail differs:
- retail computes `2 * shiftCount` into r3 and shifts `maxValue` in r0
  directly;
- our build shifts in r3 and needs two extra moves;
- in the zero-iteration path, retail zeroes r3, where ours zeroes r0.

Variants that did not help:
- a combined return expression;
- `(max >> s) << 2s` written inline;
- reversed `|` operands;
- a precomputed `2 * shiftCount`;
- an unsigned shift counter (worse);
- reordered or C89-style declarations;
- `unsigned int` locals.

## Attempt count: 8 (limit 6)

The base form and seven variants are described above.
