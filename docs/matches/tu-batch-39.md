# TU rollout batch 39

The thirty-ninth batch, after [batch 38](tu-batch-38.md). It adds 1 function (2,788 bytes) to 1 existing translation unit. The
scope, the headers, the compiler flags and the tools are unchanged.

## Functions

| Address | Function | File | Bytes |
|---|---|---|---|
| `0x2aa034` | `PhysicAttributes::UpdateManagedBroadPhase()` | PhysicAttributes.cpp | 2788 |

## How it was matched

`PhysicAttributes::UpdateManagedBroadPhase` had been parked as a near miss and stood in the source as an open extra without credit. It took
63 attempts in several visits, at most six in one visit. The causes of the differences were read from compiler dumps. Its history is in
[its research note](PhysicUpdateManagedBroadPhase-research.md). The functions that stay open have their new results in their notes under
`nonmatching/`.

## Source that only steers the compiler

The function contains statements that leave no code in the binary, or that are arranged only for the compiler. They give GCC the branch
estimates that retail's block order, registers or stack slots need. **Retail does not show these statements, and they are probably not the
original source.** The compiled bytes are identical to retail. Each one was removed alone after the match, and each removal breaks it.

- a call of the empty function `PairTrace<int>::event`
- the helper `PairMargin<int>::of` for the margin of 30 or 40
- the redundant tests `|| !segment` and `!pair.flagB`
- the locals `inWater`, `character` and `onRoof`, and `intersecting` as an `int`
- `carBox` declared first and then assigned

## Changes for a function that was matched before

`PhysicAttributes::UpdateDynamicCollisions` still has retail's bytes. One of its compares depends on the number of declarations in the file,
so the view of `std::list` declares the real STLport member `empty()`, which nothing calls.

## Findings that the match proved

- `if (a || b) continue;` and `if (!a && !b) {...}` give the same frequencies but another block order in the instruction chain. That order
  numbers the values for the register allocator, and the numbers decide which of several values of equal cost is spilled.
- A box that is declared and then assigned loads its fields where they are used.

## Totals

The changed unit was compiled, linked and compared with retail again. The others are unchanged since batch 38.
`record` verified 8,010/8,016 game functions, 897,314/915,850 code bytes (97.98%) and 256/67,204 data bytes, with no mismatches.
