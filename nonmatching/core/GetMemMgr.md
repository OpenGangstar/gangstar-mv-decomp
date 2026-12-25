# GetMemMgr (0x28125c, 348 B), nonmatching

Source: `GetMemMgr.cpp`. It needs `-fno-data-sections`, because the
guard and sMemMgr form one `.bss` block (retail puts the guard at
0x681098 and the object at 0x68109c). The function also uses:
- the function-local static `sMemMgr` with its guard;
- `__cxa_guard_acquire` and `__cxa_guard_release`;
- `__aeabi_atexit` with MemMgr's D1 and `__dso_handle`;
- the inline MemMgr constructor, whose pool loop calls malloc,
  create_mspace_with_base and glf::Console::Println.

The harness was not run. Local opcode diff: 145 against 143
instructions, 100 lines. The block layout and the call sequence match.
Register allocation does not:

| Value | Retail | Ours |
| --- | --- | --- |
| PIC base | r6 | r4 |
| Reserved total | r7 | r6 |
| Zero for the counter stores | r5 (from `ands`) | r6 |

Ours also copies the loop's initial zero through r8, which accounts for
the two extra instructions.

Variants tried:
- reordered local declarations: 110 lines;
- the pool loop moved into a separate inline member: 100 lines.

## Inside memory.cpp (r6-init)

`GetMemMgrTranslationUnit.cpp` is the whole `src/game/core/memory.cpp` with GetMemMgr, the header
static `glitch::ps::vHalf` and the globals of the file. Build it as `tu-memory`, with
`-fno-data-sections` in place of `-fdata-sections`. Two more forms were tried, so 5 of 6 attempts are
used:

- a `while` loop with a `min_` helper, and the failed malloc in the `else` branch: 352 bytes;
- a `do`/`while` loop with `continue` after a failed malloc, divisions in place of reciprocals, and a
  reference to the new arena (the source here): 352 bytes, the same instructions.

The register differences are those of the table above. Retail also loads the initial zero of the
reserved total straight into r7. Ours loads it into r2 and copies it to r6.

## Static initializer of memory.cpp (0x2816d0, 84 bytes)

It waits for GetMemMgr. Retail reaches `vHalf` through a section anchor 128 bytes into `.bss`, because
the guard and `sMemMgr` of GetMemMgr come first in the block. With the source here the object has the
retail `.bss` order (guard, `sMemMgr`, `vHalf`, `pTemp`, `gNumBlocks`, `gBlocks`, `gCurrentBlock`,
`gMemoryMutex`, `g_useDlMalloc`), and the initializer has the 84 bytes and
the instructions of retail. It was not proven in a link.

## Block frequencies (r19-less, saved form recompiled unchanged, still 5 of 6)

The MemMgr constructor is already copied by the late inliner. The frequencies are 10000 at the entry, 3898 at the
guard, 1519 in the constructor, 927 before the pool loop and 6620 in the loop. Retail gives the first registers to
the guard address, the zero, the GOT base and the reserved total, so its loop must weigh less against the
constructor. A pool loop in its own helper, still a call when branches are predicted, would run at about 4230.
With one caller the early inliner takes such a helper, which is why the variant above changed nothing. The early
inliner declines a helper that has two callers and is large enough (see
`../rendering/GS3DStuffFlushBufferedLines.md`), but no second user of this loop is known. West Coast Hustle has no
counterpart.

## Round 29 (r29-w7, no new attempt, still 5 of 6)

The constructor alone was read in the profile dump. The only prediction on `if (g_useDlMalloc)` is the early return, 61%
towards the loop. A second prediction of 29% for the same edge would give 39%, and with it a loop frequency of about 4237,
which is what retail's registers need. GCC adds that prediction only when the block directly after the test contains a call with side
effects. In every form so far that block is the empty preheader of the pool loop, and `malloc` comes after the size has been
limited. Retail also enters the loop at the size computation, so a loop that calls `malloc` first is ruled out. What remains is a
helper around the pool loop that the early inliner declines, which needs a second caller that has not been found. The last attempt
is kept for that.

## Round 31 (r31-w6): read again, no form compiled, still 5 of 6

`vHalf`'s initializer (0x2816d0) can only be linked when GetMemMgr is in the unit, because its section anchor counts the guard and `sMemMgr`. It stays open with this function.
One more way for a helper to stay a call until the branch estimates are made is now proved (`docs/matches/CustomSkyBoxSetTex-research.md`): an inline member whose
size is above the single-function limit when the early inliner sees it, called with a constant argument, so that the constant pass makes a local copy that is inlined later. For the pool loop this
would need about 450 counted statements at this unit's flags, so it does not apply here.

## Round 32 (r32-w8, 2026-12-25): forms 6 and 7, 7 attempts in total

Both forms start from `GetMemMgrTranslationUnit.cpp` in `tu-memory` with `-fno-data-sections`. Neither is better, so the saved source is
unchanged. It was rebuilt first without a change: 352/348 bytes, 229 differing bytes.

| Attempt | Form | Size | Differing bytes |
|---|---|---|---|
| 6 | the pool loop in an inline member `ReserveArenas()`, constructor `if (g_useDlMalloc) ReserveArenas();` | 356/348 | 240 |
| 7 | as 6, with an inferred scope object (empty destructor) around the call | 356/348 | 240, the same as form 6 |

This corrects an earlier statement. Inside memory.cpp the helper does stay a call until the branch estimates are made: it has 78 counted
statements, which is too large for the early inliner. No second caller is needed for that. The small constructor that remains is taken by
the early inliner instead, and this changes two other estimates:

| | Saved form | Forms 6 and 7 |
|---|---|---|
| `__cxa_guard_acquire` test, towards the constructor | 39% (call and early return) | 61% (early return only) |
| `if (g_useDlMalloc)`, towards the loop | 61% (early return only) | 29% (call only) |
| frequency of the constructor | 1519 | 2378 |
| frequency of the loop | 6620 | 4925 |

The profile dump of form 7 shows 39% for the test in the constructor's own body, which is the number the earlier rounds asked for. It is
lost because GetMemMgr uses the early inlined copy, where the constructor's return is no longer an early return.

Next step: a form in which the constructor and the helper are both still calls when the branches are predicted. That gives 1519 and about
4230. The constructor without the loop must then be too large for the early inliner, and no evidence for more statements in it is
known. The static initializer (0x2816d0) still waits for this function; it was not attempted.
