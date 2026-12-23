# CustomSkyBoxSceneNode::setSkyColor (0x2de2d4, 592 B), nonmatching

Source: `CustomSkyBoxSkyColor.cpp`. This would be a GOT unit with a jump
table for rows 0 to 6. The harness was not run.

Local opcode diff: 286 against 286 instructions, 44 lines. The only
differences are spill-slot assignments:
- the vertex streams pointer is at sp+96 in ours, sp+88 in retail;
- the two hoisted, truncated brightened channels are at 88/92 in ours,
  92/96 in retail;
- the third color's channels 2 and 3 are at 16/12 in ours, 12/16 in
  retail.
Every instruction and register otherwise matches, including the jump
table cases and the block order.

Things that mattered:
- the clamp as an if/else store into the copied color: the else arm
  truncates, and the 0 and 1 sums are hoisted;
- the case order 6,4,5,3,2,1,0 in the source;
- `__builtin_expect(flags & 0x20, 1)` in the inline `IBuffer::unmap`, so
  the commit call stays inline;
- `__builtin_expect` on the vertex streams release, so the delete is
  cold.

Variants tried:
- other case orders: 50 to 142 lines;
- `boost + c2` operand order: 108;
- the clamp read from the source color: 92;
- an aggregate white initializer: 128;
- `__builtin_expect` on the clamp: 102 or 138.

## Diagnosis r19-diag2 (saved form recompiled unchanged; no new form compiled)

The byte comparison confirms the slots above and also shows r2/r3 exchanged at +0x1ae/+0x1b6 and +0x1f4/+0x1fc.
The declaration UIDs of the three PHI variables in the standalone file are 2248, 2215 and 2193. They span more than
one multiple of 31, so their hash order depends on the file around the function. The saved form should be judged
inside `CustomSkyBoxSceneNode.cpp`, not standalone. Whether that changes the slots is a guess, so it is a lead and
not a proposal.

## Diagnosis r20-regs1: proposal ready (not compiled)

The saved form was recompiled unchanged with dumps, and so was the unchanged unit. No changed form was compiled.

**Causes**

1. *Spill slots.* IRA sorts the slots by reference frequency; ties go to the lower register number. The saved
   test `if (indices && indices->size())` gives the block outside the inner loop frequency 1800. The third
   color's blue and alpha then tie at 45, and the stream pointer (11) falls below the hoisted sums (12).
   With a plain pointer test around the loop the frequency is 1059 (confirmed on an unrelated type). The counts
   become blue 27 against alpha 26, and stream pointer 11 against hoisted sums 7. The complete slot order then
   equals retail's, from sp+12 to sp+96.
2. *r2/r3 at +0x1ae/+0x1b6 and +0x1f4/+0x1fc.* Reload hands out r0 to r3 in rotation over the blocks in source
   order. Retail needs case 3 to start at r3, then 4, 5, 6 at r0, r1, r2, then 2, 1, 0. The natural order that
   gives this is 3, 4, 5, 6, 2, 1, 0.
3. *Block order.* At frequency 1059 a simulator of the block reordering pass gives retail's layout with the
   ordinary branch estimates, so the two `__builtin_expect` hints are no longer needed. It gives the same layout
   for every case order.

**Proposed form**, for `src/game/rendering/CustomSkyBoxSceneNode.cpp` next to the matched `setCityColor`. The class
declaration there has four `SColor` parameters and needs five:

```cpp
    virtual void setSkyColor(glitch::video::SColor first, glitch::video::SColor second,
                             glitch::video::SColor third, glitch::video::SColor fourth,
                             glitch::video::SColor boost);

static inline void brighten(glitch::video::SColor& color, unsigned char boost)
{
    const unsigned int value = color.c2 + boost;
    if (value > 255)
        color.c2 = 255;
    else
        color.c2 = value;
}

void CustomSkyBoxSceneNode::setSkyColor(glitch::video::SColor first, glitch::video::SColor second,
                                        glitch::video::SColor third, glitch::video::SColor fourth,
                                        glitch::video::SColor boost)
{
    using namespace glitch;
    boost::intrusive_ptr<scene::IMesh> mesh = reinterpret_cast<scene::IMeshSceneNodeView*>(skyNode)->getMesh();
    boost::intrusive_ptr<scene::IMeshBuffer> buffer = mesh->getMeshBuffer(0);
    boost::intrusive_ptr<const video::CVertexStreams> streams = buffer->getConstVertexStreams();
    video::SVertexStream* stream = streams->findStream(video::EVA_COLOR0);
    unsigned char* data =
        static_cast<unsigned char*>(stream->buffer->map(video::EBMA_WRITE_DISCARD)) + stream->offset;
    for (int row = 0; row < 256; ++row) {
        video::SColor color;
        color.c0 = 255;
        color.c1 = 255;
        color.c2 = 255;
        color.alpha = 255;
        switch (row) {
        case 3: color = fourth; break;
        case 4: color = third; break;
        case 5: color = second; break;
        case 6: color = first; break;
        case 2: color = third; brighten(color, boost.c2); break;
        case 1: color = second; brighten(color, boost.c2); break;
        case 0: color = first; brighten(color, boost.c2); break;
        }
        if (cells[row]) {
            for (unsigned int i = 0; i < cells[row]->size(); ++i)
                *reinterpret_cast<video::SColor*>(data + (*cells[row])[i] * stream->stride) = color;
        }
    }
    if (data)
        stream->buffer->unmap();
}
```

**Prediction:** 592 bytes, with every slot, the r2/r3 pairs and the block order as in retail. Confidence about 75%.
Risks: the new frequencies could also change a hard register, which was not simulated, and case order 6,4,5,3,2,1,0
was the best of the orders tried in the old form.
