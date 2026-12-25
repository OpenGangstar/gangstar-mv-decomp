# PhysicAttributes::ComputeShortestPath research

## Update 2026-12-25: matched

Exact in `tu-physic-attributes`: `_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f` (0x2af084, 1984 bytes),
form 28 (first attempt of round 36, 28 in total). GCC's two specialised growth functions are bound as `verified` local extras
(retail `.clone.8` at 0x2a6048 and `.clone.10` at 0x2a6620). They are library code and earn no credit.

The last change: form 24 (the two-argument `AStarNode` constructor sets only the triangle and the region), and the search for the parent
node reads `open.size()` once into `count` instead of in its loop condition. The load was moved out of the loop anyway, so no
instruction changes. But the condition is copied by loop header copying (`070t.ch`), and each statement of the copy takes one released
SSA name. With the size in front of the loop the copy takes seven names less, the parent key becomes the 18th name from the list
instead of the 25th, and that is 531. It is above the loaded value (406), so `fold` writes `loaded == key` as retail has it. The result was
predicted from the saved `ch` dump of form 24. With form 26, whose list is shorter at the front, the 18th name would be 148 and the order would stay wrong.

That retail's source has this local is an inference from the operand order; no other trace of it exists.

The text below is the earlier history. The inactive source it mentions was removed.

**Current state (round 35, 2026-12-25, 27 attempts in total):** the patch holds attempt 26, 1,984 of 1,984 bytes with **one**
byte different (0x2af55a, `cmp r6, r1` against retail `cmp r1, r6`). The two library clones it calls are byte-exact and
produced by GCC itself. Read "Round 35" at the end first, then "Round 34".

Inactive patch against `src/game/world/PhysicAttributes.cpp` for
`_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f`
(0x2af084, 1984 bytes). No credit. The function is complete: every call, field offset,
constant and branch of the retail listing has a counterpart.

Measured on the object file, not linked: 1960 bytes against 1984, 903 instructions against
913, opcode similarity 0.660. The frame size (484) agrees.

## Facts

- A* over the triangle neighbour tables. Tables 0 to 2 hold the neighbour of each edge, 3 to
  5 its region, 6 the search status: `m_AStarStatusIncrement + 1` is open, `+ 2` is closed,
  and the counter grows by 3 per search.
- `AStarNode` (24 bytes): surface, region, parent surface, parent region (ushort), cost
  (float, +8), path cost (float, +12), three ushorts at +16 to +20, the last one 0xffff.
- Its equality is `surface == && region ==`; GCC folds the two ushort compares into one word
  compare. A hand-written word compare gives different induction variables.
- The goal is a default `PhysicInfo`, not one made from `target`, and the path walk reads
  `closed[-1]`. Both are retail behaviour, so the function never finds a real path.
- The last float argument is unused.
- Library callees: the clones at 0x2a6048 (`_M_insert_overflow_aux`, fill count 1) and
  0x2a6620 (`_M_fill_insert_aux`, count 1), and `stlp_priv::__copy` at 0x2a5508. The patch only
  declares them. A linked match needs verified stand-ins.
- Ghidra gave the control flow, the calls and the constants correctly. It shifted the
  arguments of the calls that return a structure through a hidden pointer.

## Attempts (6 of 6; the last one is described at the end)

1. List operations written out by hand: 2092 bytes, similarity 0.23.
2. Named search keys and a loop with break: 1922 bytes, 0.495, frame as retail.
3. Signed index compared as unsigned: 1952 bytes, 0.502.
4. Field-by-field `operator==`: 1956 bytes, 0.560. The open-list search inside the edge loop
   then agrees.
5. `while (found == -1 && open.size() != 0)`: 1960 bytes, 0.660.

The patch was later repaired for the current source, which now names the `AStarNode` fields
and declares `FindLowerCostNode`. The body is still form 5: recompiled, it gives the same 0.66
similarity. The sixth attempt is unused, because no prediction explains all differences below.

## Remaining differences

With a known cause in the compiler dumps of form 5:

- Retail indexes the goal search and the parent search with a byte offset (`[base + offset]`,
  offset from 24, += 24); this source gets a moving pointer. In both loops `i * 24` has a
  single use, the element address, so ivopts gives the pointer candidate use cost 0. In the
  open-list search inside the edge loop `i * 24` stays live after the loop, the offset
  candidate wins, and the code agrees with retail. Retail must have had a second use in the
  other two loops, but no trace of one is left in its code.
- Retail places the goal search loop out of line at the end of the function (0x2af7ae), so
  its estimated frequency is lower than here. Here the loop comes from the inlined `find`
  helper, with frequencies scaled from the helper's own profile. A loop written directly in the
  `while` body would be estimated in place. This is a hypothesis, not tested.

Without a known cause:

- Registers from the prologue on: retail has `this` in sl, the index in r7, zero in r6 and the
  closed list in fp; ours r6, sl, r8 and r7.
- Stack slots: the second centre, the goal address and `this` are at sp+64, +68 and +108 in
  retail, at +68, +64 and +96 here.
- In the edge loop retail loads the region of the current node before its surface. The order
  of the node field stores and of the goal's region and surface loads differs too.
- After the edge loop retail loads the start of the open list before its finish, and the
  parent search keeps start in r0 and finish in r9. Ours is the other way round in both.

Ruled out:

- Live range shrinking (`128t.lrs`) skips every region of form 5; the largest block has 21
  statements against a minimum of 39.
- Partial redundancy elimination of `step * 24` over the path walk as the second use: retail
  computes the product again at 0x2af4f2.
- A reload of the list start inside the loops: it is removed before ivopts.
- An effect on other functions. Earlier forms changed 109 bytes of
  `CollisionMesh::intersectLine`. On the current source the object code of `intersectLine` and
  of all other functions of the unit is the same with and without the patch.

## Next hypothesis

Find a natural source form that uses `i * 24` a second time in the goal and parent searches,
with the goal search written directly in the `while` body. It also has to explain the prologue
registers before the last attempt is worth using.

## Round 21 (r21-d14, no attempt used)

The matched West Coast Hustle counterpart was compared again. It reaches its layout and registers with hints that create no code, which
are not ordinary source. No natural form was found that gives the same effect. The last attempt stays unused. Attempts: 5 of 6.

Free recheck 2026-12-25 (not counted): `PhysicComputeShortestPath.patch` in today's `tu-physic-attributes`: 1960/1984 bytes, 1587 differing bytes.

## Attempt 6, 2026-12-25 (parked, 6 of 6)

Form 6 is form 5 with the elements of the lists read through `operator[]`, as STLport's vector does,
in place of `start[i]`. The patch in this folder is now form 6 and applies to today's unit. Size
1,950 bytes against 1,984; 1,587 bytes differ before linking, as in form 5, and the aligned listing
has 623 differing lines against 639.

- Confirmed cause: `simple_iv` in GCC 4.4 does not accept a value of reference type. The element
  address returned by `operator[]` is a reference, so the induction variable pass sees only
  `i * 24` and keeps the byte offset. The `ivopts` dump of form 6 has the offset (+= 24) in the goal
  search and in the parent search too, as retail has. No second use of `i * 24` is needed; the
  hypothesis above is withdrawn. AddCollisionShapes shows the same rule from the other side.
- Not changed: the prologue registers (retail `this` in sl, index in r7, zero in r6; ours r6, sl
  and r8), the two swapped stack slots at sp+64 and sp+68, and the place of the goal search loop.
- Next: find why the goal search is colder in retail. The searches here are an inlined `find`
  member; a goal search written directly in the `while` body was not compiled.

## Round 30, 2026-12-25 (attempts 7 to 12, parked, 12 in total)

The patch in this folder is now form 12: 1,992 bytes against 1,984, 893 bytes differ before linking
(form 6: 1,587). The aligned listing has 108 marked lines against 454. The first 0x3a8 bytes
(prologue, start node, main loop, edge loop up to the new node) agree except for branch and literal
offsets, and so do the instructions of the path walk except for one swapped compare.

| Form | Change | Size | Differing bytes | Marked lines |
| --- | --- | ---: | ---: | ---: |
| 7 | Goal search written in the `while` body with `found = i; break;`; parent key built inside its search loop | 2,040 | 1,645 | 478 |
| 8 | Both searches direct, each result in a new local `position` that starts at -1 | 1,944 | 1,572 | 437 |
| 9 | Goal search sets `found = -1` before the loop and `found = i` in it; parent key named before its loop | 1,984 | 1,213 | 318 |
| 10 | Form 9, walk as `do ... while (step != -1 && step != found)` under `if (found != -1)` | 2,012 | 1,557 | 347 |
| 11 | Form 9, walk under `if (found != -1)`, still `while (step != -1)` with a `break` | 1,992 | 918 | 120 |
| 12 | Form 11 without the local `triangle`: the division is written in each index | 1,992 | 893 | 108 |

Causes seen in the dumps:

- The result must be written to `found` itself. The copy from a second variable, or from an inlined
  `find`, keeps the PHI block alive in `mergephi1`. The inner loop then predicts 10 iterations. Without
  the copy its exits go straight to the outer header, the "loop branch" heuristic gives 14 %, and the
  search loop moves to the end of the function as in retail. This confirms the hypothesis on the
  frequency, but not its reason: a direct loop with a second variable (form 8) has the same profile as `find`.
- Retail stores the parent key after the size test. The `sink` pass does that only when a failed
  search has already been threaded to the exit. With the walk under `if (found != -1)` it is
  (form 11), and with form 9 it is not. The two stores also bring the prologue registers in line.
- The `&&` in form 10 became a stored bool (`subs`/`sbcs`), which retail does not have.
- Writing the division in the index loads the region of the current node before its surface, as retail does.

Remaining differences, starting at 0x2af42c:

- New node in the edge loop: retail stores the zeros at +16 and +18 before the cost at +8, both from r3.
  Here the cost and the path cost come first and the zeros use r0 and r2. These are reload registers,
  which reload hands out in rotation, so the register differences up to the end of the edge loop and in
  the goal key, the `m_pathLength` store and the open node branch probably follow from this one place (not proved).
- First destructor of the open list: when the list is empty retail keeps the finish pointer, here it
  is the start pointer (`adds r3, r0, #0`). `dom2` replaces the finish by the start on the equal edge.
  `uncprop` undoes that only if the finish has the variable of the destructor's iterator, and here it is
  a temporary of `pre`. The order in which `pre` inserts the two loads may decide this (not tested).

Next: explain the order of the stores of the new node, with the constructor's use for the start node
(which agrees) as a check. No form was compiled for it.

## Round 31, 2026-12-25 (attempt 13, parked, 13 in total)

- 13: `found = -1` and `step = -1` set before the key is built, and the parent key read from `closed[step]`. This explains the odd
  `closed[-1]` of retail as an ordinary mistake (the result variable is reset before its old value is used). The object code is the
  same as form 12: 1,992 bytes, 893 different. It is the more natural source and should be kept in the next form.

Cause of the first difference (0x2af42c), from the `loop2_invariant` dump of form 12: the pass hoists eight invariants out of the edge
loop. The eighth and last is the zero for the fields at +16 and +18 of the new node. It is then spilled and comes back
through reload in r0 and r2. In retail this zero is a pseudo of the block in r3, so retail hoists only seven. The pass
stops when `registers used in the loop + hoisted registers` reaches its limit. One more register that the edge loop uses and
does not set would therefore give retail's code there. Ours uses these: `mode`, `mode * 4`, the address of `target`, the address of
`current`, the address of `open`, the GOT base, the GOT offsets of `s_neighbors` and `m_AStarStatusIncrement`, and the two loop counters.

The last two differences (the compare in the parent search and the finish pointer in the first destructor) both depend on the order of
SSA versions. In `dom2` the finish pointer survives in the PHI only if its version is higher than that of the start pointer.

Next: find a natural use of a further outside value in the edge loop.
The patch (form 12) was adapted to the unit after the destructor match and gives the same 1992 bytes with 893 different.

## Round 32 (r32-w12): attempts 14 to 19, parked, 19 in total

| Form | Change | Size | Differing bytes |
| --- | --- | ---: | ---: |
| 14 | Form 13 with the new-node branch first: `if (state != m_AStarStatusIncrement + 1) { push } else { update }` | 1,984 | 53 |
| 15 | Form 14 with `begin()`, `end()` and `erase(first, last)` in the list class | 1,984 | 53 |
| 16 | Form 15 with the return values of `insert` and `erase` | 1,984 | 53 |
| 17 | Form 15 with a copy constructor in `ReverseIterator` | 1,984 | 1 |
| 18 | Form 17 with `const int state` | 1,984 | 3 |
| 19 (**kept**) | Form 17 with `GameAllocator::deallocate` that only calls `CustomFree`, without a null test | 1,984 | 1 |

Confirmed causes:

- **Order of the two branches.** `loop2_invariant` looks at invariants in dominator order, which follows the source. With the
  new-node branch first, the hoisting limit falls so that the zero of the new node stays in its block, as in retail. This replaces the
  "one more outside value" of round 31. Block layout does not show the source order here, because the probabilities decide it.
- **Reverse iterator with a user copy constructor.** STLport's `reverse_iterator` declares one. The class is then passed by
  reference to a temporary, the scalar that replaces it has an unnamed variable, and `copyrename` can give the result of the
  destructor loop the variable of the PRE temporary. `uncprop` then keeps the finish pointer on the equal edge. With a named variable
  (`first$current`) it cannot. A generic snippet shows both results. The path length store and all reload registers followed from
  this one place. The version-order explanation of round 31 for the finish pointer is withdrawn (a snippet refutes it).
- `GameAllocator::deallocate` has no null test in the other matched units (Player.cpp, StateMachine.cpp, MiniMap.cpp). The test in
  this unit was a leftover. All other functions of the unit stay exact with forms 14 to 19.

The last byte: the compare in the parent search. `fold` puts the operand with the lower SSA version first. The loop compares the
loaded value (version 394 in form 19) with the parent key, whose copy from loop header copying (`ch`) gets a reused version (166). Retail needs a
version above that of the loaded value. The names come from the list of released versions: 167 and 166 are followed by 533, 520, 553 and 545, so two or
three more names taken before the parent key, or two or three fewer released before it, give retail's order. The goal search has the same
form and is already right, so its key must stay below its loaded value (360).

Next: a natural change that removes or adds two or three redundant temporaries, for example `*finish = value` or
STLport's `_Copy_Construct` in `push_back`, or `rbegin()` and `rend()` in the destructor. None of these was compiled.

Call targets (`callees.py`): only the modelled helpers differ. `aStarFillInsert` (1) stands for the retail clone
`_M_fill_insert_aux(...).clone.10` and `aStarInsertOverflow` (4) for `_M_insert_overflow_aux(...).clone.8`. A match must first decide how to
name these two calls; the object comparison does not check them.

## Round 34 (r34-w6): attempts 20 to 24, parked, 24 in total

| Form | Change (all 1,984 bytes, the same single byte different) |
| --- | --- |
| 20 | Form 19, `insert` and `erase(first, last)` with STLport's full text: index and returned iterator, destruction loop over the old end |
| 21 | Form 20, list class directly on `GameVectorBase` with its own destructor instead of a derived class |
| 22 | Form 21 with STLport's call levels: `rbegin()`, `rend()`, `_Destroy_Range`, `__destroy_range`, `__destroy_range_aux`, `_Copy_Construct`, `_Destroy` |
| 23 | Form 22 with the open-list search of the edge loop written directly, like the other two. Changes one byte of `CappingCollisionManager::pairExist`, so it is dropped |
| 24 (**kept**) | Form 22 with the real `_M_insert_overflow_aux` and `_M_fill_insert_aux` in place of the two stand-in declarations |

**The clones are settled.** With the full library text of the two growth functions, GCC specialises both for a count of 1. The
results are LOCAL clones equal to retail outside relocations: `_M_insert_overflow_aux(...).clone.2` (296 of 296 bytes, retail `.clone.8` at 0x2a6048)
and `_M_fill_insert_aux(...).clone.3` (316 of 316, retail `.clone.10` at 0x2a6620). A match binds them as `local_extras` with
`retail_name`, `address`, `size` and `verified`, as `tu-spawn-point` does for its clones; the source never spells a clone name. They earn no
credit. `__copy` (0x2a5508), `__copy_backward` (0x2a5560) and `CustomAlloc(unsigned)` (0x2816a8) then need external rows. This was
compared at object level only; tryunit was not run, because the function itself does not match.
Three details mattered: `__uninitialized_fill_n` returns `first + count`, the count stays a parameter, and the
destruction in `_M_insert_overflow_aux` uses the call levels of form 22 (without them one compare had swapped operands).

`GetRandomDestination` changes 4 bytes when the number of declarations in front of it moves its locals across a multiple of 13
(`DECL_UID` order of PHIs). `_M_clear_after_move`, which STLport has, restores it. Check it after every declaration change.

**Where the last byte comes from.** All of this was read from the `copyprop2`, `vrp1` and `ch` dumps of forms 19 to 24:

1. `copyprop2` releases its dead names block by block, each block backwards. The next pass takes them from the end of that list.
2. The first eight go to PHIs. `vrp1` then takes one name for every `ASSERT_EXPR`, ordered by the version of the asserted variable.
3. `vrp1` releases the assertion names again, and loop header copying (`ch`) takes them for its copies. In form 24 the copy of the parent
   key gets the name of the assertion `start == finish` of the first destructor. It is the 33rd or 34th assertion name, 147.
4. Retail needs a name above that of the loaded value (406). The only such names nearby are 477 to 480 and 483, which come from the dead
   temporaries of the inlined `push_back(node)`. They stand 6 to 10 places earlier in the list.

So the source must leave **6 to 10 more redundant names** in `copyprop2` in the blocks behind `open.push_back(node)`: the cost update, the goal
search, the path walk or the destructors. They must be repeated expressions that FRE merges. Values that are never used do not count, because
`ccp1` or `ccp2` removes them earlier. One more `open[i]` leaves about 4 names, one repeated `open.size()` 7, one repeated `s_nodeCost[mode][region]` about 10.
The library part is now known to be right (its clones are exact), so the difference is in the game's own statements.
The advice of round 32 ("two or three names more or fewer") is withdrawn.

`copyprop2` lists the released names with `-fdump-tree-copyprop2-all`, `vrp1` the assertions with `-fdump-tree-vrp1-all`. A new form can be
checked against this count before it is compiled. No statement with that property was found that leaves retail's code unchanged.

## Round 35 (r35-w6): attempts 25 to 27, parked, 27 in total

| Form | Change | Size | Differing bytes |
| --- | --- | ---: | ---: |
| 25 | Form 24 with `(a - b).getLengthSQ()` for `a.getDistanceFromSQ(b)`, as West Coast Hustle has it | 1,988 | 690 |
| 26 (**kept**) | Form 24, the two-argument `AStarNode` constructor sets all nine fields, as West Coast Hustle's does | 1,984 | 1, the same byte |
| 27 | Form 26, path walk as `do ... while (step != -1)` under `if (found != -1)` | 1,984 | 1,125 |

- 25: both helpers are inlined early, so no name is added. The subtraction operator changes the prologue. Excluded.
- 26: the seven extra stores of each search key are dead and removed by `dce1`. No instruction changes, but the key of the parent
  search now has version 402 instead of 147. It must be above the loaded value, 406.
- 27: the key got version 8, exactly as the list below predicts, but the loop estimate falls from 91% to 86% and most registers move.

**Where the name of the key comes from (confirmed by predicting form 27).** Loop header copying (`ch`) takes the names from the top of
the list of released names, last released first. The four destructor loops take 12, the parent search takes 1 + 8 + 4, and the key is
**the 25th name**. At that moment the list is, from the top:

1. The loop-closed copy of `found` (496), then one name for each PHI copy of the walk loop: memory symbols, `parent`, `step`.
2. The PHI names of the main loop header: memory symbols, both keys, `open`, `found` (2).
3. The PHI names of the edge loop header: memory symbols, the first key, `edge` (3).
4. The copies jump threading made of group 3, then of group 2. They have the names of `vrp1`'s assertions.
5. The copy of `retval.356`, `retval.356_8`, `found_514`, then the assertions that threading did not use, last block first.

Names of the groups 2 and 3 (except 2 and 3), `found_514` and the assertions of the first two `push_back` calls are above 406; the others are below.
With `v` separate memory symbols the groups hold v+3, v+3, v+2, v+2 and v+3 names. `v` comes from memory partitioning
(`-fdump-tree-alias-all-details-stats-memsyms`): the limit is 500 virtual operands. Form 24 has 487 and v = 4 (`s_neighbors`, `open`,
`current`, the partition). Form 26 has 21 more, passes the limit and has v = 3.

What would give a name above 406 (checked by hand with the list, not compiled):

- The block after `open.push_back(first)` holds a statement that lives until `vrp1` and leaves no code. Then the main loop needs no new preheader,
  `vrp1` spends 6 (v = 3) or 7 (v = 4) names less, and the key gets 501 or 478. This works with both constructors and is the best lead.
  A dead store to a local object qualifies. A scalar does not, because `ccp2` and `copyprop2` remove it.
- With form 26, one more repeated load per destructor (four names above 456 at the end of the list). STLport's text has only the
  three loads of `start` that the patch already has.
- With form 26, six to nine names fewer in the groups 1 to 4, for example if neither search key were a memory symbol, or nine to twelve more.
- With form 24, six to ten more names, as round 34 says.

Tools of the round 35 list that were checked and fail here: the Derived* to Base* conversion (the vector base is at offset 0, so there is no null
test and no PHI), a local in front of the loop (the key's load must stay in the loop), a redundant size test (`&&` or a guard in front
of a search leaves 7 names, but no natural place for it was found that keeps the block frequencies), `else if (state == ...)` (adds 4 names
and 2 assertions, so only 2 of the needed 6). Call targets: unchanged since round 34.
