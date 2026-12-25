# createVertexStreams (0x2de524, 548 B), nonmatching

## Update 2026-12-25: matched (attempt 15)

All 548 bytes match in `tu-custom-sky-box-scene-node`, linked at 0x2de524. The local `setStream...clone.3` (0x2dd2c0) is the byte-equal, uncredited
stand-in `setStreamUnforced`, as in `Trail.cpp`. Three forms this visit, 15 in total, starting from attempt 12:

| Attempt | Change | Size | Result |
|---|---|---:|---|
| 13 | the "next form" of round 29: attribute read through a member array `streams[1]` of `CVertexStreams` | 556 | forwprop folds the stream address into that array again, `(i + 1) * 16 + 4` |
| 14 | attempt 12, but the array view starts at the object (20 header bytes, then `streams[1]`) | 536 | base and offsets right, layout and vertex count in the wrong places |
| 15 | attempt 14 with `streams[]` instead of `streams[1]` | 548 | exact |

Cause of the last difference: with `streams[1]` indexed by the loop variable GCC concludes that the loop runs at most once and predicts its back edge
at 50 percent. Without a bound it is 91 percent, so the loop is rotated and its values win the registers over the PIC base and the vertex count.

The earlier notes follow. The patch they name was removed because the unit holds the body now.

Source: `CustomSkyBoxCreateVertexStreams-attempt12.patch` (apply with `git apply -p0` to `src/game/rendering/CustomSkyBoxSceneNode.cpp`). The local
`setStream...clone.3` (0x2dd2c1, 58 B) is an external function. The
harness was not run.

Local opcode diff: 254 to 262 against 258 instructions, about 360 lines.
The semantics are complete:
- allocate(attributes);
- a switch over each stream's attribute: 0, 1, 17 or 18 sets offset,
  value type, component count and a 36-byte stride;
- the vertex count;
- CustomAlloc line 131 with reset;
- a scoped map(4), memcpy and inline unmap;
- the buffer refresh: (bit 3 clear or bit 1 set) and usage byte != 4,
  then slot 6 with 0.

Remaining differences:
- Switch shape. Retail loads the attribute with `ldrh` but compares
  signed (`cmp #1; bgt`, with an explicit `== 0` leaf), so the index has
  type int. Ours tests `== 0` directly, because forwprop strips the
  widening cast from unsigned short. These did not reproduce it:
  - `(short)`: shape OK, but extra sign extension;
  - `(int)`: no change;
  - a signed enum: short-enum byte load;
  - an `unsigned int : 16` bitfield: no change;
  - `int & 0xffff`: shape OK, but a word load and mask.
- Retail spills the PIC base and the vertex count to the stack before
  allocate. It addresses the attributes as fixed base plus offset; ours
  increments a pointer.
- The refresh test needs the bitfield form to get the separate bit-3 and
  bit-1 tests (applied).

## Diagnosis r21-d22 (saved form recompiled unchanged; still 6 attempts, no proposal)

Three independent differences remain: the `ScopedBufferMap` destructor is not inlined, the layout is walked with a moving pointer where
retail computes `layout + i * 16`, and the index of the `switch` has another type. Retail's signed `cmp #1; bgt` needs an int index that is
not narrowed to the unsigned short of the field. Low-confidence idea: a named `const unsigned int attribute = layout[i].attribute;` and
`switch (static_cast<int>(attribute))`, with the layout read through an accessor that returns a reference.

Free recheck 2026-12-25 (not counted): `CustomSkyBoxCreateVertexStreams.cpp` in today's `tu-custom-sky-box-scene-node`: 560/548 bytes, 464 differing bytes.

## Round 29 (2026-12-25, r29-w3): attempts 7 to 12, parked

All three causes of the diagnosis are confirmed, and most of the function now has retail's shape. Attempts in total: 12.

- 7 (492 bytes, standalone): `const unsigned int attribute = ...; switch (static_cast<int>(attribute))` gives retail's signed switch.
  forwprop drops one value-preserving cast in front of a `switch`, but not two casts in two statements. Confirmed.
- 8 (552 bytes, in the unit from here on): `SMapBuffer<EBMA_WRITE>` as in `BulletTraceManager.cpp`, with the unit's own `IBuffer::unmap`.
  The unit compiles with `-finline-limit=72`, so an inline function may have at most 36 instructions. Alone, `unmap` is expanded early into the
  destructor, which then has 46. In the unit `unmap` has many callers, stays separate until later, and both are expanded as in retail.
  `isDirty()` and `isShadowed()` as functions give the two separate bit tests of the refresh. The part from the map call to the end now
  agrees except for register names.
- 9 (552 bytes): `getStreams()` returns `reinterpret_cast<SVertexStream*>(this + 1)`, the streams lie behind the object. Now the stream address
  is `object + 20 + i * 16` as in retail. With an array member forwprop forms `&streams[i]`, and ivopts turns this into `(i + 1) * 16 + 4`.
- 10 (552 bytes): `setStream` takes the index and computes the address itself (after the data object is built, as in retail), and `CustomAlloc` is
  called in its own statement, before `buffer->px` is read. Everything behind the loop agrees except for register names.
- 11 (552 bytes): `getStreamCount()` returns `unsigned char`, which gives retail's operand order `count > i`. An `int` index for
  `setStream` changes nothing, the casts are folded.
- 12 (540 bytes): the attribute is read as an array element, so `i * 16` is not shared between this read and the four stream addresses.
  ivopts then has four uses of `i * 16` and keeps the counters `i` and `i * 16`, as in retail. Before, the sets {i, i * 16} and {i, pointer}
  both cost 16, and the pointer won.

Remaining cause: retail reads the attribute at `object + i * 16 + 28`, with the object pointer itself as the base (`mov fp, r0`).
Attempt 12 uses `object + 20` as the base, an additional value that also costs a register, so the spills differ.

Next form (not compiled): read the attribute through an array member of the object, `layout->streams[i].attribute` with
`const CVertexStreams* layout = streams.get()` and `SVertexStream streams[1]` at +0x14, while `getStreams()` used by `setStream` stays a computed
address (`reinterpret_cast<SVertexStream*>(reinterpret_cast<char*>(this) + 20)`). The local function `setStream...clone.3` (0x2dd2c1, 58 bytes)
can be written as in `src/game/world/Trail.cpp` (`setStreamUnforced`).
