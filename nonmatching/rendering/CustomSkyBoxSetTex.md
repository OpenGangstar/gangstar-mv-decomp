# CustomSkyBoxSceneNode::setTex (0x2dd155, 364 B)

Source: `CustomSkyBoxSetTex.cpp`. Externals:
- std::operator==(string, const char*) and string::_M_assign
- strlen (PLT)
- Application::GetInstance and CTextureManager::getTexture
- intrusive_ptr<CMaterial> D1
- CMaterialRenderer::getParameterID
- IMaterialParameters::setParameter<SColor/float/intrusive_ptr<ITexture>>
- IReferenceCounted::drop

Status: nonmatching, 6 of 6 attempts used. The kept attempt (6) compiles to 364 B with every
instruction, constant and branch in retail's place. The only difference is two exchanged registers in
the texture wrap resets (0x110 to 0x146): retail keeps the texture pointer in r3 and the flags word in
r2, ours the pointer in r2 and the flags in r3. This is an unlinked object comparison.

## Attempts

1. Unsigned-int and enum bitfields: byte access, where retail uses word access.
2. Explicit u32 masks through the intrusive_ptr: 364 B.
3. The same through a raw pointer: 356 B.
4. A third setter: 364 B. See below.
5. `if (skyNode && textureName != name) { ... }`: same bytes as 4.
6. Two separate early returns, and `__builtin_expect(px != 0, 0)` in the texture pointer's
   destructor: retail's block order, with the epilogue after the early exits.

## The third setter

`Map::setMap` (0x2bb218, now matched in `src/game/hud/Map.cpp`) calls the same setters with 2. The listing
there has a third store, to bits 24-26 with dirty bit 0x40, behind a test of bits 21-23. That test
fits a third setter that checks the second setter's field:

    if (((flags >> 21) & 7) != value) { ...bits 24-26 = value; dirty |= 0x40; }

With 0, as here, GCC removes the block after the shift and the dirty value have already been shared.
That gives retail's `lsrs #21; tst #7` and the zero-extended dirty value, which no two-setter form
produced.

## Register swap

In the IRA dump of attempt 5 the flags word (`prephitmp`) is taken from the colouring stack just before
the texture pointer, so it gets r3. Retail needs the opposite order. The cause was not found.

Recompiled unchanged with `-finline-limit=72` (see `docs/matches/MyBillboard-destructors.md`), attempts 4 and 6 give
the same instruction counts as without it.
