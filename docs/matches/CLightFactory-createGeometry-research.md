# CLightFactory::createGeometry (0x2db38c, 540 bytes)

## Update 2026-12-25: matched

All 540 bytes match, and the whole unit `tu-cgame-factory` is exact. The function is in
`src/game/rendering/CGameFactory.cpp`. It took 12 attempts in total, 6 of them in this visit.

Forms compiled in this visit (size against 540, differing bytes):

7. `SMapBuffer` and stream models from exact units, x and y copied as floats: 544, 386.
8. Named `SVertexStreamData`, y read first: 544, 386. All long-lived registers were right.
9. `vector2d` with a user copy constructor, `typeSize` as unsigned char: 544, 388.
10. Destination evaluated first, `typeSize` as unsigned int, `vertexCount > vertex`: 548, 40.
11. Unsigned `vertexCount` with a signed cast in the loop test: 548, 40.
12. The source mapping as an object with an `unmap()` that clears its pointer: 540, exact.

What decided it:

- Forms 10 and 11 differed only in the operand order of the loop test and in the reload register of
  `meshBuffer.px` on the last two edges. That register is given out in turn, so the two reload
  blocks could not be merged, which cost 8 bytes with the pool padding.
- Form 12 changed two things at once: the source mapping became the scoped object, and the loop
  test went back to a signed local count with `vertex < vertexCount`. The two effects were not
  separated.
- The element type is a `vector2d<float>` with a user copy constructor, read through a
  `getElement` accessor that takes the data pointer and the index.

The names `SMapVertexStream`, `SMapBuffer`, `getElement` and the slot names are inferred, not
recovered from retail.

## History before the match

Source: `LightFactoryCreateGeometry.cpp`, with the IBuffer/CVertexStreams
models from CustomSkyBoxNightState. Not run through the harness.

Local opcode diff: ours 219 against retail 249 instructions, 204 lines.
The control flow, call order and stack arguments all match (base
createGeometry, strstr "car_body", getMeshBuffer slot 5, map(3),
createBuffer slot 22, CustomAlloc line 304, reset, map(4), copy loop,
inline unmap, inline setStream with updateHomogeneityInternal(false),
inline unmap, drops).

Remaining differences:
- Retail keeps `&streams->streams[1]` in a register (r5, later r8) and
  addresses the fields from it, but reaches `buffer` from the streams
  base. Ours folds every access into a streams-relative offset.
- Retail spills valueType and componentCount to the stack (frame 44
  against our 36).
- The copy loop computes the source address before loading; ours uses
  register-offset loads.

Variants tried:
- an 8-byte `unsigned long long` element: the copy loop is strength-reduced
  to stmia;
- a two-word struct element: same loop shape as retail;
- the SVertexStreamData temporary built before `getVertexStreams()`: the
  two grabs are now separate, as in retail.

## Attempts 5 and 6 (limit reached: 6 of 6)

The base form and the three variants above count as attempts 1 to 4. Attempts 5 and 6 were
compiled on their own with the flags of `tu-cgame-factory` plus `-finline-limit=72
-fstack-protector`, and compared by aligned instructions. Nothing was linked.

| # | Form | Size | Instructions | Differing |
|---|------|------|--------------|-----------|
| 5 | streams reached as an array behind the object (`this + 1`) | 520 vs 540 | 239 vs 249 | 122 |
| 6 | as 5, with a raw `IMeshBuffer*`, `copy->map(4)` and an 8-byte copy element (the source here) | 528 vs 540 | 243 vs 249 | 109 |

- Form 5 fixes the first remaining difference: `&stream` now stays in a register and
  valueType is addressed from it, as in retail. The size gap falls from the earlier forms.
- Form 6 gives retail's r5, r6, r7, r8 and sl for the first half and retail's
  `movs r0, #0` before `map(4)`. It also keeps `meshBuffer.get()` in a register, as retail
  does in fp.
- The 8-byte element is wrong: the copy loop becomes `stm r2!, {r0, r1}`. Retail loads both
  words and then stores them at `destination + i * 8`. The two-word struct in form 5 does not
  give that order either; it interleaves the loads and stores.
- `getVertexStreams()` is still evaluated after the second grab in form 6; retail evaluates it
  between the two grabs.

Free recheck 2026-12-25 (not counted), `CLightFactory::createGeometry` (0x2db38c): `LightFactoryCreateGeometry.cpp` in today's `tu-cgame-factory`: 528/540, 376 differing bytes.
