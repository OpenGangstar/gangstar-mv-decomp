# Vehicle::GetMeshBoundingBox research

Symbol `_ZNK7Vehicle18GetMeshBoundingBoxEPKN6glitch5scene10ISceneNodeE`, Miami
retail Thumb `0x345ac5`, 80 bytes, GOT-free, no direct calls.

## Flags

Usual Thumb set: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections
-fdata-sections -fno-exceptions -fno-unwind-tables
-fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`.

## Attempts (3)

| # | Change | Result |
|---|---|---|
| 1 | WCH recursion, `static_cast` from the child hook at node+0xf4 | 80 bytes, first diff +0x3c |
| 2 | Explicit `child = 0; if (children) child = static_cast<...>(children)` | identical to 1 |
| 3 | Attempt 2 without `-mtune=xscale -fno-strict-aliasing` | 80 bytes, first diff +0x6 (prologue scheduling), same tail |

## Remaining difference

Everything matches through +0x3a with the usual flags. These include the two
getType (+188) calls, the 0x6d656164 / 0x73656164 literals,
getTransformedBoundingBox (+52), and the tail recursion turned into a loop.
The difference is the child pointer `hook ? hook - 4 : 0`. Retail branches
(`movs r4,#0; cmp r3,#0; beq loop; subs r4,r3,#4; b loop`). GCC if-converts
it to `subs r4,r3,#4; subs/sbcs/negs/ands`.

## Next hypothesis

Find a source shape for the hook-to-node conversion that RTL if-conversion
does not handle. Candidates are a boost-style intrusive iterator whose
`operator->` performs the cast, or a conversion through a separate inline
accessor returning by reference. The other option is that the original
translation unit used flags that disable if-conversion. Verify the flag
option against other Miami functions before adopting it.
