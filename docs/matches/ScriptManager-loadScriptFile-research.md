# ScriptManager::loadScriptFile

## Update 2026-12-25: matched (r36-w7, attempt 12)

`_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE` (0x30a2d8, 528 bytes) is exact in `src/game/scripting/ScriptManager.cpp`, unit `tu-script-manager`.

The instructions were right since attempt 11. Only the order of four spill slots differed, and that order follows the summed block frequencies. Three branch
estimates had to change at once. The replay of the slot order gave these windows, and one form was compiled for them:

| Estimate | Before | Needed | Source |
| --- | --- | --- | --- |
| stream test passes | 78.4% | 89.9% gives a window for the next row | a call in the failure arm cancels the call estimate: pointer (85%) and early return (61%) |
| allocation block, behind the likely capacity test | 100% | 51.8 to 57.1% | a second test `level > 0` whose value is constant: 73% and a call, 52.5% |
| read of the command id | 100% | 67 to 70% | a redundant null test around the read: pointer and call, 69.8% |

All three are gone in the final code. The constant and the empty function are members of a struct template with an `extern template` declaration. They are called through a function
pointer parameter of an inline helper, so they stay calls until GCC has estimated the branches, and no symbol is left in the object.

**Inferred source.** The three tests, `ScriptLoadOptions`, `getLevel` and `report` are inferred from the frequencies alone. Retail contains no trace of them. The original
source probably had something with similar estimates, but its spelling is unknown and may be quite different.

Everything below is the research before the match.

## Research before the match (0x30a2d8, 528 B)

Source: `ScriptManagerLoadScriptFile.cpp` (removed after the match), an excerpt for
`src/game/scripting/ScriptManager.cpp` (unit `tu-script-manager` flags). The object is 528 B,
as in retail. Only the numbers of four spill slots differ (nine instructions):

| Value | Retail | GCC |
| --- | --- | --- |
| GOT offset of `s_fileSystemBase` | sp+0x18 | sp+0x24 |
| source file string | sp+0x1c | sp+0x18 |
| `&commandCount` | sp+0x20 | sp+0x1c |
| `&commandCount + 3` | sp+0x24 | sp+0x20 |

GCC seems to order the slots by estimated use frequency, so retail would rate the script loop
lower than GCC does here. Same bytes from: an `if (stream)` body, `new[]`, `valid` declared at
the top or set at the start of each iteration, `valid == true`, a local file system pointer,
and the inverted creator test. Worse: `valid` tested first (532 B), a separate `break` after
`addScript` (532 B), and `valid` in the inner loop condition (540 B).

## Diagnosis r20-regs1: cause measured, no proposal

The saved form was compiled unchanged inside `ScriptManager.cpp` with allocator dumps: 528 bytes and only the four
slots differ. The slots are sorted by reference frequency:

| Value | Frequency |
| --- | --- |
| id mask | 150 |
| `&id + 3` | 91 |
| inner index | 40 |
| type | 34 |
| type + 188 | 21 |
| GOT | 18 |
| source file string | 14 |
| `&commandCount` | 12 |
| `&commandCount + 3` | 9 |
| GOT offset of `s_fileSystemBase` | 8 |

The GOT offset is used once before the script loop; the other three depend on the loop body. Retail needs the
offset to be at least as frequent as the string while the first six keep their order. That requires a loop body about
2.5 times as frequent as the block before it (4.2 times here), and also higher absolute values. A 29% estimate for
the `count > 0` branch would give the ratio, but not the scale: the inner loop would have to run about 7.8 times
instead of 11. No natural form that gives both was found. IRA itself spills all ten values, so a second spill
round is not the explanation.

## Round 29 (2026-12-25): 2 more attempts, 11 in total by the forms listed here, parked

The first section lists nine compiled forms (the saved one, five with the same bytes and three worse).

| Form | Result |
| --- | --- |
| `if (!valid) break;` at the top of the loop body instead of `&& valid` in the condition | 532 bytes; `&commandCount` moves up in the slot order, the loop weight stays |
| `bool valid = scriptCapacity[type] > 0; if (valid) {` | 528 bytes, wrong block order |

The second form is informative. `valid` has another use, so the comparison is not folded into the branch when GCC estimates it, and only
the call heuristic is left: 29 percent instead of 52.5. The slot frequencies become 14 (GOT offset), 14 (string), 12 (`&commandCount`) and
9 (`&commandCount + 3`), which is retail's order for these four. Two things go wrong: the branch is now unlikely, so its body moves
behind the function's end, and `type + 188` (29) falls behind the GOT pointer (30).

So the capacity branch must stay at 50 percent or more, the stream test too, and the entry must still weigh about 0.4 of the
loop body. With both tests near 50 percent (0.5 x 0.5 x 11 x 0.91 = 2.5) all three hold. The current estimates are 78.4 percent
(pointer, call and early return) for the stream and 52.5 percent (opcode and call) for the capacity. What would weaken the first
one without turning it around is not known.

## Round 31 (r31-w6): no form compiled, 11 in total

Both branches must be at least 50 percent, because retail keeps both bodies in line, and their product must be about 0.25 or less. So each has to be
almost exactly 50 percent. The pointer heuristic alone gives the stream test 85 percent, and neither a call in both arms nor a missing early return
brings it below 60. The stream result would therefore have to reach the test as something other than a pointer when GCC estimates it.
A helper that is inlined later and returns `bool` has only the call and the early return left, which is 39 percent and moves the body. No form was justified.

## Round 32 (2026-12-25, r32-w7): no form compiled, 11 attempts in total

The saved form was rebuilt unchanged: 528 bytes, only the four spill slots (sp+0x18 to sp+0x24) differ.

The slots follow the frequency of each spilled pseudo, highest first, and the lower pseudo number on a tie. Counted by block (E entry, A after
the stream test, B behind the swap loop, C allocation, D loop preheader, L loop body, T24 and S10 the two store blocks, Z closing block; each at
least 1), the sums are:

| Pseudo | Sum |
| --- | --- |
| `i` | D + 3L |
| `type` | E + A + C + 2L + Z |
| `type + 188` | 2A + B + L + Z |
| GOT | 5E + C + Z |
| GOT offset | 2E + Z |
| string address | D + L |
| `&commandCount` | D + T24 + S10 |

Retail needs them in the order `i`, `type`, `type + 188`, GOT, GOT offset, string address, `&commandCount`. The smallest solution is E = 7, A = 6,
C = 1, D = 1, L = 19. So the stream test must stay at 80 to 99%, and the loop is entered from about 30% of A. This corrects the
earlier statement that both tests need about 50%.

The finding about conditions that contain a call does not explain this: none of the joined conditions changes E, A or L in this way. A search
over the usual branch estimates found one combination only, with a swap loop that is always entered, and that is not natural source. Next step: a source
form that lowers the loop entry to about 30% while the stream test keeps its estimate.

The later round 32 finding (`const int x = boolCall(); if (x > 0)` gives 86.9% instead of 71%) was checked as well and does not
apply: `open` returns a pointer, and the capacity test compares a loaded int without a call.

## Round 33 (r33-w3): saved form rebuilt with dumps, no new form, 11 in total

528 of 528 bytes; the 9 differing bytes are only the slots sp+0x18 to sp+0x24. The block-layout simulator reproduces the real order, which equals retail's.

With E = entry of the outer loop, A = stream test, C = allocation block, D = after the loop, L = inner command loop, Z = the ends of the function
(all as REG_FREQ, which is the frequency divided by 10 and at least 1), the slot weights are:

| Value | Weight | Now |
|---|---|---|
| `type` | E + A + C + 2L + Z | first |
| `type + 188` | 2A + B + L + Z | |
| GOT base | 5E + C + Z | |
| GOT offset | 2E + Z | |

- Retail's order needs E 70 to 79, A 60 to 69, C 10 to 19 and L 190 to 199. The allocation block must run in 27 to 32 percent of the A cases, but the edge into it
  must be 52.5 to 85 percent for the layout; with a real 29 percent edge the block moves out of line. A joined second test behind `capacity > 0` could do that.
- The scale has to change too. The innermost swap loop fixes it: swap probability times inner iterations must be about 50.2 to 52.6 and is 75.2 now
  (61 percent swap, 11.1 iterations). No combination with L = 133, 162 or 207 (swap at 61, 50 and 39 percent) has a solution.
- Tools of ROUND33.md: a redundant test or a joined int can only correct C. An early return, `extern template` or a late helper was calculated for the
  swap loop and gives 61, 50 or 39 percent, which all fail. Cases, constructors and operand-order tools do not touch the loop.

Next step: a source form that makes the inner command loop or its swap colder (about 42 percent swap, or 0.868 instead of 0.912 to continue the loop). A guard alone is not enough.

Call targets of the saved form checked against retail on 2026-12-25: 9 of 9 agree.

## Round 34 (r34-w3): saved form rebuilt, no new form, 11 in total

528 of 528 bytes, 9 bytes differ, all in the slots sp+0x18 to sp+0x24, and all 9 call targets agree.

New tool checked: a helper that tests its pointer argument for null and returns it hides the call behind the pointer, so a null test loses its call estimate (proved by
`CGameFactory::createMaterial`). Here it could only make the stream test more likely. Round 33 already has that test in its range (A 60 to 69 of E 70 to 79) and needs a
colder inner loop, which the helper does not touch. The other tools of ROUND34.md are answered in round 33. No form was justified.

## Round 35 (r35-w2): saved form rebuilt with dumps, no new form, 11 in total

528 of 528 bytes, 9 bytes differ in the same four slots, and all 9 call targets agree.

- The finding from `GS3DStuff::checkVehicleProximity` (an SSA name more or less moves stack slots) was checked and does not apply. These slots are spilled allocnos,
  which are sorted by their summed frequency; no two of the four are tied, so names and pseudo numbers have no influence.
- Correction for the "swap loop": it is the byte swap in `FromLittleEndian`. It is folded away, but only after the inliner has used it. As the hottest block of the function
  it is limited to 10000, and that scales everything else down. Per command it counts 0.61 (early return in the helper) x 11.1 (loop) x 0.97 (behind the loop test).
  The command loop runs 11.4 times.
- With the rates of the dump, retail's order needs all of this at once: the read of the command id must be reached in about 70 percent of the commands (or the swap must be that much colder),
  the stream test must pass 83 percent or more (78.4 now), and the allocation block must have about 29 percent of the stream block (52.5 now) while its edge stays likely.
- A null test of the stream inside `ReadField` would be folded away and lowers the swap, but it gives 78 percent because the helper has an early return, not 70, and it changes
  neither of the other two rates. So one inferred test is not enough, and three independent ones have no support in the listing. No form was justified.
