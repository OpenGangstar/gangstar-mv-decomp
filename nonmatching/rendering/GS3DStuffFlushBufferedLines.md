# GS3DStuff::flushBufferedLines (0x293a54, 288 B), nonmatching

Source: `GS3DStuffFlushBufferedLines.cpp`. This would be a GOT unit. It
uses:
- the three `GS3DStuff::BufferedLine*` vectors through the GOT;
- an asm-label binding to the local clone
  `IVideoDriver::setMaterial(...).clone.5` (0x2911a8);
- calls to CMaterialRendererManager::createMaterialRenderer and
  getMaterialInstance, plus the weak `intrusive_ptr<CMaterial>` destructor.

The harness was not run. Local opcode diff: 125 against 125 instructions
with a 110-line diff. The instruction shapes and order match, but
register allocation differs throughout:
- retail keeps the driver, and later the colour count, in sl;
- retail keeps the colour-vector GOT offset in r5;
- ours permutes these registers.

Variants tried (all worse or no better):
- `clear()` written as a size-checked erase;
- signed `size()`;
- a named material local for the clone call.

## Attempt 5 (5 of 6 used)

The saved source measures the same way with `-finline-limit=80`: 288 B, the same
blocks, other registers. A listing diff marks 108 lines.

Attempt 5 gave `resize` the layering of STLport: a default value, `erase` that
returns an iterator, and an `insert` arm. It is worse (154 lines, frame 0x10). With
that arm `resize` is too large for the early inliner, so when the branches are
predicted the test of the colour count is followed only by calls and the return.
GCC then expects it to be true (61%) and puts the drawing block in line, while
retail has it at the end. `resize` must therefore stay small enough to be inlined
early. In return, attempt 5 has the material manager in r7 and loads the position
vector's GOT offset into r7, as retail does. The saved source is unchanged.

The asm label in the saved source is not allowed in a unit. `GS3DStuff.cpp` now has
`setDriverMaterial`, a verified copy of the same clone, to call instead.
