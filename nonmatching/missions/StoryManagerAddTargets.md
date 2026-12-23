# StoryManager::addEscapeTarget (0x2ce468, 42 B) and addProtectTarget (0x2ce494, 42 B)

**Both functions are selected in `tu-story-manager` since r19 (2026-12-24).** They call an empty,
uncredited stand-in for the growth clone (`insertTargetOverflow`, listed in `local_extras`), as
SpawnPoint.cpp and GS3DStuff.cpp do for their clones. The earlier refusal came from a stand-in with a
body, which was the only user of `CustomAlloc(unsigned int)`. An empty one needs no binding. The clone
itself (0x2ce408) is library code of STLport by `functions.tsv` and stays unmatched; the rest of this
note is about its form.

Both bodies are exact (matched by the legacy-a pool worker, whose unit bound the callee
through an assembler label). They are not in `tu-story-manager` because of that callee.

The callee is the local GCC IPA clone of `vector<pair<LevelObject*, int>, GameAllocator>`'s
`_M_insert_overflow` (`.clone.1`, 0x2ce408, 94 B). It is the only code of the unit that needs
`CustomAlloc(unsigned int)`, so `miami_tu_v1` refuses an unverified stand-in ("extra-only
bindings are allowed only on legacy units"): the clone has to match byte for byte.

| Form of the growth function | Result |
|---|---|
| member template, usual flags | inlined into both callers (124 to 126 B) |
| the same with `-finline-limit=72` (used by eight other units) | GCC makes the clone, callers exact, clone 104 B |
| that with `__builtin_expect` on the memmove test | 102 B, block layout as in retail |
| noinline function with one element at the end folded in | 104 B |
| that with the hint | 102 B |
| that with the hint and `T* const element = newFinish++` (kept) | 92 B, same instructions, other registers |

Loops, `fill_n`, a one-element branch, assignment instead of copy construction, `int`
instead of `unsigned int` byte counts and a separate `length +=` gave no better clone.

## Remaining diff (kept form)

Retail keeps `position` and the byte count in r8 and the new length in r7; the kept form has
them the other way round, and it moves the copy of the new finish up by two instructions.

## Next hypothesis

`addHitTarget` (see StoryManagerTargets.md) inlines the same STLport function and shows the
same two differences, so one correct form of `_M_insert_overflow` should settle all three.
If `addHitTarget` matches first, `CustomAlloc(unsigned int)` is bound by a selected function
and an unverified stand-in becomes acceptable.

## Attempt count (2026-12-24)

The callers are equal in every form where the growth function is a call. What does not match is the growth clone, and it has had at
least 12 forms: the six in the table and the six variants listed under it. That is over the limit of 6, so
the out-of-class `_M_insert_overflow` with the full body (`fillLength == 1`, `!atEnd`) that fixed
MetroManager::init was not compiled here. It is the first thing to try if the user reopens these
functions, together with `-finline-limit=72` on the unit. `addHitTarget` has 6 forms and
is not selected either, so `CustomAlloc(unsigned int)` is still not bound in `tu-story-manager`.
