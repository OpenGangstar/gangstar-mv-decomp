# TU rollout batch 42

The forty-second batch, after [batch 41](tu-batch-41.md). It adds 1 function (1,884 bytes) to 1 existing translation unit. The
scope, the headers, the compiler flags and the tools are unchanged.

## Functions

| Address | Function | File | Bytes |
|---|---|---|---|
| `0x2acae8` | `PhysicAttributes::AddCollisionShapes(int, unsigned short)` | PhysicAttributes.cpp | 1884 |

## How it was matched

`PhysicAttributes::AddCollisionShapes` had been parked as a near miss. It took 127 attempts in many visits. The causes of the differences
were read from compiler dumps. Its history and the table of the removal tests are in
[its research note](PhysicAttributes-AddCollisionShapes-research.md). The two functions that stay open have their new results in their
notes under `nonmatching/`.

## Source that only steers the compiler

The statements below leave no code in the binary, or are arranged only for the compiler. They give GCC the branch estimates and the blocks
that retail's registers and stack slots need. **Retail does not show these statements, and some are probably not the original source.** The
compiled bytes are identical to retail. Each one was removed alone after the match, and each removal breaks it.

- a second test of `m_body` inside the arm that has tested it already
- the pointer `record` and its test in front of the length test
- two unused labels, `nextBody` and `nextInfo`
- three empty calls of the unit's `trace` hook

The helpers `vertexShorts`, `cornerShorts`, `vertexHeight` and `bodyVelocity`, the temporary `x`, the early read of `m_infos`, the
`do ... while` loop with the flag `found` and the label `default:` in place of `case 0:` are inferred too. A more natural source with the
same bytes should replace these statements if one is found.

## Findings that the match proved

- An inlined constructor in the caller leaves a label that divides the block. A `set()` member function does not.
- A packed vertex that is read through a reference adds nine names per full predecessor to GCC's partial redundancy elimination. A pointer
  made by a cast adds none.
- A value that is converted in a small inlined function gets its stack slot before the values that are converted in the caller.

## Totals

The changed unit was compiled, linked and compared with retail again. The others are unchanged since batch 41.
`record` verified 8,014/8,016 game functions, 903,102/915,850 code bytes (98.61%) and 256/67,204 data bytes, with no mismatches.
