# PhysicAttributes::GetSceneNodeFromID (0x2a3648, 78 B) - blocked by verifier

Source: `PhysicAttributesSceneNodeFromID.cpp` (unit flags as the characters units; no externals).
The function is self-recursive; tryunit rejects it before byte comparison with
"relocation touches symbol at 0x3a (... ARM type 10, .symtab[11], overlap width 4); unsupported
by this verifier". Byte equality is unproved; one attempt. Needs verifier support for
self-referencing R_ARM_THM_CALL in selected code.
