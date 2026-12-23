# SCustomBatchCompileCallback::operator() (0x296b0c, 2656 B), nonmatching

Source and class view: `GS3DStuffCompileCallback.cpp`. Measured inside
`tu-gs3dstuff`, not selected. 6 of 6 attempts used.
The last one is byte-exact; selecting it waits for got-tools v3.7.13 on this branch.

| Attempt | Flags | Size | non_reloc_diff | Change |
|---|---|---|---|---|
| 1 | unit | 2676 | 1756 | first full reconstruction |
| 2 | unit | 2664 | 1750 | `while` body tests `parent`; separate stores of `targetName`; `map::operator[]` out of class |
| 3 | unit | 2664 | 1750 | string, tree iterator and `insert` follow STLport's layering (kept) |
| 3 | `-finline-limit=72` | 2660 | 399 | same source |
| 3 | `-finline-limit=100` | 2660 | 399 | same source |
| 4 | `-finline-limit=100` | 2660 | 405 | the neon link in a static helper: `targetName` moves from sp + 0x28 to sp + 0x20 |
| 5 | `-finline-limit=100` | 2660 | 402 | nested `if`s in the neon link: the second `||` chain loses its retail place |
| 6 | `-finline-limit=80` | 2656 | 0 | the test of `targetName` stands after the `if` around the child loop, not inside it |

## The inline limit

Retail did not inline the two `std::map::operator[]<const char*>` calls early.
They were cloned by IPA-CP and then inlined as functions called once: their
temporaries have the stack order of a body that was copied twice, and the
insertion arm keeps the 61% probability that the function has on its own.
Without a limit GCC inlines both early, which swaps the slots, moves the first
insertion out of line and permutes r4 to r7 in the whole function. The bodies
are 136 and 192 insns, and any `max-inline-insns-auto` up to 135 keeps both out
of the early inliner.

`-finline-limit=100`, already the flag of `tu-script-manager`, does this. With
it the committed unit still links with all 130 functions exact, so
`tu-gs3dstuff` can take the flag. With 72, `GS3DStuff::tearDown` no longer
matches (504 of 556 B). The unit configuration is unchanged so far. Other near
misses of this unit were measured without the flag and are worth measuring
again with it.

Any value from 76 to 95 suits the near misses: the callback measures the same at
80, 90 and 100, and `GS3DStuff::update` has 44 differing bytes from 76 to 95 but
2280 at 100. 80 is the value used below. All 130 selections keep their bytes with it.

## What attempt 6 changed

Attempts 1 to 5 differed from retail in the place of one block group,
`if (targetName) g_neonSourceTarget[...]`. Replaying the trace seeds of
`-fdump-rtl-bbro-details` with changed keys showed that retail's order needs a
frequency of 0 for that group only. With the test after the enclosing `if`,
the object code agrees in every byte outside relocations.

## Selecting it

`GS3DStuffCompileCallback.patch` holds the complete change against this branch:
the source, the flag, the symbol, the named string arrays and the context rows.
The function's strings run from 0x5b851c to 0x5b85d4, behind "Circle" and
"circle" of the unmatched CreateStaticBodies, so they are named arrays.

The got-tools v3.7.8 of this branch refuse it: "mesh" (0x5bb594) and "-mesh"
(0x5c21cc) are tails of strings of other files, and the unit's own "shadow-mesh"
also ends with them, though not at a multiple of 4. The rule for this,
`"suffix_alignment": 4`, came with v3.7.13 (commit 9a910c76). The patch uses it.
With the tools, configuration and sources of that commit in a scratch
directory and this unit's source and configuration on top, tryunit reported
all 131 functions of `tu-gs3dstuff` EXACT, this one with sha256
1b163aaa9f3c280106ad20d8ae88fad8911cae3d0cc5c0a4d7bc3e965c92fc10.
No credit is claimed until that is repeated on a branch with those tools.
