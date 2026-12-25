# MyGlitchAlloc (0x281648, 24 bytes)

## Update 2026-12-25: matched

All 24 bytes match, and the whole unit `tu-memory` is exact. The function is in
`src/game/core/memory.cpp`. This visit used one attempt, so there are 10 in total. The text of the
nine earlier attempts was never found.

The matching form tests a global and makes the same `CustomAlloc` call in both arms:

    if (gCurrentBlock)
        return CustomAlloc(size, file, line, 0);
    return CustomAlloc(size, file, line, 0);

This confirms the hypothesis of r21-d22. GCC keeps both calls until after register allocation, so the
GOT base is needed and gets r4, because r0 to r3 hold the arguments. Cross-jumping then merges the two
arms, the test and its load go away, and the load of the GOT base stays because GCC marks the register
as used at the entry.

The bytes do not show which global retail tested. `gCurrentBlock` is a guess, and any global that is
reached through the GOT is expected to give the same bytes. The source may also have had different calls that
a macro made equal.

## History before the match

Symbol `_Z13MyGlitchAllocjN6glitch6memory13E_MEMORY_HINTEPKci`, unit `tu-memory`. The ledger counts 9 attempts, so it is over the limit.
No saved text of those attempts was found in this branch.

## Diagnosis r21-d22 (no form compiled)

Retail loads the GOT base into r4 and never uses it. Unchanged code of `memory.cpp` shows how such a load survives: when expansion
asks for the PIC register, GCC adds a `use` of it at the entry, and this keeps the load even if every real use disappears later.
That the base is in r4 and not in a scratch register suggests that a use still existed when registers were allocated.

Hypothesis (low confidence, not a proposal): the source tests a global and makes the same `CustomAlloc` call in both arms. The two
calls are merged late, and the test and its load are deleted after that.
