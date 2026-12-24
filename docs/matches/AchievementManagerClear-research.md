# AchievementManager::clear

Update 2026-12-25 (round 29, r29-w8): matched. `AchievementManager::clear` (0x2cdadc, 216 bytes) is in
`src/game/meta/Achievements.cpp`, unit `tu-achievements`, which is exact with 76 functions. Four attempts in this visit, 10 in all.

Causes of the old differences:

1. The `Stat` and `AchievementRule` destructors are called in retail and the `Achievement` destructor is inlined
   (`delete[] rules; rules = 0;`). The first two are marked `noinline` in the source, because GCC inlines them otherwise.
   Whether the original had this attribute is not known.
2. The base pointer stays in r0 only when the first value range pass does not replace the later copy of the array pointer by the loop
   pointer. The replacement is missing when `clear` is compiled at the end of the file, behind the static initializer, which is also
   where retail has it (0x2cda68 initializer, 0x2cdadc clear, 0x2cdc0c init). With `delete[]` written out, `clear` is compiled right
   after the destructors. With a `SafeDeleteArray` template it is compiled at the end, because the instances are made at the end of
   the file, and all three loops then have retail's registers.

Why the late position stops the replacement inside the pass is not known; the dumps show the same ranges in both cases.

Forms compiled in this visit:

| Form | Size | Result |
|---|---|---|
| `delete[]` written out, destructors as they were | 228 | destructors inlined; the pass replaces nothing, third loop right |
| the same, two destructors `noinline` | 200 | calls right, all three loops with the pointer in r3 |
| the same, `clear` written behind `init` | 216 | still compiled early, pointer in r3 |
| `SafeDeleteArray` template, two destructors `noinline` | 216 | exact |

The rest of this file is the earlier research.

## AchievementManager::clear (nonmatching)

- Symbol: `_ZN18AchievementManager5clearEv`, 0x2cdadc (Thumb 0x2cdadd), 216 bytes.
- Source: `AchievementClear.cpp`. Flags: the usual Thumb GOT flags, mode `miami_got_generic_v1`.
- Best form: plain `delete[] s_x; s_x = 0;` for each array, plus an inline `Achievement` destructor `if (rules) { delete[] rules; rules = 0; }`. It builds to 208 bytes against 216 in retail, with 133 non-relocation bytes different.
- Remaining difference: register allocation in the array-cookie prologue. Retail loads each array pointer into r0 (`subs r3,r0,#4` ... `adds r5,r0,r5`), keeps r8 for the zero and pushes {r4-r7, lr}. GCC keeps the pointer in r3, computes the end in r0 and then copies it.
- 6 forms tried, the per-function budget: a `SafeDeleteArray(T*&)` template with and without an inner null check, plain delete with and without an outer `if`, and the inner check written inline or through the template.
- Next idea: the order in which the three arrays are deleted, or `Stat`/`AchievementRule` destructors that are not trivial, may change register pressure. Retail reloads the base pointer from the GOT on every loop iteration, as both forms here already do.

## Diagnosis, round 20 (2026-12-24, r20-regs2): one of two differences explained, nothing compiled

This note and its source come from the legacy-b worker. The attempt count stays at 6 (used up).

**1. The achievement loop (explained).** The saved destructor stores the zero only when `rules` was not
null. Retail stores it always: the `beq` at +0xa2 goes to `mov r3,r8; str r3,[r5,#8]`. The destructor is
`~Achievement() { delete[] rules; rules = 0; }`. A snippet with an unrelated class shows that GCC then
keeps the zero in a saved register and stores it on both paths.

**2. The base pointer in r0 (not explained).** Retail loads every array pointer into r0 and computes the
end directly into r5; ours has the pointer in r3 and the end in r0 with a copy. In the dumps of a plain
`delete[]` of a global array the pointer that goes to `operator delete[]` after the loop is replaced by the
loop variable, because the loop ends when the two are equal. End and pointer then share one register.
The exact `Data::Behavior::read` (0x2c92ec) has retail's shape (`subs r3,r0,#4; ... cmp r0,r5`): there the
pointer loaded again from the member survives until the last dominator pass, and the pointer and the
reloaded pointer share r0. The source of both is the same `if (p) delete[] p;`. Snippets with a global, a
static member, a member, a virtual destructor, a test before the delete and code before it all give r3, so
what keeps the replacement from happening in `read` is still open. It looks like the first value range
pass; that is where to go on.

No complete form can be proposed. A form with only the first change will still differ.

## Diagnosis, round 21 (2026-12-24, r21-d16): where the base pointer is lost

Only the saved form and the unit of the exact `Data::Behavior::read` were compiled, unchanged.

- The load of the array pointer in the loop test (`D_base`) and the running pointer (`D_cur`) are equal behind the loop.
  In both functions the first value range pass gives the later copy of `D_base` the range `[D_cur, D_cur]`. In `clear` it then
  replaces the copy by `D_cur` (`operator delete[](D_cur - 8)`); in `read` it keeps `D_base`. Nothing before that pass differs: the
  same statements and the same ranges are in both dumps.
- When the header is copied, the PHI behind the loop therefore gets the end address on the entry edge here and the
  loaded base pointer in `read`. The second value shares r0 with the first load, which is retail's code.
- So the difference is whether the pass accepts the substitution, not the shape of the loop. Points-to data do not explain it:
  neither pointer has a name tag in `read`. Still open.

Free recheck 2026-12-25 (not counted): `AchievementClear.cpp` in today's `tu-achievements`: 228/216, 181 differing bytes.
