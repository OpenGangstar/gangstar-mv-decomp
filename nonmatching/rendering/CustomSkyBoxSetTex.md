# CustomSkyBoxSceneNode::setTex (0x2dd155, 364 B)

Source: `CustomSkyBoxSetTex.cpp`. Externals:
- std::operator==(string, const char*) and string::_M_assign
- strlen (PLT)
- Application::GetInstance and CTextureManager::getTexture
- intrusive_ptr<CMaterial> D1
- CMaterialRenderer::getParameterID
- IMaterialParameters::setParameter<SColor/float/intrusive_ptr<ITexture>>
- IReferenceCounted::drop

Status: nonmatching. The kept attempt (3) compiles to 356 B against
retail's 364; attempt 2 was the same size (364 B).

Matches: everything up to the texture wrap resets. That covers the name
check and assignment, texture load, `material = node->getMaterial(0)`
(slot 33) copy-and-swap, and the parameter sets with 6/5 colours,
2 texture and 10 float 0.5.

Remaining differences, all in the two inline texture wrap resets (u32 at
+0x3c, bits 18-20 and 21-23, dirty u16 at +0x44 |= 0x10 / 0x20):
- Retail tests the second field as `lsrs #21; tst #7`. Ours extracts it
  as `lsls #8; lsrs #29`.
- Retail zero-extends the second dirty value before `strh`.
- Retail places the shared epilogue right after the early-exit checks.
  Ours places it at the end, which makes the early exits long branches.

Tried: unsigned-int bitfields and enum bitfields (both use byte access;
retail uses word access), explicit u32 masks through the intrusive_ptr,
and the same through a raw pointer (kept).

## Comparison with Map::setMap (retail listing only, nothing compiled)

`Map::setMap` (0x2bb218, `nonmatching/hud/MapSetMap.md`) changes the same two fields, there
to 2 instead of 0, so they are more likely the two texture filters than wrap modes. Its second
field shows the same two traits as here: `lsrs #21` with a separate mask by 7, and a dirty
value that is zero-extended before `strh`. In `setMap` both come from a later test of the same
field, which uses the shifted word and the dirty value a second time (0x2bb2ba).

So the setter behind both functions probably reads the field and the dirty bits again after
the store, and in `setTex` GCC removed that code after the shift was already shared. The
condition is open: `setMap` runs the extra block when the field is zero, but `setTex` stores
zero and has no such block. A source form has to explain both functions.
