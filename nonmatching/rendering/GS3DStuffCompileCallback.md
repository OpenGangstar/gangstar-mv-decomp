# SCustomBatchCompileCallback::operator() (0x296b0c, 2656 B), nonmatching

Source and class view: `GS3DStuffCompileCallback.cpp`. Measured inside
`tu-gs3dstuff`, never linked. 5 of 6 attempts used.

| Attempt | Flags | Size | non_reloc_diff | Change |
|---|---|---|---|---|
| 1 | unit | 2676 | 1756 | first full reconstruction |
| 2 | unit | 2664 | 1750 | `while` body tests `parent`; separate stores of `targetName`; `map::operator[]` out of class |
| 3 | unit | 2664 | 1750 | string, tree iterator and `insert` follow STLport's layering (kept) |
| 3 | `-finline-limit=72` | 2660 | 399 | same source |
| 3 | `-finline-limit=100` | 2660 | 399 | same source |
| 4 | `-finline-limit=100` | 2660 | 405 | the neon link in a static helper: `targetName` moves from sp + 0x28 to sp + 0x20 |
| 5 | `-finline-limit=100` | 2660 | 402 | nested `if`s in the neon link: the second `||` chain loses its retail place |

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

## What is left

With the flag, every instruction, register and stack slot up to the loop over
the children agrees; only branch distances differ. One block group is in the
wrong place. Retail puts `if (targetName) g_neonSourceTarget[...]` (0x97e to
the end) behind the block that finds the prop child (0x972), as the last trace
of the function. Ours follows the exit of the child loop directly, which costs
4 bytes of long branches.

This is the seed order in basic-block reordering (`-fdump-rtl-bbro-details`).
Our block has a frequency of 0.88, rounded to 1, so it starts a trace before
the found block, whose frequency rounds to 0. In retail it has to round to 0
too, so the path to it must be colder by a factor below 0.57. The second `||`
chain of the neon link (0x8f4) and the type 8 block (0x934) must stay at 1 or
above, since retail places them before the block at 0x93a. The missing factor
is therefore either between the neon test and the child loop, or a scale
between 0.45 and 0.57 on the whole neon branch. Nesting the conditions
(attempt 5) is not it: that makes the path slightly hotter.

## Selecting it

The function's strings run from 0x5b851c to 0x5b85d4 in
`.rodata.str1.4`. The unit's pool row ends at 0x5b8508, and the 20 bytes
between hold "Circle" and "circle" of the unmatched CreateStaticBodies, so
that gap needs named arrays. "prop", "Cover", "plane", "mesh" and "-mesh" are
merged with other files' strings. The function replaces the uncredited
key-function stand-in. With the view of attempts 1 to 3 and 5,
`GS3DStuff::TestSegment` showed 11 differing bytes in attempts 3 and 5 but none
in 1, 2 and 4; check it before selecting.
