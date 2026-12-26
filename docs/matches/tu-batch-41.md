# TU rollout batch 41

The forty-first batch, after [batch 40](tu-batch-40.md). It adds 1 function (2,884 bytes) to 1 existing translation unit. The
scope, the headers, the compiler flags and the tools are unchanged.

## Functions

| Address | Function | File | Bytes |
|---|---|---|---|
| `0x2a731c` | `ContactFilter::ShouldCollide(b2Shape*, b2Shape*)` | PhysicAttributes.cpp | 2884 |

## How it was matched

`ContactFilter::ShouldCollide` had been parked as a near miss and stood in the source as an open extra without credit. It took 67 attempts in
several visits. The causes of the differences were read from compiler dumps. Its history is in
[its research note](ContactFilterShouldCollide-research.md). The functions that stay open have their new results in their notes under
`nonmatching/`.

## Source that only steers the compiler

This function holds more artificial source than any other in the project. The statements below leave no code in the binary, or are arranged
only for the compiler. They give GCC the branch estimates that retail's block order, registers or stack slots need. **Retail does not show
these statements, and they are probably not the original source.** The compiled bytes are identical to retail. Each one was removed alone
after the match, and each removal breaks it.

- 11 calls of `__builtin_prefetch`
- the helper `PairTest` with its null test and its template argument
- the `int` result of `setsHeightLimit` that is compared with 1
- the second `if (character && vehicle)`, the copies of both pointers and the local `current`
- the constructor of `aabbox3d` from six floats

The helpers `setsHeightLimit`, `ignoresOwner` and `filtersMatch` are inferred too. A more natural source with the same bytes should replace
these statements if one is found.

## Findings that the match proved

- A call in both arms of a test cancels GCC's call estimate, so a comparison with a constant keeps its own 28%.

## Totals

The changed unit was compiled, linked and compared with retail again. The others are unchanged since batch 40.
`record` verified 8,013/8,016 game functions, 901,218/915,850 code bytes (98.40%) and 256/67,204 data bytes, with no mismatches.
