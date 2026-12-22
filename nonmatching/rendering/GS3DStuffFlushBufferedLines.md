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
