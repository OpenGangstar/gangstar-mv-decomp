# CStreamTextureManager::GetFreeTexture (0x2e1834, 316 B), nonmatching

Source: `StreamTextureManagerGetFreeTexture.cpp`. This would be a GOT
unit. The harness was not run.

Local opcode diff: 143 against 141 instructions, about 80 lines. Two
problems remain:

1. **Block placement in the inlined vector overflow path.** Retail keeps
   both conditional blocks inline, as fall-through code:
   - `max(oldSize, 1)` as `movs r2, #1; cmp; beq; adds r2, r3`;
   - the copy step as `cmp; beq; memmove; adds r0, r6`.
   Ours moves both blocks out of line (`bne` to a block that ends in
   `b.n`), which costs two extra branches.
2. **Register allocation and scheduling.** r5 and r6 swap: retail keeps
   the pool data pointer in r5 and the GOT base in r6. Retail also stores
   the zero for desc+0 late, from r0; ours does it early, from r7.

Variants tried, none of which keeps the blocks inline:
- `if (bytes != 0)` form;
- out-of-class STLport `_M_insert_overflow` shape (fill_n loop and
  atEnd flag);
- signed sizes: 76 lines, but `ble` instead of `beq`;
- a `__attribute__((malloc))` CustomAlloc: worse;
- a reference-returning max with a free `__copy_trivial`.

## Round 13

Two `__builtin_expect` hints keep both overflow blocks inline, as in
retail. The source now has them:
- `bytes != 0` expected 1 in copyTrivial;
- `oldSize < 1` expected 0 in max.
The local diff went down to 64 lines out of 141.

What remains is problem 2 alone:
- the r5/r6 swap: GOT base and pool data pointer;
- the scheduling of the zero stores to desc (+0, +4, +8): retail uses r3
  late, ours uses r7 early with an extra spill to sp+12.

## Attempt count (2026-12-24)

At least 7 forms: the first one, the five variants above and the form with the two hints. That is over the limit
of 6, and no new form was compiled. The saved source, unchanged, compiled with the flags of
`tu-c-stream-texture-manager`: 316 of 316 bytes, 78 differ outside relocated fields.

Retail zeroes the new entry from r3 and loads a second zero into r0 for the description after the call to
`Application::GetInstance`. Ours keeps one zero in r7 for both. An untested idea is a constructor for
`STextureDesc` or `SPoolTexture` that leaves a label, so that the two zeros are not shared.
