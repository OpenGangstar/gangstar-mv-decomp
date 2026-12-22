# ASprite::Renderer C1/C2 (0x364f5c and 0x3651ec, 580 B each), nonmatching

Source: `ASpriteRendererConstructors.cpp`. One constructor emits both C1
and C2. The harness was not run.

Local opcode diff, the same for C1 and C2: 255 against 255 instructions,
66 lines. The only difference is that r6 and r7 are swapped. Retail
holds the PIC base in r6 and uses r7 for the short-lived temporaries; ours
does the reverse. Every instruction, offset, constant and call matches
otherwise.

Things that mattered:
- an inline `CVertexStreams::setStream(index, data)` wrapper that calls
  the `.clone.5` symbol, so the stream address is computed after the
  SVertexStreamData temporary;
- the out-of-line `intrusive_ptr<CMaterial>` destructor, declared as an
  explicit specialization;
- an inline CVertexStreams release with `__builtin_expect`.

Variants tried, all still 66 lines or worse:
- a const driver pointer;
- explicit empty member initializers;
- a named material temporary;
- a raw buffer pointer for reset;
- a raw texture pointer for the reciprocals;
- an `s_renderer` reference;
- a default-constructed buffer assigned later: 127 lines.

This is IRA tie-breaking between the PIC pseudo and the temporaries.
Next: try reordering the local declarations, or moving the
material/texture block into an inline helper.
