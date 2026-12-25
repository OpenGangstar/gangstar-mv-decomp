# PhysicAttributes::UpdateDynamicCollisions (`_ZN16PhysicAttributes23UpdateDynamicCollisionsEv`, 0x2b0910, 416 B)

## Update 2026-12-26: matched

`PhysicAttributes::UpdateDynamicCollisions` (0x2b0910, 416 bytes) is exact in the linked `tu-physic-attributes` unit. The source is attempt 24 unchanged; no attempt was used
in round 41 (25 in total).

**Why `GetNextRandomPos` changed.** When GCC builds SSA form it inserts the PHI nodes in the order of a hash table that is indexed by the declaration number (`DECL_UID`) modulo a prime. For
`GetNextRandomPos` the prime is 509 (267 declarations). In its second loop `wrapped`, `chosen` and `i` have consecutive numbers. The order of the PHIs of `wrapped` and `i` decides which of the two
is set first at the loop entry, and retail has `wrapped` first. That order is lost only when the number of `i` modulo 509 is 0 or 1, because `i` then moves to the start of the table and `wrapped` stays at its end.

| Source | Number of `i` | modulo 509 | `GetNextRandomPos` |
|---|---|---|---|
| before this match | 14035 | 292 | exact |
| attempt 24 | 14252 | 0 | 4 bytes different |
| attempt 24 with `empty()` | 14264 | 12 | exact |

The landed file declares STLport's `bool empty() const` in the vector class view, next to the other members that this function needs. It is not called. Any other change of the number of declarations in
front of `GetNextRandomPos` by two or more would do the same. If a later change of the file moves the `movs r5, #0` at +0xd8 again, look at this number first (`-fdump-tree-ssa-uid`).

The text below is the earlier history. The inactive source it mentions was removed.

Status: nonmatching after 6 attempts (round 6, worker audio). Unit `physic-attributes-update-dynamic-collisions`, GOT generic mode (got-tools-v2).

Best result: sizes equal at 416 B, 76 non-reloc diffs.

Steps that closed the gap:
- `int i` against the unsigned `size()` (412 -> 416 B; this reproduces the extra index copy in the first loop).
- `unsigned int neighbor`: `lsrs` instead of `asrs`.
- The search loop written with `int k` that is used after the loop (`if (k != 3) Add(other[k])`). This keeps the retail counter and the pointer induction variable.

Remaining differences:
1. **First loop compare.** Retail emits `cmp i, size; blo`. We emit `cmp size, i; bhi`. Per the BRIEF tip, read the size directly
   instead of through the inline `size()` helper. This is untried because the attempt budget ran out.
2. **Register choice.** The GOT base and the 0x90 constant are swapped between r8 and sl, and the neighbour value sits in r1 rather
   than r0. This may follow from item 1.

Data: +32 vector<b2Body*> of dynamic bodies, whose userData (+144) is a Box2DUserInfo freed with Free.
+48 HeightmapLocation* {ushort region, ushort index}. s_neighbors[region][side][index/3] stores the region in its
top 3 bits and the triangle in its low 13 bits; 0x1fff means none.

## Update in the merged PhysicAttributes.cpp unit

The source is now written against the class views of src/game/world/PhysicAttributes.cpp.
412 code bytes against 412, 36 normalized lines. Three more forms gave identical bytes:
reading `finish - start` directly, an inline `index < count` helper on unsigned values, and
STLport's `clear()` through `erase(begin(), end())` with `operator[]` through `begin()`.

Both swapped compares (`i` against the size, `finish` against `start`) stay swapped, so the
operand order does not follow the source. The attempt budget is used up.

## Round 21 (r21-d2)

- r8 and sl: the allocator takes the GOT base (priority 1387) before the 0x90 constant (1182). Freeing the user info with `delete` keeps 85% on that arm instead of about 70% and
  raises the weight of the constant.
- Both compares follow the SSA versions of names inserted by partial redundancy elimination, which come from the list of released names.

A form is written down as the round 21 proposal (medium-low); it has not been compiled. Attempts: 8 counted (6 earlier, 2 in round 21). In round 21 two snippets repeated its first loop (test, free, clear, call) with other names, one of them in the proposed `delete` form. Under the stricter snippet rule these count as attempts, although none was compared with retail and the function itself was not compiled in a changed form.

## Attempt 9 (round 22, r22-x2): `PhysicAttributesUpdateDynamicCollisions.patch`

One extra compile allowed by the user. The first loop frees the user info with
`delete static_cast<Box2DUserInfo*>(body->GetUserData())` inside the test of the same pointer. Compiled in the
real unit. Attempts so far: 9.

Result: miss. 416 bytes against 416; 60 bytes differ outside the relocation fields, the first at +0x6a.
The exchange of r8 (0x90 constant) and sl (GOT base) in the first loop is gone: every byte up to +0x6a agrees.
What is left:

- +0x6a: ours `cmp r0, r5; bhi`, retail `cmp r5, r0; bcc` (index against size).
- +0x6e: ours `cmp r3, r2`, retail `cmp r2, r3` (`clear()`).
- +0xf6 to +0x146: the neighbour value is loaded into r1, retail uses r0. The scratch registers and the order of the
  following shifts and loads differ as a consequence.

The patch applies to `src/game/world/PhysicAttributes.cpp` with the matched `PhysicInfo::Reset`. No other selection of the unit
changes with it.

## Round 24 (r24-d2, diagnosis, no attempt used)

The last form was rebuilt unchanged: 416 bytes, with the differences at the three places above. No proposal, because the third one is not explained.

- +0x6a: the compare is `size > i`. Ivopts takes a new name for `(size_t) i` from the free list (158), and the size has 129. GCC puts the lower
  name first, so retail's name for the index is lower than that of the size.
- +0x6e: in `clear()` the start pointer has the lower name (81) and the finish pointer 102. Both are named when the loop header is copied.
  Retail has the opposite order.
- +0xf6 to +0x146: retail keeps the neighbour in r0, computes `neighbour >> 13` first and holds it in ip until the load of the `other` row,
  with `s_heightmapIndex` in sl. In ours the shift is expanded at its only use. So in retail the region was expanded as a value of its own: it
  has a second use, or its use was in another basic block at that point. Which source gives this is open.

A change of the second loop also changes the free list and could settle the first two. A candidate is the shape of `CROSS_HEIGHTMAP_EDGE` in
the matched `GetHeight` (`const unsigned short` locals for the link and its region). This is a guess. Attempts so far: 9.

## Attempt 10 (round 29, r29-w1): miss

The candidate named above: the link and its region in `const unsigned short` locals, the region read after the test of the surface, as in the
matched `GetHeight`. The bytes are identical to attempt 9 (416, 60 different), so the type and the place of the region do not matter.

The shift is expanded at its use because the value has one use in the same block when the function is expanded. Retail needs a second use
at that point, or a block boundary between the shift and the load of the row. Neither was found. Attempts so far: 10.

## Round 30 (r30-w1): attempts 11 to 16, all but the loop entry of the search

Every form reads the tables inside the search loop (`s_heightmapIndex[region][surface + 1]` and so on) instead of through two pointers set
up before it. This alone fixed both swapped compares (+0x6a and +0x6e), because the partial redundancy pass then names other values.

| Attempt | Change | Size | Bytes different |
|---|---|---|---|
| 11 | tables read in the loop and once more after it, `neighborRegion` in a local before the loop | 416 | 57 |
| 12 | as 11, link as `unsigned short`, `(unsigned int)link >> 13` in the loop | 404 | 176 |
| 13 | as 11, `neighbor >> 13` in the loop | 416 | 57, same bytes as 11 |
| 14 | as 13 with the link and its surface as `unsigned short` | 404 (`asrs`) | 177 |
| 15 | as 13 with `(unsigned short)(neighbor >> 13)` | 404 | 176 |
| **16** | as 13, but the vertex in a variable that the call after the loop uses again: **now the saved patch** | 420 | 80, of which only +0x13a to +0x14a are real |

**Cause of the separate shift (solved).** The pass that inserts partially redundant expressions uses one temporary variable for
consecutive insertions of the same type. When leaving SSA form GCC does not merge an expression into a statement that sets the same variable.
`neighbor >> 13` and its multiplication by 4 are both `unsigned int`; when they are inserted next to each other the shift stays a value of its own, as in
retail. They are next to each other only if the table is not read a second time after the loop (attempt 16).

**What is left.** The copies at the loop entry. Retail sets the counter in r1 and copies r6 to ip; attempt 16 sets the counter in ip,
which costs one more copy (+2 bytes) and an alignment halfword. In the allocator dump the counter (r143) cannot take r1 in the outer region because the vertex
(r144) is coloured first and takes it. The vertex is coloured first because it also conflicts with r0: the call loads r0 before it copies the vertex to r1.

**Next visit.** Give the vertex the type `int` (`int vertex;`, passed to the `unsigned short` parameter). The argument is then converted into
a temporary before r0 is loaded, and the vertex no longer conflicts with r0. Not compiled. Attempts so far: 16.

## Round 31 (r31-w1): attempt 17, no change

The proposal of round 30, `int vertex` in the form of attempt 16: 420 bytes, 80 different, the same differences. The
redundancy pass replaces `(unsigned short)vertex` with the value that was loaded, so the call gets the loop's register again and the vertex (r152 in
this dump) still conflicts with r0. In the region of the outer loop it is coloured before the counter (r143) and takes r1; the counter
gets ip.

A copy of the vertex would have to survive until the call is expanded, without an extension instruction, because retail has none.
A flag or a key variable set before `break` does not give that: jump threading leaves its PHI with one argument and it is removed. No further
form is justified by the dumps. Attempts so far: 17 (1 in this visit).
The patch is still attempt 16. It was adapted to the unit after the destructor match (`GameVectorBase` in place of `PodVector`) and gives the same
result.

## Round 32 (r32-w1): no attempt used (17 in total)

Attempt 16 was rebuilt unchanged: 420 bytes, 80 different. The listing agrees with the diagnosis of round 31: retail has the counter in r1 at the loop entry and
the vertex in r1 at the call, so the call uses another value than the loop. No source form that keeps this second value was found.

## Round 34 (r34-w6): attempt 18, no change

Attempt 16 was rebuilt with dumps. Attempt 18 gives the search loop the shape of the matched `UpdateEdgesCollisions` in the same file (`const unsigned short vertex` inside the
loop, `AddDynamicCollisionShapes(vertex); break;` in the body): 420 bytes, 80 different, the same bytes as attempt 16. It also changes one byte of
`CappingCollisionManager::pairExist`, so the patch stays attempt 16.

The allocator dump gives the cause exactly. In the region of the outer loop the allocnos are taken in the order vertex (r1), address of the second corner (r0), address of the
third corner (r6), counter (ip). In retail the counter gets r1. That happens if the counter is taken before the vertex. The vertex then gets another register in that region, and
the two copies of it around the call can be removed after reload, so retail need not have a second value for the call; the reading of rounds 31 and 32 is too narrow.
The vertex is taken first because it also conflicts with r0. Next: a form in which the counter has as few free registers as the vertex, or the vertex as many as
the counter. Attempts so far: 18.

## Round 35 (r35-w6): attempt 19, parked, 19 in total

Attempt 16 was rebuilt with dumps: 420 bytes, 80 different. The patch no longer applied to the unit and was adapted (same source, same result).

- Attempt 19: as 16, but the index of the corner is a variable of the outer block and the call reads the table again with it: 416 bytes, 57 different, the
  same differences as attempts 11 and 13. The second read is replaced by the loaded value, the counter gets ip as before, and
  the shift is expanded at its use again.

The sort that decides the order of the allocnos compares the number of available registers first and the frequency second. The vertex has one register less than the
counter, because the call loads `this` into r0 while the vertex still waits for r1. No use of the counter can give it the same
conflict: it is dead when the call is set up. So the call's argument must be a pseudo register of its own.
One way that was not tried, because no natural source for it is known: a second read of the table after the loop that the tree passes do not recognise as the same
value and that the RTL pass `cse1` turns into a copy.

Tools of the round 35 list that were checked: they change block frequencies, inlining or SSA names. The difference left does not depend on any of these: the
first criterion of the sort is the register count. By-value arguments and helpers for the call are removed by copy propagation before expansion.

## Round 36, 2026-12-25 (r36-w3): rebuilt with dumps, no attempt used (19 in total), parked

The patch (attempt 16) still applies and gives 420 bytes, 80 different, 8 of 8 calls. The allocator dump is the same as in rounds 34 and 35: in the region of the outer loop the vertex is
coloured first and takes r1, and the counter takes ip.

A conversion of the vertex that survives until the call would give the argument a register of its own. The redundancy pass removes `(unsigned short)(int)value`
whenever the call is directly behind the break, and the test of the counter after the loop is threaded before that pass, so the variants with an `int` vertex, a returned value or a
sentinel all lead back to attempt 17. No form was compiled.

## Round 37, 2026-12-26 (r37-w1): rebuilt with dumps, no attempt used (19 in total), parked

The patch still applies: 420 bytes, 80 different, and no other function of the unit changes. The allocator dump confirms round 36: in the region of the outer loop the vertex has one
available register fewer than the counter (its conflict with r0, which holds `this` for the call), so it is coloured first and takes r1. Everything else agrees with retail.

A conversion of an `int` vertex to `unsigned short` that survives until expansion would solve it, but the redundancy passes always fold it, and `cse1` turns a second read of the table back into
the first register. The empty late inlined call that matched the clamped `GetHeight` changes only branch estimates, so it does not apply. Attempts so far: 19.

## Round 38, 2026-12-26 (r38-w1): attempts 20 to 25, the function is byte-exact; not landed because GetNextRandomPos changes, 25 in total

The saved patch is now attempt 24: **416 of 416 bytes, no difference**. It cannot be landed as it is, because the matched `GetNextRandomPos` in the same file then differs in 4 bytes
(one `movs r5, #0` moves by one instruction).

| Attempt | Change to attempt 16 | Size | Different | Other functions |
|---|---|---|---|---|
| 20 | `int vertex` and `key = vertex & 0xffff` for the call | 416 | 62 | none |
| 21 | corners of the current triangle through an inline helper `triangleVertex(unsigned short, unsigned short, int)` | 412 | 124 | none |
| 22 | the same with `unsigned int` parameters | 412 | 124 | none |
| 23 | as 22, the three tests as nested `if` statements | 416 | 2 | none |
| **24** | as 23, corner 0 read directly, the helper only for corners 1 and 2 | 416 | **0** | `GetNextRandomPos`, 4 bytes |
| 25 | as 24, the helper as a static member of the class | 416 | 0 | `GetNextRandomPos`, the same 4 bytes |

Causes, each predicted from the dumps before the compile:

- **The counter at the loop entry.** The readings of rounds 30 to 37 were wrong: the counter does get ip in the outer region, in retail too. At the entry of the search loop three values change
  registers in a cycle (counter ip to r3, address of the third corner r6 to ip, first corner r3 to r6). The allocator breaks the cycle at the member with the highest pseudo register number. In attempt 16
  that is the address of the third corner, in retail the counter, and then two copies cancel and `movs r1, #0` remains.
- **The number of a pseudo register** follows the list of local declarations. Temporaries of an expression in the function itself come after the user's locals; the variables of an inlined function come before them.
  So the address of the third corner comes from an inlined function. The name `triangleVertex` is inferred.
- **The nested tests.** With calls in one `&&` chain the front end stores the condition in a temporary. The last test then loses the loop exit prediction, and the block order changes.
- **The compare of the first loop (+0x6a).** Ivopts gives the index the last name that the search loop released. If corner 0 also comes from the helper, that name is 127, above the size (121). Read directly it is
  114 against 126.

What is left is only the side effect. The place of that instruction in `GetNextRandomPos` depends on the declaration numbers in the file: attempts 20 to 23 do not change it, 24 and 25 do.

**Next visit.** First rebuild the patch unchanged after any other change of the file (no attempt). If `GetNextRandomPos` agrees, land it. Otherwise change the number of declarations in front of it.
