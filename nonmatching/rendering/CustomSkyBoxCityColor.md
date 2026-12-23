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

## Diagnosis, round 19 (no new attempt)

The block orders below come from a simulation of GCC 4.4's block reordering on the CFG in the `-fdump-rtl-bbro`
dump of the saved form, recompiled unchanged. The simulation gives the real order of the saved form. The proposed
form itself has not been compiled.

Remaining difference: 3 bytes at +0x13e, retail `bne skip; b delete`, ours `beq delete; b skip`.

Cause: neither successor follows the block, so GCC inverts the jump when its taken edge is below 50%. `delete streams`
contains a null test. The block after the count test then has no call of its own, the call predictor does not fire,
and the delete edge gets 61%. Without the null test the delete edge gets 39% and the jump keeps retail's form. The
unit's own `intrusive_ptr<const CVertexStreams>` already releases that way.

In the unit, `unmap` is inlined late with its own profile (count test 63.4%, commit call 29%). With those numbers the
simulation gives retail's order without any hint, so the `__builtin_expect` of the saved form should go.

Proposed form, for `src/game/rendering/CustomSkyBoxSceneNode.cpp` with that unit's flags:

```cpp
void CustomSkyBoxSceneNode::setCityColor(glitch::video::SColor color)
{
    using namespace glitch;
    if (!cityNode)
        return;
    boost::intrusive_ptr<scene::IMesh> mesh = cityNode->getMesh();
    boost::intrusive_ptr<scene::IMeshBuffer> buffer = mesh->getMeshBuffer(0);
    boost::intrusive_ptr<const video::CVertexStreams> streams = buffer->getConstVertexStreams();
    video::SVertexStream* stream = streams->findStream(video::EVA_COLOR0);
    unsigned char* data =
        static_cast<unsigned char*>(stream->buffer->map(video::EBMA_WRITE_DISCARD)) + stream->offset;
    for (unsigned int i = 0; i < buffer->getConstVertexStreams()->getVertexCount(); ++i)
        *reinterpret_cast<video::SColor*>(data + i * stream->stride) = color;
    if (data)
        stream->buffer->unmap();
}
```

Prediction: covers the difference. Confidence: about 60%. The risk is register allocation and scheduling, since the
saved form was built outside the unit, with other inlining limits. `setSkyColor` (0x2de2d4) uses the same hints and
may gain from the same change.
