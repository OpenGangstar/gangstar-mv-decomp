# CustomSkyBoxSceneNode::setCityColor (0x2de8f1, 328 B)

Source: `CustomSkyBoxCityColor.cpp`. Externals:
- CVertexStreams::getStream
- IBuffer::map
- CVertexStreams D1
- operator delete
- IReferenceCounted::drop

Status: nonmatching. Same size (328 B). All instructions match except one
block placement.

Matches:
- getMesh (slot 62), then getMeshBuffer(0) (slot 5)
- the vertex streams intrusive_ptr with inline add/release
- getStream(EVA_COLOR=18), then map(5) plus the stream offset
- the per-iteration getVertexStreams()->getVertexCount() temporary
- the SColor aggregate copy into each vertex (store order 3,2,0,1, as in
  retail)
- the inline unmap's count decrement and state clear
- the releases

Remaining difference: in the inline IBuffer::unmap, retail keeps the
`if (flags & 0x20) vtable[9](buffer)` call inline (`bpl` skips it). Ours
moves the call block to the function tail (`bmi`), which shifts the branch
offsets by 8 bytes.

Tried: if/else vs early-return unmap, and a 1-bit bitfield for the flag.
Neither moved the block.

## Round 13

`__builtin_expect((flags22 & 0x20) != 0, 1)` on the commit call keeps the
call block inline, as in retail. The source now has this. The local diff
went down to 2 lines out of 154.

The remaining difference is in the tail copy of the vertex streams release
(after the count-decrement path). Retail has `bne skip; b delete`; ours
has `beq delete; b skip`. This is fixup_reorder_chain's probability-based
inversion when neither successor is the next block.

Variants tried:
- `__builtin_expect(ref == 0, 0)` or `(…, 1)`: 32 or 10 lines;
- an early-return release: 2;
- `!--ref`: 2;
- `<= 0`: 70;
- a split decrement: 2;
- an if/else unmap: 2;
- expect on `count > 1`: 32 or 10;
- expect on `data`: 32.
