# TU rollout batch 43

The forty-third batch, after [batch 42](tu-batch-42.md). It adds 1 function (7,908 bytes) to 1 existing translation unit. The
scope, the headers, the compiler flags and the tools are unchanged.

## Functions

| Address | Function | File | Bytes |
|---|---|---|---|
| `0x29fbf4` | `LevelObject::TestRay(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, bool, bool, bool, glitch::core::vector3d<float>*, glitch::core::vector3d<float>*, b2Shape**, glitch::core::vector3d<float>*)` | LevelObject.cpp | 7908 |

## How it was matched

`LevelObject::TestRay` was the largest function that was still open. It took 136 attempts in many visits. The causes of the differences were
read from compiler dumps, and a simulation of GCC's block-order pass showed which three block frequencies were still wrong. Its history and
the table of the removal tests are in [its research note](LevelObject-TestRay-research.md). One function stays open,
`CCustomBatchGridSceneNode::CreateCollisionsList`. Its new results are in its note under `nonmatching/`.

## Source that only steers the compiler

This function holds a large amount of artificial source. The statements below leave no code in the binary. They change GCC's branch
estimates, which decide the block order, the registers and the stack slots. **Retail does not show these statements, and most of them are
probably not the original source.** Two of them are conditions that are always true. The compiled bytes are identical to retail. Each
statement was removed alone after the match, and each removal breaks it. Removing several at once was not tried.

- `if (obstacle && (&start || physics || sceneNode || highlightNode))`: the part in brackets is always true
- `if (ground > closest && (&start || objectType == 3))`: the part in brackets is always true
- tests of `info`, which is never null at these places: behind the comparison with the vehicle, round the transform (with
  `objectType == 3`), round the local `reached`, round the normal of a front hit and round the test of `position.Z`
- empty calls of the inferred `trace` hook, among them one in front of the store to `*hitNormal` and three in the arm of `TestPoint`
- the unused locals `unused` and `unusedStart`

They are marked in the source. A more natural source with the same bytes should replace them if one is found.

## Findings that the match proved

- `A && (&reference || p || q)` leaves no code when the reference was read before. GCC still lowers the estimate of the arm by a small
  amount for each test, so block frequencies can move by less than one unit.
- An empty call that is inlined late gives its block the estimate of a call and leaves no code.

## Totals

The changed unit was compiled, linked and compared with retail again. The others are unchanged since batch 42.
`record` verified 8,015/8,016 game functions, 911,010/915,850 code bytes (99.47%) and 256/67,204 data bytes, with no mismatches.
