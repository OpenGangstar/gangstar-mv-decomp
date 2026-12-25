# SCustomBatchCompileCallback::CreateStaticBodies (0x295130, 1472 bytes): research history

## Update 2026-12-26: matched (round 45, r45-w6; attempts 41 to 46, 46 in total)

The exact source is in `src/game/rendering/GS3DStuff.cpp`. `tu-gs3dstuff` is exact in a linked run with 149 selections. The files that the earlier notes name
(`GS3DStuffCreateStaticBodies*.patch` and `.cpp`) are removed; they are in the Git history up to commit 9daf2e6d.

| Attempt | Change | Result for this function | Rest of the unit |
|---|---|---|---|
| 41 | attempt 40 with `b2Vec2 vertex(0.0f, 0.0f);` at the start of the swapped arm | 0x5b6, 24 lines | the stream operator of `CollisionBodyDef` differs (since attempt 35) |
| 42 | attempt 41 with the corner choice in `selectSwappedCorner` (from attempt 35) | all bytes equal | the same stream operator |
| 43 | `b2CircleDef(float x, float y)` for this function, `SetZero` in the plain constructor | loop registers exchanged | `checkVehicleProximity` differs |
| 44 | plain constructor as in 42, a second constructor with a body for the stream operator | loop registers exchanged | `checkVehicleProximity` differs |
| 45 | 42, the stream operator repeats `SetZero()` and the radius | all bytes equal | the stream operator still differs, the repeated stores are dropped |
| 46 | 44, the second constructor only declared in the class and defined behind this function, two helpers less in front | all bytes equal | exact |

### Causes

- **Block in front of the swapped loop.** The return label of the inlined `b2Vec2` constructor keeps it apart from the block that jump threading creates. Its frequency is 846 as calculated in round 44, and
  all slots and registers follow.
- **Test for corner 2.** Retail repeats it at the end of the swapped loop and schedules the first copy together with the block in front of the loop. The block reordering pass copies it only if the
  edge into the corner 2 block has a frequency of at least 1000 (a tenth of the entry). The loop runs at 3383, so the edge needs 29.6 to 47 percent. A plain comparison has 28 (947). The statement of round 44
  that 28 percent is right was wrong. The early return estimate of a function that is inlined late gives 39.
- **Declaration numbers.** GCC inserts PHI nodes in the order of a hash table over DECL_UID (127 slots for `checkVehicleProximity`, 251 for this function). A constructor with a body costs 26 numbers, a declaration in the class 9,
  an unused inline member with two parameters 5, a small derived class 19. Here `checkVehicleProximity` keeps its order for a shift of 0 or 1, and this function for a shift of up to 12. The table order can be simulated from `-fdump-tree-ssa-uid`: insert the numbers
  in the order of the dump (operands as printed), let the table grow like libiberty's and read it by slot.

### What is inferred

Nothing in the binary shows these; they are marked in the source:

- `polygonCorners`, the pointer that carries the result of the name test;
- `selectSwappedCorner`, its parameter `third` and the `% count` of the constants 3 and 2, which only make it long enough for late inlining;
- the unused `b2Vec2 vertex(0.0f, 0.0f)`;
- `SwappedPolygonDef` with its conversion, and the `do ... while` form of the swapped loop;
- the return type `StaticBodyDef`;
- the second constructor `b2CircleDef(float)`, used by the stream operator of `CollisionBodyDef`, and its place behind this function.

One simpler spelling was compiled after the match: the exact source without `SwappedPolygonDef`, with the stores through `polygon`. It gives 1480 bytes and 115 differing lines (loop registers and
the slots sp + 24 and 28 exchanged), so the conversion stays. Not compiled, because the calculation already excludes them: the corner choice as plain `if` statements (28 percent), a comparison inside
`selectSwappedCorner` instead of `third` (20 percent), and a `for` loop for the swapped arm (exchanges the names of `i`, attempt 39).

`b2Vec2::Set` and `ReverseIterator::base` are removed from the unit's views. `Set` had one caller, which uses `SetZero` now, and `base` had none.

# Earlier notes

Source and class view: `GS3DStuffCreateStaticBodies.cpp`. Measured inside
`tu-gs3dstuff`, never linked. 6 attempts,
which is the limit.

| Attempt | Size | non_reloc_diff | Change |
|---|---|---|---|
| 1 | 1512 | 995 | constant bounds (`i < 4`, `i & 3`), `rotateVect(T*)`, temporary vector for the circle |
| 2 | 1456 | 750 | loops bounded by the vertex count, `rotateVect(vector3d&)`, stream pointer, member-wise `operator=`, named `rim` |
| 3 | 1456 | 750 | if chain in place of the switch: same bytes as attempt 2 |
| 4 | 1456 | 673 | `IMeshBuffer::getVertexCount()` and a named `swapped` flag |
| 5 | 1472 | 687 | unsigned count with signed loop indices: loop exits turn into `cmp #4; bne` |
| 6 | 1440 | 704 | attempt 4 with the circle test as a named pointer (kept) |

What attempts 4 and 6 settle:
- the block order agrees, including the swapped loop out of line at the end;
- the loop exits are `cmp i, #3; bls`, which needs the bound to be the signed
  count compared as unsigned. A constant bound gives `cmp #4; bne`, because the
  canonical induction variable then replaces the exit test;
- the source order and the stack slots of the named objects agree.

The remaining difference is register allocation, and it follows from the block
frequency GCC gives the polygon arm. In attempt 4 the `||` holds calls, so the
front end stores it in a temporary flag and the arm gets half of the frequency.
The address of `turn` then takes r11 for the whole function, `data` is spilled
and the frame is 0x10c. Attempt 6 predicts the pointer as nonnull, so the arm
is colder: `data` gets r11, the address of `turn` is spilled to sp + 0x18 and
the frame is 0x104, all as in retail, and the first difference moves from 0xc
to 0x5a. That is slightly too cold, since the address of `corner` (r10 in
retail) is spilled as well. A form whose polygon arm has a frequency between
the two should settle most of the rest. The frequencies are in the
`-fdump-tree-optimized-blocks` dump, the priorities in `-fdump-rtl-ira-details`.
Other differences: retail has `body` in r7 and 0.0f in r5; ours swaps them.

Selecting the function also needs a local clone at 0x2914c4 (28 B, the
`std::vector<b2Body*>` constructor, written here as `constructEmptyBodyVector`)
and a string pool that extends past 0x5b8508 ("Circle", "circle").

Free recheck 2026-12-25 (not counted), `SCustomBatchCompileCallback::CreateStaticBodies` (0x295130): `GS3DStuffCreateStaticBodies.cpp` in today's `tu-gs3dstuff`: 1408/1472, 868 differing bytes.

## Round 29 (2026-12-25): diagnosed, nothing new compiled, 6 attempts in total, parked

`GS3DStuffCreateStaticBodies.patch` is attempt 4 ported to the unit of commit b53794e1. It compiles there, all other functions of the
unit stay exact (also with `CollisionBodyDef()` without `noinline`), and gives the known 1456 bytes.

Priorities (spill cost divided by the number of left conflicts) in that build, with the block of `count == 4` at 19.9 % (constant
comparison 28 %, call 29 %, early return 61 %) and the polygon arm at half of it:

| Object | Priority | Ours | Retail |
|---|---|---|---|
| address of `corner` | 1722 | r8 | sl |
| `buffer` | 1469 | sl | r9 |
| address of `turn` / end of `corners` | 1141 | fp | spilled |
| address of `corners` | 938 | spilled | spilled |
| zero for the bool members of the body definition | 682 | r9 | r8 |
| `data` | 599 | spilled | fp |

`data` has only two references, one of them in the entry block, so its priority hardly depends on the branch estimates. The address of
`turn` has to fall below 599 and the address of `corner` has to stay above it. The `||` with calls always becomes a joined flag with
50 percent; a named pointer gives 15 percent (attempt 6), which is too little. No natural form with a value between the two is known: a
bool helper gives 50 percent and a pointer helper 15 percent.

## Round 30 (2026-12-25, r30-w4): attempts 7 to 9, 9 in total, parked

All on the unit of commit b53794e1. The kept form is still attempt 4 (1456 bytes, 673 differing in the object comparison).

| Attempt | Form | Size | Differing bytes | `count == 4` | Polygon arm |
|---|---|---|---|---|---|
| 7 | named pointer for the two `strstr` calls, the circle arm returns by itself | 1464 | 718 | 1371 | 411 |
| 8 | named pointer, the position comes from an inline getter | 1440 | 704 | 1990 | 298 |
| 9 | `if (!strstr && !strstr)` with the polygon arm first and its own return | 1464 | 909 | 1371 | 685 |

The last two columns are block frequencies of 10000 in the `optimized` dump. Attempt 4 has 1990 and 995.

- With the entry of `count == 4` at 1990, the polygon arm has to be between about 346 and 560: below 560 the address of `turn` falls behind
  `data`, above 346 the address of `corner` stays in front of it. A flag gives 995 and a pointer 298.
- An own return in one of the arms makes `count == 4` colder (1371), and the early return estimates of the two arms cancel out.
  The arm of attempt 7 is then in range, but the other priorities shift as well: `data` gets r9 and the address of `corner` is spilled.
- Retail keeps the result of the second `strstr` in r8 and uses it as the zero of the polygon's constructor.
- Next: a natural form that gives the polygon arm 17 to 28 percent without a second return.

## Round 32 (2026-12-25, r32-w5): attempt 10, 10 in total, parked

Attempt 10 is attempt 4 with `const int isCircle = strstr(...) || strstr(...); if (isCircle > 0)`: 1464 bytes, 749 differing (attempt 4,
rebuilt unchanged in today's unit: 1456 and 673). The comparison with zero gives the circle arm 73 percent, so `count == 4` is at 1990 and the
polygon arm at 537. That is inside the range that round 30 asked for, but `data` is still spilled, so that range is wrong:

| Object | Attempt 4 (arm 995) | Attempt 10 (arm 537) |
|---|---|---|
| address of `corner` | 1722 | 1024 |
| address of `turn` | 1141 | 930 |
| zero of the body definition | 682 | 734 |
| `data` | 599 | 639 |

The local `rim` of the circle arm shares its stack slot, and so its address, with `turn`. When the polygon arm becomes colder the circle arm becomes
warmer, and the address loses only about 9 units of cost for each unit of frequency. At this slope it falls below `data` only when the polygon arm is under about 100,
and the address of `corner` is spilled long before that (below about 300). The arm frequency alone therefore cannot give retail's allocation in the form of attempt 4.
Next: find a form in which the circle arm uses that address less or in which `corner` weighs more, then set the frequency.

`GS3DStuffCreateStaticBodies.patch` still applies to the unit except for the hunk that removes `noinline` from `CollisionBodyDef()`,
where the constructor is already changed in the unit.

## Round 33 (2026-12-25, r33-w7): 3 attempts used, 13 in total, parked

The kept form is still attempt 4. Its call targets agree with retail (62 of 62). The only clone is the empty vector constructor at 0x2914c4.

| Attempt | Form | Size | Differing bytes | Polygon arm |
|---|---|---|---|---|
| 11 | named pointer for the two `strstr` calls | 1440 | 704 | 298 |
| 12 | a `b2ShapeType` variable, set by the name tests and tested again by both arms | 1448 | 664 | 194 |
| 13 | attempt 10 rebuilt unchanged, only to read its dumps | 1464 | 749 | 537 |

Attempt 11 was a mistake: it repeats the form of attempt 6 and gives the same size and count. Attempt 13 brought no new form, but rebuilding a
form that is not the saved one counts. The byte count of attempt 12 is not an improvement, because its size is further from retail. In both 11 and 12 the
address of `turn` takes sl and the address of `corner` is spilled, which is the wrong way round.

From the dumps:

- Part of the weight of the `turn` address does not come from the arms at all. The end of the `corners` constructor loop is the same address
  (frame - 120). Partial redundancy elimination joins the two, and copy propagation then replaces the loop's own bound (reg 133 in attempt 10) by the shared
  register (reg 503). So the compare in the loop, with a frequency of 7960, counts for it.
- A linear estimate from attempts 4 and 6 leaves a cost of about 11400 for that register with both arms at zero, while `data` costs 9592 in total. If the
  estimate holds, no arm frequency can put `turn` behind `data`. This is an estimate, not a measurement.
- Retail spills the address before the loop (`str r1, [sp, #24]`) and copies it to r2 for the compare. This fits either a separate
  register for the bound or a different choice for the loop region.

Next: look for a form of the `corners` array or its constructor whose loop bound is not the address of `turn` at the time of the partial
redundancy elimination, for example a different object behind the array. Do not vary the circle test again on its own.

The unit has changed again with the match of `GS3DStuff::load`, which brings its own views of `CBatchMesh` and `intrusive_ptr`. The patch was already not applying cleanly
before that (see round 32). The match also showed that a test through boost's member pointer conversion counts as 28 percent instead of 15, which may
help wherever a pointer test has to weigh something in between.

## Round 34 (2026-12-25, r34-w8): attempts 14 and 15, 15 in total, parked

`GS3DStuffCreateStaticBodies.patch` is attempt 4 again, merged with the unit in which `load`, `checkVehicleProximity` and `checkForDespawn` are
matched. It applies to today's source and gives the known 1456 bytes with 673 differing; all other selections of the unit stay exact.

Both attempts put a test around code of attempt 4 that GCC folds away after the profile pass, to see how the allocation reacts when that code gets
colder. They are measurements, not proposed source.

| Attempt | Form | Size | Differing bytes | `count == 4` | Guarded code | Polygon arm |
|---|---|---|---|---|---|---|
| 14 | `if (buffer.get() && count > 0)` from the declaration of `corner` to the end | 1432 | 933 | 1990 | 995 | 497 |
| 15 | `if (count > 0)` around the whole body of `count == 4` | 1400 | 874 | 262 | 262 | 131 |

| Object | Retail | Attempt 4 | Attempt 14 | Attempt 15 |
|---|---|---|---|---|
| `data` | fp | spilled (599) | r9 (676) | r8 (820) |
| address of `turn` | spilled | fp (1141) | spilled (547) | fp (138) |
| address of `corner` | sl | r8 (1722) | sl (974) | sl |
| `buffer` | r9 | sl (1469) | r7 | r9 (166) |
| frame | 260 | 268 | 260 | 260 |

- Attempt 14 is the first form in which `data` has a high register, the address of `turn` is spilled and the address of `corner` stays in sl, all three as in retail. The
  priority of the `turn` address counts the constructor loop of `corners` (6368 of its 17120 in attempt 4), so the loop has to be colder as
  well. This answers the question of round 33: the bound does not need a register of its own.
- `buffer` is outside the guarded code there and becomes too important (r7). So the whole body has to be colder, not a part of it. Attempt 15 does that but
  goes too far.
- An estimate from the costs of attempts 4 and 10 says that `data` lands between the two addresses when the body of `count == 4` has a frequency of
  about 800 to 1200 and the polygon arm half of it, as the `||` gives. With the estimates 28 (comparison), 29 (call) and 39 percent it would be 920;
  now the last one is 61 (early return), which gives 1990.
- In retail 0.0f has r5, the GOT pointer r6 and `body` r7. None of the 15 forms has that order, so the frequency is not the only open point.

Next: a natural form in which the early return estimate goes against `count == 4`, or in which the body is reached through one more test with about 50 percent
that is folded later. Without one, more spellings of the circle test are not worth an attempt.

## Round 35 (2026-12-25, r35-w5): attempt 16, 16 in total, parked

`GS3DStuffCreateStaticBodies.patch` (attempt 4) still applies to today's source. Rebuilt unchanged it has the known 1456 bytes with 673 differing.

| Attempt | Form | Size | Differing bytes | `count == 4` | Polygon arm |
|---|---|---|---|---|---|
| 16 | `if (count >= 4)` around the test `if (count == 4)` | 1424 | 996 | 199 | 99 |

This was a measurement, not proposed source. The range test was expected to have no estimate of its own (50 percent) and to be folded into the equality test, which would have given a frequency of 995. Neither happened:
both tests stay in the code, and the outer one is estimated at 10 percent.

The 10 percent fit GCC's estimate for a path that leads to a block from which the function returns a null pointer. The inner test is such a block, because its false edge goes to the return with `body` still 0. The same
estimate, combined with the known 28, 29 and 61 percent, gives about 270 and so explains the 262 of attempt 15. The predictor was inferred from the numbers; its name was not read from a dump.

Consequences:

- Any second test in front of or inside the body whose false edge returns 0 makes the body far too cold. This closes the idea of round 34 of one more test that is folded later, as long as that test leaves to the return.
- Of the known estimates (10, 28, 29, 39, 61 percent) only two combinations lie in the range of 800 to 1200: 10 percent alone (1000), and 28, 29 and 39 together (920).

Next step: none with a natural form. Before another attempt, look for a source of the order 0.0f in r5, GOT pointer in r6 and `body` in r7, which no form has had and which does not depend on the frequency.

## Round 36 (2026-12-25, r36-w6): attempts 17 and 18, 18 in total, parked

`GS3DStuffCreateStaticBodies.patch` (attempt 4) still applies and was rebuilt unchanged with dumps (1456 bytes, 673 differing). Attempt 18 is kept next to it as
`GS3DStuffCreateStaticBodies-attempt18.patch`: more bytes differ because parts of the code are shifted by four bytes, but more instructions agree.

| Attempt | Form | Size | Differing bytes | Lines | `count == 4` |
|---|---|---|---|---|---|
| 4 (saved) | | 1456 | 673 | 271 | 1990 |
| 17 | the body of `count == 4` in a static function with one caller. It is above `max-inline-insns-auto` and is inlined after the branch estimates | 1456 | 664 | 265 | 1990 |
| 18 | attempt 4 with `FunctionScope scope;` (empty destructor), `return body;` inside the arm and `return 0;` at the end | 1456 | 811 | 219 | 1371 |

- Attempt 18 removes the early return estimate, so 28 and 29 percent give 13.7. The frame is then 260 bytes as in retail, most stack slots agree, and `data` has a high register (r9, retail fp). The address of `turn` is still in fp, where retail
  spills it. Its priority is 784, against 649 for `data`.
- Attempt 17 gives 1990 again, because the edge from the test straight to the return keeps its estimate, whatever the arm contains.

**The order 0.0f, GOT pointer, body is now explained.** The allocator colours these values by their weighted reference count, the highest first, starting with r5:

| Value | Attempt 4 (1990) | Attempt 18 (1371) |
|---|---:|---:|
| `body` | 5274 | 4253 |
| 0.0f | 4581 | 3155 |
| GOT pointer | 4435 | 4299 |

Retail's order (0.0f, GOT pointer, `body`) needs 0.0f above the GOT pointer, which takes a frequency of at least about 1900 for `count == 4`. So the arm should stay at 1990, and the estimate of round 34 (800 to 1200) is not
the answer. `body` must lose at least 840 of its references. The use in the return counts 1000 and the initial 0 counts 801, so in retail the returned value is probably a variable of its own that ends up in the same register. The address of
`turn` then has to become less important in another way than through the frequency of the arm.

Next: attempt 4 with a return value that stays a separate variable until the allocation, and fewer references to the address of `turn`.

## Round 37 (2026-12-26, r37-w6): attempts 19 to 22, 22 in total, parked

The saved form (attempt 4) was rebuilt unchanged with dumps: 1456 bytes, 673 differing. Attempt 22 is saved as `GS3DStuffCreateStaticBodies-attempt22.patch`; everything else in the unit is the same code as with
attempt 4. Attempt 18 still has fewer differing lines, but attempt 22 is the better base, because r4 to r7 are now retail's.

| Attempt | Form | Size | Differing bytes | Lines | Body of the first polygon loop |
|---|---|---|---|---|---|
| 4 (saved) | | 1456 | 673 | 271 | 3980 |
| 19 | `CollisionBodyDef* result = 0;` assigned from `body` at the end, first polygon loop as `do ... while` | 1440 | 721 | 250 | 3980 |
| 20 | function returns `void*` (`return body;`, `return 0;`), the `do` loop writes through a stepped pointer | 1464 | 998 | 225 | 7107 |
| 21 | attempt 20 with a return pointer of another class (`reinterpret_cast`) and a signed index | 1456 | 898 | 234 | 7107 |
| 22 | attempt 4 with only the return pointer of attempt 21 | 1448 | 742 | 248 | 3980 |

**The low registers are solved.** The allocator removes values from the graph in the order of their priority and colours them in the opposite order; values that can always be coloured come off by weighted reference count.
`body` only has to have a lower priority than 0.0f. It is then removed first and gets r7, after the node (r4), 0.0f (r5) and the GOT pointer (r6). This does not depend on the frequency of `count == 4`, so round 36's
minimum of 1900 does not follow from it.

- The returned value has to be a register of its own that is set before the two `drop` calls. A `result` variable of the same type is renamed to `body` by the third copy rename pass (attempt 19). With `void*` the copy moves behind the calls and
  gets r0 (attempt 20). A pointer to another class is a real conversion, stays where the `return` stands and gets r7 as in retail (attempt 21). The type `StaticBodyDef` in the patch is only a stand-in: which class
  retail returns is not known.

**What is left is one weight.** A simulation of the allocator reproduces the spill order of attempts 4 and 22. With `count == 4` at 1990 and both arms at 995 it gives all of retail's high registers (`corner` sl, `buffer` r9, `data` fp, the address
of `turn` spilled, zero in r8) if the body of the first polygon loop has a frequency of about 4780 to 4860 instead of 3980. The pointer into `corners` then comes before `corner` and takes r8, and the
index `i` comes before the address of `turn`. Rounds 29 to 35 changed the arm as a whole, which cannot give this.

- A `for` loop gives 4 times the frequency in front of it (80 percent, guessed from the four elements of `corners`), and so does `do ... while` (75 percent). Without the array bound the loop gets 86 percent, which is 7.1 times. About 4.8 to 4.9 times is needed.
- The other solution of the simulation: the first loop at 1.1 to 1.2 times and the later two loops at 0.85 to 1.0 times today's frequency.

Next: a natural form of the first polygon loop that is estimated at about 83 percent (tested at the top) or 79 percent (tested at the bottom), on top of attempt 22. A test that exists only for its estimate was not tried.

## Round 38 (2026-12-26, r38-w2): nothing compiled, 22 attempts in total, parked

Only the saved dumps and the allocator simulation of round 37 were used.

- If only the first polygon loop is changed, its body still needs a frequency of about 4780 to 4860. In these loops the guessed number of iterations decides alone; the other estimates are printed as ignored. It gives
  3, 4 or 5 times the frequency in front of the loop, so 4.8 times cannot come from it. Without a known array bound the call in the body counts too when the test is at the top (29 percent), which makes the loop colder.
  With the test at the bottom that estimate is missing, and attempt 20 measured 7.1 times. No usual source form was found between these values.
- The simulation has a second solution. It gives all of retail's high registers if the whole polygon arm has 1.20 to 1.24 times its present frequency (about 1200 to 1230 instead of 995) and the two later loops
  stay near their present one (0.905 to 0.98 times at 1.20, up to 1.025 at 1.22 and 1.065 at 1.24). The circle arm may then have 0.78 or 1.0 times its present frequency.
- 61 percent for the polygon arm and three rounds instead of four in the later loops would fit (1.22 and 0.915). These numbers are a calculation. No source is known that gives either of them. The 50 percent of today comes
  from the joined result of the two `strstr` tests, where the call estimates of both arms cancel.

Next: look for a form of the circle test that estimates the polygon arm at 60 to 62 percent. Without one, no further attempt is justified.

## Round 39 (2026-12-26, r39-w2): no attempt, 22 in total, parked

Both saved forms were rebuilt unchanged with dumps in today's unit: attempt 4 gives 1456 bytes with 673 differing and 271 lines, attempt 22 gives 1448 bytes with 742 differing and 248 lines, as before. The call targets of attempt 22 agree with
retail (62 of 62, the only other name is the stand-in for the clone at 0x2914c4). The remaining cause is still the one weight of rounds 37 and 38.

The profile dump of attempt 22 lists the estimates: 28 percent (comparison), 61 percent (early return) and 29 percent (call) for `count == 4`, and 71 and 29 percent (the two calls behind the test, which cancel) for the joined result of the two
`strstr` tests. The tools of round 39's list were checked by calculation against the 60 to 62 percent that the polygon arm needs:

- A flag or a bool helper stays at 50 percent, because both arms begin with a call. Negating it and exchanging the arms changes nothing for the same reason.
- `int` compared with `> 0` or with 1 gives 72 to 73 percent for one arm (1433 or 537 in place of 1200 to 1230; attempt 10 measured 537). A plain pointer test gives 15 percent (attempts 6 and 11).
- `if (x) {...} if (!x) {...}` gives the second arm 29 percent of 1990, because the call estimate no longer cancels. That is too cold.
- The early return estimate alone would give exactly 61 percent, but in the forms measured so far it only stands on the edge that goes straight to the return block. Both arms contain code, so neither edge does. An own return in an arm also takes
  the estimate away from `count == 4` (attempts 7, 9 and 18).
- The other known estimates (10, 85, 80 percent) do not combine to 60 to 62 percent with these.

Next: something in the circle test that carries the early return estimate for the polygon arm while `count == 4` keeps its own. No such form is known.

## Round 41 (2026-12-26, r41-w4): attempts 23 to 28, 28 in total, parked

Attempt 22 was rebuilt unchanged with dumps first. Attempt 27 is saved as `GS3DStuffCreateStaticBodies-attempt27.patch` and is the best base so far. "Lines" counts the differing lines of an aligned listing, with the same tool for all rows. Sizes are the
end of the last listed instruction and "Listing" is the number of listed lines; retail has 1472 bytes and 653 lines.

| Attempt | Form | Size | Listing | Lines |
|---|---|---:|---:|---:|
| 22 | rebuilt unchanged | 1448 | | 271 |
| 23 | both shapes in a helper that is inlined late, circle arm with its own return | 1462 | 648 | 237 |
| 24 | attempt 23, but the circle test is made by the caller and handed over as a flag | 1470 | 652 | 151 |
| 25 | attempt 22 (no shape helper), swapped loop at 75 percent, normal loop at 12.5 percent, corner choice in a small inline template | 1454 | 644 | 111 |
| 26 | attempt 25, the two corner tests handed over as flags | 1454 | 644 | 111 |
| 27 | attempt 26, with the corner choice in a `static` function that is long enough to be inlined late (saved) | 1462 | 648 | 92 |
| 28 | attempt 27, with `new CollisionBodyDef()` in an inline function | 1462 | 648 | 92, same listing as 27 |

What was settled:

- **The estimate of 60 to 62 percent for the polygon arm (rounds 38 and 39) was a wrong lead.** The simulation had not required `buffer` to come before the index of the first loop. Attempts 23 and 24 reach 61 percent exactly, and then the index takes r9 and
  `buffer` takes fp, the reverse of retail. With that condition added, 61 percent has no solution at all, and the 50 percent of attempt 22 is right.
- The weight belongs to the two later loops. The swapped loop needs about 1.5 times the frequency of attempt 22 and the normal loop about 0.05 to 0.25 times. Attempts 25 to 28 have this and get all of retail's registers of the outer region: 0.0f r5, GOT pointer r6, `body` r7,
  the `corners` pointer r8, `corner` sl, `buffer` r9, the index and `data` fp, the address of `turn` spilled.
- The block order is a second, independent proof. Retail repeats the test for corner 2 at the end of the swapped loop. The block order simulator gives that only if the swapped loop is this warm and the test for corner 2 has 34 to 47 percent. A plain comparison
  has 28 percent. An early return in a function that is inlined late gives 39. In attempts 25 and 26 GCC inlined the function too early and the estimates were 20 and 28 percent. Attempt 27 has 39 percent and retail's block order.

The sources of these two weights in the patch are inferred, not decoded: the repeated tests of `swapped` (`plain`) and the function `selectSwappedCorner` with `3 % count` and `2 % count`, which only make it long enough. A natural source with the same estimates is not known.

What is left in attempt 27:

- In both later loops retail keeps `body` in r9 and spills `buffer`; ours does the opposite. Neither is used there and both cost the same (608), so the order of their pseudo numbers probably decides. Temporaries get these numbers from the newest declaration
  to the oldest, and named variables come after them. In ours `body` is represented by the `this` temporary of the late inlined constructor (reg 147) and `buffer` by an older temporary (reg 154). Attempt 28 changed only the SSA version and not the
  declaration, so it changed nothing.
- In the swapped loop retail has the polygon pointer in r4, `corner` in r5 and the index in r6; ours has r6, r4 and r5.
- Some stack slots (sp + 40, 60, 64, 68), the scratch register at 0xee, and the place of one store at 0x214 in the circle arm.

Next: attempt 27 with a source in which the pseudo of `body` belongs to the named variable `body` or to a declaration older than the mesh buffer temporary, for example with a constructor that is inlined early. The dump `134r.expand` shows the number and the name.

## Round 42 (2026-12-26, r42-w7): attempts 29 to 34, 34 in total, parked

Attempt 27 was rebuilt unchanged with dumps first. Attempt 34 is saved as `GS3DStuffCreateStaticBodies-attempt34.patch` and is the best base now. The columns are those of Round 41; four of the
differing lines in every row are only words of the literal pool that wait for relocation.

| Attempt | Form | Lines |
|---|---|---:|
| 27 | rebuilt unchanged | 92 |
| 29 | attempt 27, with the allocation of the body definition first and a placement construction after it | 56 |
| 30 | attempt 29, both later loops as `do ... while (++i < count)` | 265 |
| 31 | attempt 29, only the swapped loop as `do ... while`, with `last = count - 1` in front | 246 |
| 32 | attempt 29, the corners handed over as an array reference, and explicit stores of 0.0f to the circle position, y before x | 244 |
| 33 | attempt 29 with the array reference; the test for the fourth corner is made inside `selectSwappedCorner` | 54 |
| 34 | attempt 33, the swapped loop as `do ... while` over a pointer of a second polygon type (saved) | 42 |

From attempt 29 on the code has the size of retail (it ends at 0x5be) and 652 listed lines against 653.

What was settled:

- **`body` in r9 in both later loops.** With the allocation and the construction in two statements the pseudo belongs to the named variable, gets a higher number than the one of `buffer`, and `buffer` is spilled as in retail. This confirms the next step of Round 41.
- **0x530.** Retail loads with `ldr r2, [r3, r7]`. The parameter has to be a reference to the array; a pointer gives an addition and a load with offset 0.
- **Stack slots 60, 64 and 68.** The slots are sorted by the summed frequency of their pseudos. The address of the corners had 469 and needs more than 479. In attempt 34 the entry block of the swapped loop is warmer (746 in place of 597), the sum is 484, and all three slots agree.
  A plain `do ... while` loses the block in front of the loop, and the entry falls to 125 (attempts 30 and 31). The pointer conversion in attempt 34 keeps the block.

Inferred, not decoded: the second polygon type `SwappedPolygonDef` in attempt 34 exists only for that conversion. The items named at the end of the Round 41 list (`plain`, `3 % count`, `2 % count`) are still in the patch too.

What is left in attempt 34:

- Swapped loop: retail has the polygon pointer in r4, `corner` in r5 and the index in r6; ours has r6, r4 and r5. The index and the pointer have the same spill cost, so the order of their allocno numbers decides. Retail needs the index to be pushed first.
  The three instructions in front of the loop (0x500 to 0x51c) follow from this.
- 0xee to 0x114: the scratch registers are one step off (retail r1, r2, r3; ours r0, r1, r2). Retail has one more reload somewhere before 0xee.
- 0x214: retail stores y (`[r4, #36]`) before x (`[r4, #32]`) in the circle definition. Both stores have the same priority in the second scheduling pass, so the order of the instructions before it decides. Explicit stores after the construction (attempt 32) do not give the order.
  They also change the allocation of the whole function.

Next: attempt 34 with an index of the swapped loop that costs slightly less than the pointer, or that has a lower pseudo number.

## Round 44 (2026-12-26, r44-w5): attempts 35 to 40, 40 in total, parked

Attempt 40 is saved as `GS3DStuffCreateStaticBodies-attempt40.patch`. It has more differing lines than attempt 34, but only one cause is left, and it is the best base now. The columns are those of Round 41; four of the
lines in every row are only words of the literal pool that wait for relocation. "End" is the start of the last pool word plus 2, as the comparison script prints it (retail 0x5be, for 1472 bytes).

| Attempt | Form | End | Lines |
|---|---|---|---:|
| 35 | attempt 34, with `localPosition = b2Vec2(0.0f, 0.0f)` in the circle constructor, the mesh buffer through `static_pointer_cast` from one buffer class, and one `i` for the two later loops | 0x5be | 45 |
| 36 | attempt 35 without `plain`, `selectSwappedCorner` and `SwappedPolygonDef`; natural `for` loops, `b2Vec2 vertex;` in the polygon arm, `rotateVect` as extern template | 0x59e | 309 |
| 37 | attempt 36 without the extern template, `vertex(0.0f, 0.0f)`, the name test joined into a `const int` and compared with 1 | 0x5a6 | 244 |
| 38 | attempt 37 with the flag set by an `if`, and `const unsigned int vertexCount = count;` in front of `vertex` | 0x59e | 227 |
| 39 | attempt 37 without `vertex`; the name test selects a pointer (`corners` or 0) and that pointer is tested | 0x5b6 | 79 |
| 40 | attempt 39 with an explicit `else` for the pointer, and the swapped loop as `do ... while` over `SwappedPolygonDef` (saved) | 0x5c6 | 71 |

What was settled:

- **The three items left by attempt 34 are solved by attempt 35.** The store order at 0x214 comes from the assignment of a `b2Vec2`. The extra reload before 0xee comes from the cast between the loaded and the tested pointer. The registers of the swapped loop
  (r4, r5, r6) come from the shared `i`: out-of-SSA keeps the variable for one loop and gives the other a new temporary, which has a lower pseudo number and is pushed first.
- **The polygon arm has 85 percent, not 50.** The mesh buffer costs more in the corrected form, so the first loop and `corner` need more weight to stay in front of it. With 85 percent (the pointer estimate), a first loop of 4 times the arm and later loops of 2 times each,
  the simulators give retail's registers and block order, and attempt 39 has all of retail's high registers. This replaces the inferred `plain` and `selectSwappedCorner`, and the artificial 39 percent for corner 2: the natural 28 percent is right.
- **The polygon pointer has to be spilled (sp + 28).** Jump threading in the first VRP pass gives the edge to the polygon arm a block of its own with frequency 20. The first block of the arm merges with it and becomes cheap, unless it starts with a label.
  The return label of an inlined constructor is such a label (attempts 37 and 38), and then the pointer takes sl.
- **Operand order of `ldr r2, [r3, r1]`.** It needs that new block at the end of the function. GCC reuses the old block for the target of the first predecessor, so the circle must be the first predecessor: `if (...) p = 0; else p = corners;`, not an initial value.
- **Which loop keeps `i`.** Loop header copying renames the index of a `for` loop with version numbers released by the first DCE pass, last loop first. With two `for` loops the normal loop gets the higher number and the registers of both loops are exchanged (attempt 39).
  With a `do ... while` swapped loop the normal loop gets the lower one, as retail needs (attempt 40).

What is left in attempt 40, all from one cause: the block in front of the swapped loop has frequency 212 and needs 846. It holds only the pointer conversion, has one predecessor after jump threading and merges with the threaded block, exactly like the polygon arm above. Its low weight

- puts the address of the corners behind another slot (488, it needs more than 535), which rotates sp + 60, 64 and 68;
- exchanges sp + 24 and 28 (the address of `turn` has 1668 in place of 2323);
- changes the instructions in front of the two later loops (0x464 to 0x47c and 0x500 to 0x520).

Next (not compiled): attempt 40 with a label at the start of the swapped arm, so that its block does not merge, for example a `b2Vec2` object with an inline constructor in front of the conversion. Attempts 37 and 38 show that such a label keeps the frequency of its block.
With 846 the register and block order simulators give retail's order, and the address of the corners is calculated at about 551, which is inside its window (535 to 805).

Inferred, not decoded, in attempt 40: the pointer `polygonCorners` that carries the result of the name test, `SwappedPolygonDef` with its conversion, and the `do ... while` form of the swapped loop.
