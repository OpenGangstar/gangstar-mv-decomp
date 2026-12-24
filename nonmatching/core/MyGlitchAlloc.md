# MyGlitchAlloc (0x281648, 24 B): nonmatching

Symbol `_Z13MyGlitchAllocjN6glitch6memory13E_MEMORY_HINTEPKci`, unit `tu-memory`. The ledger counts 9 attempts, so it is over the limit.
No saved text of those attempts was found in this branch.

## Diagnosis r21-d22 (no form compiled)

Retail loads the GOT base into r4 and never uses it. Unchanged code of `memory.cpp` shows how such a load survives: when expansion
asks for the PIC register, GCC adds a `use` of it at the entry, and this keeps the load even if every real use disappears later.
That the base is in r4 and not in a scratch register suggests that a use still existed when registers were allocated.

Hypothesis (low confidence, not a proposal): the source tests a global and makes the same `CustomAlloc` call in both arms. The two
calls are merged late, and the test and its load are deleted after that.
