# ASprite::Renderer::End (0x364de1, 184 B)

Source: `ASpriteRendererEnd.cpp`. Externals:
- Application::GetInstance
- IVideoDriver::setMaterial(const intrusive_ptr<CMaterial>&, u8, const intrusive_ptr<CVertexAttributeMap>*)
- CMaterial::getTechnique
- CVertexStreams D1
- IReferenceCounted::drop
- operator delete

Status: nonmatching after 6 attempts. The kept attempt (4) is the same
size, 184 B, and differs in two adjacent instructions.

Matches: everything except one store pair. That covers:
- the material bind (technique, or 0xff), then driver slots 55 and 59 with 0
- the const vertex-streams intrusive_ptr temporary
- the SPrimitiveStream{null, 0, n, 0, n, 0xff, 6} at sp+8
- the null default-argument temporary at sp+32
- the slot-14 draw and the three releases
- the stream delete block at the tail

Remaining difference at +0x66: retail stores the null IndexBuffer
(`str r3, [sp, #8]`) before the PrimitiveType halfword
(`strh r1, [r2, #22]`). Ours has those two in the opposite order.

Source-shape findings:
- Named locals for the stream and primitive arguments make GCC load the
  slot-14 pointer after the arguments, as retail does. With inline
  temporaries it is loaded first.
- Retail's tail placement of the delete block needs
  `__builtin_expect(--refs == 0, 0)` in the const CVertexStreams release.
  An early-return form does not move it.

Tried:
- inline temporaries
- named locals
- the early-return release
- `__builtin_expect` (kept)
- an IndexBuffer built from a raw `IBuffer*` (no change)
- PrimitiveType assigned in the constructor body (no change)
