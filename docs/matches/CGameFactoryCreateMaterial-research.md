# CGameFactory::createMaterial (0x2daeec, 1064 bytes)

## Update 2026-12-25: matched

`CGameFactory::createMaterial` (0x2daeec, 1064 bytes) is exact in `tu-cgame-factory`, together with every other selected
function of the unit. It took 17 forms in all, four of them in this visit (round 34). The rest of this file is the older history;
its patch is no longer kept.

Forms of this visit, on the file and flags of the older patch (lines as counted in round 33):

| # | Change against form 10 | Size | Lines |
| --- | --- | ---: | ---: |
| 14 | Two locals in `size()`, `finish - begin()` in `find`, `if (transparent) continue;`, `extern template` for `intrusive_ptr<ITexture>` | 1080 | 244 |
| 15 | Form 13 with `do ... while (++i < 3)` and the null check of form 16 | 1068 | 135 |
| 16 | Form 10 with the two locals, `finish - begin()` in `find` and a null check in front of `setParameter` | 1060 | 19 |
| 17 | As 16, with the texture pointer in a named local in the second loop | 1064 | 0 |

What decided it:

- `checkedPointer(...)` in `setParamIfPresent` returns its argument and leaves no instruction, but it ends the block in front of the
  `setParameter` call. The parameter-id tests then have 72 instead of 51 percent. The address of `result` costs 2296 instead of 2104 and
  keeps fp against the pointer into the name list (2208), while the search loop keeps the weight 729 that puts the texture name before the index.
  The helper is inferred: only the registers show it. The exact `setParamIfPresent<SColor>` keeps its bytes.
- Form 16 differed only in sl and r8 inside the search loop. The texture pointer, the index and the byte offset have the same cost there, so
  their pseudo numbers decide. A compiler temporary gets a higher number than a named local, so the texture has to be a named local.
- The operand order of the empty test follows from the two locals in `size()`, as round 33 predicted.

Unit:

- `-fstack-protector` and `-finline-limit=72` are new flags of the unit. Retail calls `__stack_chk_fail` here. Without the limit the
  function has 1388 bytes. All other functions of the unit are exact with both flags.
- `std::map::operator[]`, written as in STLport, gives retail's 220-byte clone at 0x2dae10. It is a verified local extra without credit.
- The definition stands behind `CGameFactory::createMaterialRenderer`. Elsewhere "fog+lighting" comes first in the string pool.
- `setParamIfPresent<SColor>` has its real caller now and is no longer `kept_weak`.

## Older history

`CGameFactoryCreateMaterial.patch` applied to `src/game/rendering/CGameFactory.cpp` and
`config/android-arm.json` at 15108916 (`git apply`). It adds the function to
`tu-cgame-factory` with the flags `-fstack-protector` and `-finline-limit=72`. Object-level
result (`tryunit --measure`): 1068 bytes against 1064, 138 differing instructions in an
aligned comparison. Every other selected function of the unit keeps `non_reloc_diff=0`.
Nothing was linked and no credit is claimed.

Retail calls an IPA clone of `std::map::operator[]` (0x2dae10, 220 bytes) with the map
argument propagated. `materialForName` stands in for it and has not been compared with it.

Five of six attempts used:
1. 1060 bytes, 261 differing. Plain iterators, `empty()`, name reached through the texture.
2. 1084 bytes, 196 differing. STLport iterators compared with a by-value const iterator; the
   `find` result is then no longer threaded past the `end()` test. A named reference for the
   texture name keeps its address in a register inside the search loop. `size() == 0` loads
   `finish` first, as in retail. The final assignment goes through a named slot reference and
   a temporary, which gives the two four-byte stack objects retail's order.
3. 1072 bytes, 177 differing. STLport's nested `if` in the tree's find.
4. 1068 bytes, 138 differing. `if (texture)` through boost's safe bool, which lowers the
   branch probability (the patch). The static-buffer address is now spilled and fp holds
   first the default name and then `result`, as in retail.
5. 1072 bytes, 103 differing. As 4, but `texture.get()` in the second loop and
   `name == ""`. The second loop's index and name registers are right, `result` is spilled
   again. The empty test compiles to the same comparison.

What is left in form 4:
- Second loop: the index is in r4 and the texture name in r5; retail has the reverse. IRA
  takes the two in order of frequency. Form 5 reverses them, but there the pointer into the
  list of names outranks `result` for fp. A probability between the two forms
  would give both.
- The empty test compares `begin, finish`; retail compares `finish, begin`. GCC puts the
  operand that is marked as a pointer first.
- The stack slots and byte offsets that follow from these two.

## Diagnosis, round 21 (r21-d13, no new attempt)

Form 4 was compiled unchanged from the patch at its base commit: 1068 of 1064 bytes. The sixth attempt is unused, because
no form was found that accounts for all differences.

- The texture test of the second loop has 85 percent in form 4 (block frequency 276 of 325). The loop over the three
  names then has frequency 618 and the outer loop 1364.
- One more difference belongs to the list: the test of the search length in the second loop. Retail compares
  `count, length` and branches with `bhi`; ours compares `length, count` with `bcc`. In our dump `count` is a value
  that partial redundancy elimination made (`prephitmp`), so its SSA version is higher than that of `length`.
- The shift of the three stack slots for `driver`, `this` and the guard offset follows from the registers of the second loop.

## Round 29 (r29-w7, no new attempt, still 5 of 6)

The three remaining differences of form 4 are independent of each other and one attempt is left, so nothing was compiled.
Things that changed around the function:

- The unit now holds both createMaterialRenderer functions, is compiled with `-fno-data-sections`, and has its functions in
  the reverse of the retail address order. The patch was made on 15108916 and has to be redone by hand.
- The names of the search are the shared array `{"alphablend", "ocean", "water", "gloweffects"}`.
- CGameFactory::createMaterialRenderer matched with a search helper that returns a bool, and with a condition that is stored in a bool
  before it is tested. Both change the probability of a test without leaving an instruction. The texture test of the
  second loop (85% in form 4) is the place to try the same.

## Round 30 (r30-w4, attempts 6 to 8, 8 in total)

All three were compiled on the file of the patch, with the flags of the patch. The patch now holds attempt 6.

6. 1068 bytes. The search over the three names is an inline helper that returns a bool (`containsAny`), and the texture
   is tested with `get()`. The length test of the search is now `count, length` with `bhi`, as in retail. The rest is
   as in form 4, 149 differing instructions with the addresses that follow. The helper is inferred.
7. 1080 bytes. The helper as a loop with the condition `i < 3 && !found`. The flag stays in the code, and the length test is
   reversed again. Worse.
8. 1068 bytes. As 6, with `name.end() == name.begin()` for the empty test. The operands are then in retail's order
   (`finish, begin`), but the comparison of two pointers is predicted at 15%, and the block that assigns the default
   name moves to the end of the function. Retail has it behind the first return, so its test is not predicted as cold.

What is left in form 6, with numbers from the IRA dump:
- The registers of the index and of the texture name in the second loop (r4 and r5 are swapped). The two are taken by
  frequency: 409 for the index, about 306 for the name. The name needs about 1.34 times its frequency. The pointer into the
  list has cost 1856 and `result` 2464, so that pointer may grow by at most 1.33. The inner loop alone can therefore
  not account for it, unless `result` is used in a warmer block as well (for example 72% instead of 51% for the
  test of the parameter id).
- The operand order of the empty test, without the pointer heuristic.

## Round 31 (r31-w7, no new attempt, 8 in total)

Attempt 6 was rebuilt unchanged on the file of the patch: 1068 of 1064 bytes, 137 differing lines by another script. In retail the texture name
is in r4 and the pointer into the list of names in r5 (0x210 to 0x288); ours has them exchanged. From the frequencies of the block reordering dump:

- One pass of the inner loop leads to the next with 0.955 * 0.651 = 0.62, so its first block has 599 for 276 entries. To raise the name by 1.34 to about 1.45, the last
  test of the loop has to go round with 69 to 71 percent instead of 65.
- The texture instance of `setParamIfPresent` is entered with 51 percent (NE heuristic and call heuristic together). With a constructor in front of
  the call, which ends the block, only the NE heuristic would count (72 percent) and `result` would become a little more expensive, as the round 30 note asks.

These are calculations. Neither source was found or compiled, and the operand order of the empty test stays open as a third, independent point.

## Round 32 (r32-w7, no new attempt, 8 in total)

Read again against the findings of rounds 31 and 32. The open points are still three independent ones (last test of the inner loop, weight of the texture
instance of `setParamIfPresent`, operand order of the empty test), and no single form was found that settles them. The finding about an int that holds a
bool call and is tested with `> 0` raises a block behind a call and could serve the last test of the inner loop only if the search helper stayed
a call until the profile pass. That was not tested.

## Round 33 (r33-w3, attempts 9 to 13, 13 in total)

The source part of the patch (file of 15108916, flags of the patch, plus `-fno-data-sections` replaced by `-fdata-sections` as at that commit) was rebuilt
unchanged first: 1068 of 1064 bytes, 146 lines in a listing aligned without branch targets and pc offsets. The counts below use the same listing.
The call targets agree with retail (24 of 24) except for `materialForName`, which stands in for retail's clone of `map::operator[]`.

| # | Change against form 6 | Size | Lines |
| --- | --- | ---: | ---: |
| 9 | `size()` returns `end() - begin()` | 1068 | 156 |
| 10 | `size()` with a pointer local `last`; the search loop written in the function behind `if (texture.get())` | 1072 | **108** |
| 11 | `size()` with the locals `last` and `first`; the loop in a helper that takes the texture and returns a flag `found` | 1072 | 125 |
| 12 | As 11, but the helper returns early for a null texture and then calls `containsAny` | 1072 | 146 |
| 13 | As 11 with `if (texture)` and `return true` in the loop; `find` computes `finish - begin()` itself | 1068 | 136 |

Attempt 9 turned out to give the same tree as attempt 8 and brought nothing new. The patch now holds form 10.

**Operand order of the empty test: solved.** In `finish - begin()` the cast of `finish` to int stands in front of the call of `begin()`. The comparison then has a plain int and a
pointer register, and the expander puts the pointer first. With

    C* last = finish;
    const C* first = begin();
    return last - first;

both casts stand behind the call and retail's `finish, begin` order stays (forms 11 to 13). The types `char*` and `const char*` differ, so the test is not
folded to a pointer comparison and keeps its 13.7 percent. Form 10 does not have the second local yet. In `find` the same change
reverses the length test in forms 11 and 12, so `find` should keep `finish - begin()`, as in form 13.

**Registers of the second loop: the condition is now exact.** The factor 1.34 of round 30 is wrong. The allocator orders the texture name and the index by the
sum of their reference frequencies. The index has 408. The name has 56 plus the part inside the search loop. With the frequency h of the first block of the search loop:

| Form | h | Name before index (retail) | `result` keeps fp (retail) |
| --- | ---: | --- | --- |
| 6, 12 | 599 | no | yes |
| 13 | 687 | no | yes |
| 10 | 729 | yes | no |

- The name needs h of at least about 699.
- `result` has cost 2104 and the pointer into the name list about 2080 + 3.05 * (h - 687), both divided by 13. `result` keeps its register only up to h of about 694.
- So no weight of the loop alone gives retail's registers. `result` must also be a little more expensive. If both inlined parameter-id tests
  (texture and float) were entered with 72 instead of 51 percent, its cost would be about 2160 and h could go up to about 710.

h is 2.64 times the weight of the way into the loop, which is 325 times the estimate of the texture test. The window 699 to 710 needs an estimate of 81.5 to 82.8 percent. Estimates seen:
85 (`get()`, loop in the function), 80.1 (safe bool in a late helper), 69.8 (`get()` in front of a helper call), 89.9 (form 11).
Form 12 has 78.4 percent in the helper, but the helper is small enough to be inlined early, and then the caller's 69.8 percent counts.

Next: a form of `setParamIfPresent` whose `setParameter` call is not in the block directly behind the test of the id (72 percent), while the exact SColor instance keeps its bytes.
Then form 10 with the two locals in `size()`, `finish - begin()` in `find`, and a texture test between 81.5 and 82.8 percent. The calculation shows that
either change alone fails. The sixth attempt of this visit was not used because no natural source for the id test was found.
