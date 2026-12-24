# createVertexStreams (0x2de524, 548 B), nonmatching

Source: `CustomSkyBoxCreateVertexStreams.cpp`. The local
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
