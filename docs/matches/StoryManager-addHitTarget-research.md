# StoryManager::addHitTarget (0x2ce5b0, 98 B): research record

## Update 2026-12-25: matched (round 29)

`addHitTarget` is selected in `tu-story-manager`. The growth clone it waited for (0x2ce408, 94 bytes, library code,
no credit) is now also byte-equal and listed as a `verified` local extra in place of the empty stand-in.
The unit uses `-finline-limit=72`.

Starting point: the third extra form (`StoryManagerAddHitTarget-3.patch`), where `addHitTarget` was already equal
and the clone had 102 bytes. Cause of the 8 extra bytes, from the `final_cleanup`, `expand` and `ira` dumps:

- `newFinish + 8` has one use, the store after `CustomFree`. GCC expands it there (TER), so `newFinish` itself
  lives across the call, needs a saved register, and pushes the byte count into sl. Retail computes the
  increment before the call; r6 holds first `value` and then the new finish.
- TER works inside one basic block. An inlined user-written constructor leaves a label that ends the block.
  `GameAllocator() {}` for the temporary that calls `deallocate` puts this label between the increment and the call.

| Attempt (round 29) | Clone | addHitTarget |
|---|---|---|
| 1. copy-construct the new element through an inline helper | 102 B, same bytes as before | equal |
| 2. `new (newFinish) T(value)` in the loop | 102 B, the label lands before the increment | equal |
| 3. `GameAllocator() {}` | 94 B, equal | equal |

Attempts: 6 at first, 3 extra ones allowed by the project owner, 3 in round 29 (12 in total). The clone had about 12 earlier
forms of its own (second part below). The patches named below were removed with the match; they are in the Git history.

# Earlier notes: addHitTarget

## addHitTarget (6 attempts)
STLport push_back with inlined _M_insert_overflow. With `length = 1; if (oldSize) length = oldSize;
length += oldSize;` and a cached `position = finish`, only differences are: growth temp lives in r7
(retail r2), and the `if (bytes) memmove` copy is placed out of line (retail inline, +2 bytes).
Tried: ternary (folds to size*2), max(old,1), max(1,old), explicit if, copy as ternary/if.
Next: the real STLport __copy_trivial / _M_insert_overflow structure with __true_type dispatch.

## addHitTarget: diagnosis, round 20 (2026-12-24, r20-regs2), nothing compiled

The attempt count is unchanged (6, used up). Both differences have a cause.

1. **Growth value in r7 instead of r2.** Same as in `Player::addPhotoTarget`: the full
   `_M_insert_overflow` of `src/game/world/Metro.cpp`, defined outside the class, gives r2.
2. **memmove out of line instead of in line.** The copy helper has two predictions. In its own body
   the early return and the call heuristics combine to 39% for the call. When GCC inlines the helper
   *early*, only the call heuristic applies and the call gets 29%. Block reordering keeps the call in
   line from one third upwards. GCC inlines the helper early only while the growth of all its callers
   stays small.

**Evidence.** A snippet with unrelated classes and one copy helper on `void*`, compiled with
`-finline-limit=72`. With two or four uses of the helper the call is out of line (29%). With eight uses it
is in line (39%), and the code is retail's: `cmp; beq; adds r2; blx memmove; adds r0,r0,rN; adds rN,r0,#0;
stmia`. With the default limit the call stays out of line even with sixteen uses. The unit has the uses:
two element types, two copies in each growth function, and the erase calls. The retail clone of the growth
function also needs `-finline-limit=72` (see StoryManagerAddTargets.md).

**Proposed form (not compiled):** `tu-story-manager` with `-finline-limit=72`; the vector of Metro.cpp for
all three lists, with one shared helper used by both growth functions and by `erase`:

    inline void* __copy_trivial(const void* first, const void* last, void* result)
    {
        const size_t count = (const char*)last - (const char*)first;
        return count ? (void*)((char*)memmove(result, first, count) + count) : result;
    }

and `hitTargets.push_back(object);` as the body.

**Prediction.** 98 bytes, both differences covered, and the growth clone at 0x2ce408 gets its block layout
without `__builtin_expect`. Confidence about 60%: the number of uses at which GCC changes its mind lies
between five and eight, and the exact remove functions have the call out of line, so they may change.
The same mechanism may replace the hint in `updateHitList`.

## addHitTarget: extra attempt (allowed by the project owner on 2026-12-24), not integrated

The proposed form was compiled once with `-finline-limit=72`. It is saved as `StoryManagerAddHitTarget.patch`, for
`src/game/missions/StoryManager.cpp`. In the object, `addHitTarget` has retail's 98 bytes apart from the unlinked
call targets, and `removeHitTarget` and `removeEscapeTarget` stay the same. `addEscapeTarget` and `addProtectTarget`, which match
today, change: Metro's `push_back` stores with `*finish = value`, and these two need `new (finish) T(value)`.
The attempt was allowed on the condition that no matched function changes, so the file was restored and nothing is
counted.

Next step, not compiled: keep the current `new (finish) T(value)` push_back for `TargetEntry` and use Metro's for the
pointer list. The growth clone at 0x2ce408 comes out as `_M_insert_overflow...clone.1` with 102 bytes, against 94 in retail.

## addHitTarget: second extra attempt (allowed by the project owner on 2026-12-24), not kept

`StoryManagerAddHitTarget-2.patch` gives only the hit list the new vector and leaves the `TargetEntry` lists as they
are. Compiled once with `-finline-limit=72`: 100 bytes against 98. All other functions of the file keep their size.
The registers are right, but the memmove call is out of line again.

This agrees with the diagnosis. The shared `__copy_trivial` must have enough uses for GCC to keep the call in line.
The first extra form used it for both element types and got it in line; this form uses it only for the hit list.
So the `TargetEntry` lists also have to use the shared helper, in their growth and erase functions.

Next step, not compiled: the first extra form (`StoryManagerAddHitTarget.patch`) with one change, `new (finish) T(value)`
instead of `*finish = value` in `push_back` for `TargetEntry`. The growth clone it calls is 102 bytes against 94 in
retail, so the unit has to declare it as an uncounted stand-in, as it does now for the empty one.

## addHitTarget: third extra attempt (allowed by the project owner on 2026-12-24), object match, not integrated

`StoryManagerAddHitTarget-3.patch` is the first extra form with in-place construction for `TargetEntry` in
`push_back`. Compiled once with `-finline-limit=72`. In the object, `addHitTarget` (98 bytes) and the five other
functions that use the lists have retail's instructions, apart from unlinked call targets. It was not linked or
verified.

It cannot be selected yet. `addEscapeTarget` and `addProtectTarget` now call the real growth clone, which is 102 bytes
against 94 at 0x2ce408, and the verifier accepts a local extra only when it is no larger than its retail function. The
old empty stand-in does not help: without the clone the shared `__copy_trivial` loses two uses, and `addHitTarget` depends on them.
So `addHitTarget` now waits only for a growth clone of at most 94 bytes. The clone differs in one respect: ours keeps the
byte count in sl and saves two high registers (see StoryManagerAddTargets.md for its earlier forms).


# Earlier notes: addEscapeTarget, addProtectTarget and the growth clone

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

`addHitTarget` (see StoryManager-updateHitList-research.md) inlines the same STLport function and shows the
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
