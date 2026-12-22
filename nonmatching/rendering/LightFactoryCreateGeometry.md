# CLightFactory::createGeometry (0x2db38c, 540 B), nonmatching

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
