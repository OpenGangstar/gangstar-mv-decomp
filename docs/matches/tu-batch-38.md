# TU rollout batch 38

The thirty-eighth batch, after [batch 37](tu-batch-37.md). It adds 2 functions (3,864 bytes) to 2 existing translation units. The
scope, the headers, the compiler flags and the tools are unchanged.

## Functions

| Address | Function | File | Bytes |
|---|---|---|---|
| `0x3b403c` | `RenderFX::UpdateCursor(RenderFX::Cursor&, int)` | menufx.cpp | 2392 |
| `0x295130` | `SCustomBatchCompileCallback::CreateStaticBodies(glitch::scene::ISceneNode*, void*)` | GS3DStuff.cpp | 1472 |

## How they were matched

These functions had been parked as near misses. Each was opened again, and the cause of every difference was read from compiler dumps before
a new form was compiled, at most six in one visit. The history of each function is in its research note in this folder. The functions that
stay open have their new results in their notes under `nonmatching/`.

## Source that only steers the compiler

Both functions contain statements that leave no code in the binary, or that are arranged only for the compiler. They give GCC the branch
estimates or the internal numbering that retail's block order, registers or stack slots need. **Retail does not show these statements, and
they are probably not the original source.** The compiled bytes are identical to retail. The source marks them as inferred.

| Function | Statements |
|---|---|
| `RenderFX::UpdateCursor` | a call of the empty function `CursorTrace<int>::event`, the test in `CursorTrace<int>::isActive`, the inline `isDown()` for the button flags, a `\|` in place of `\|\|` in the hover test |
| `SCustomBatchCompileCallback::CreateStaticBodies` | the unused `vertex`, the pointer `polygonCorners` that carries a test, the helper `selectSwappedCorner` with `3 % count` and `2 % count`, the second type `SwappedPolygonDef`, a `do ... while` loop, the return type `StaticBodyDef` |

After the match of `UpdateCursor`, three more statements of this kind were tested and removed. A more natural source with the same bytes
should replace the others if one is found.

## Changes in functions that were matched before

These functions still have retail's bytes. Their source changed so that they stay identical beside the new functions:

- `RenderFX::UpdateInput`: a reference is a `smart_ptr<const character>`, and the rows of `gameswf::matrix` are structs.
- `operator>>(ReadFileStream&, CollisionBodyDef&)`: it uses a second constructor, `b2CircleDef(float)`, which is inferred.
- `GS3DStuff.cpp`: the unused members `b2Vec2::Set` and `ReverseIterator::base` are removed, because GCC's numbering of declarations decides
  the order of values in `checkVehicleProximity`. One uncredited compiler clone has a number that is one higher.

## Findings that a match proved

- `const bool a = x && !y` with plain operands becomes `&` without branches. Read through an inline function, the branches stay until jump
  threading, which gives joined conditions retail's frequencies (`UpdateCursor`).
- Two spilled locals of the same frequency get their slots by pseudo register number, so the order of declaration decides (`UpdateCursor`).
- The end label of an inline constructor at the start of an arm keeps the arm's first block apart from the cold block that jump threading
  creates (`CreateStaticBodies`).
- A `static` function that is long enough is inlined after the branch estimates, so its early return counts as 39% (`CreateStaticBodies`).
- Block reordering repeats the first test of a loop at its end only if the edge from that test to the next trace has at least 10% of the
  entry frequency (`CreateStaticBodies`).

## Totals

The 2 changed units were compiled, linked and compared with retail again. The others are unchanged since batch 37.
`record` verified 8,009/8,016 game functions, 894,526/915,850 code bytes (97.67%) and 256/67,204 data bytes, with no mismatches.
