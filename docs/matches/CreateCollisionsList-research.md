# CCustomBatchGridSceneNode::CreateCollisionsList (0x2d161c, 4840 B)

## Update 2026-12-27: matched (r92-w1, attempts 243 to 248, 248 in total)

`CCustomBatchGridSceneNode::CreateCollisionsList` (0x2d161c, 4840 bytes) is exact in the linked unit `tu-batch-grid`, and the 43 symbols selected before stay
exact. The source is `src/game/rendering/CCustomBatchGridSceneNode.cpp`. The function is now a selected symbol and no longer an open extra. No unit flag was
changed: the function is exact with the unit's `-finline-limit=200` and also with 186, 187, 189 and 190, but not with 184 or 185.

Six attempts were used. Each had a written prediction. "Lines" are the lines of the listing that differ, all of them and with registers and slots masked; "bytes" are
differing bytes outside relocations.

| Attempt | Change | Size | Lines | Bytes | Result |
|---|---|---:|---:|---:|---|
| 243 | 230 with `max(count, oldSize)`, the local `first`, and the arms of the inner `std::min` exchanged | 4832 | 251 / 99 | 484 | 0x1012, 0x10f0 and 0x125a right. The start of `merged` is split into two variables |
| 244 | 243 without `first` | 4832 | 250 / 99 | 482 | The same. Cause: a name of vrp2 (see below) |
| 245 | 244 with one assert fewer in vrp2 (`relativeD = 0xffff` in front of its test) and the constructor of the vector in the order start, end of storage, finish | 4840 | 9 / 1 | 9 | 0x1012 to 0x1036 solved. 0x88, 0x8a and 0xd80 to 0xd8e are left |
| 246 | relative indices in an object of their own, the flag member tested in the triangle arm, tolerance by reference | 5004 | 1912 / 686 | 2982 | Refuted. The PHI of the flag is not constant, and vrp2 loses 16 threads |
| 247 | 245 with the local `found` and its test at the head of the triangle arm | 4840 | 8 / 6 | 9 | 0xd80 to 0xd8e solved. The arms of the inner min are the wrong way round again |
| 248 | 247 with the plain `std::min`, the natural constructor, `ids` declared in front of `merged`, and `ids.d` cleared first | 4840 | 1 / 1 | 0 | Only the name of the stand-in for the clone differs. Exact in the linked unit |

### Inferred and steering statements

The match proves the bytes, not the wording. Each statement below was removed or replaced alone in the final source, with a linked run of the unit each time (not
counted as attempts). Combinations were not tried.

| Statement | Kind | Without it |
|---|---|---|
| `EmptyScope scope;` in front of the `push_back` | steering | 4840 bytes, first difference at 0x530 |
| `__attribute__((pure))` on `isThinQuad` | steering | other size |
| `if (__builtin_expect(found, false)) continue;` at the head of the triangle arm | steering | 4840 bytes, first difference at 0xd81 |
| the same as `if (found) continue;` | steering | 4840 bytes, first difference at 0xd88 |
| `ids.isQuad`, set and tested in the search loop, in place of a direct test | steering | other size |
| `__builtin_expect(bytes != 0, 1)` in `copyTrivial` | steering | other size |
| `extern template` for `squareroot` | steering | 4840 bytes, first difference at 0xa56 |
| `extern template` for `readTriangle` | steering | other size |
| `extern template` for `getAngleBetween` | steering | the objects in `.bss` differ |
| `extern template` for `_M_insert_overflow` of the `b2Body*`, `SSegment*` and `CStreamTexture*` vectors | steering | CreateCollisions, doStream and updateTexturePool get another size |
| `do ... while` in `isThinQuad` in place of `for` | inferred | other size |
| two tests of `ids.d` in place of one | inferred | other size |
| `ids` declared in front of `merged` in place of in the loop | inferred | 4840 bytes, first difference at 0xa52 |
| `ids.d = 0xffff` as the first statement of `readTriangle` in place of the third | inferred | 4840 bytes, first difference at 0xa52 |
| `center` constructed first and assigned then | inferred | 4840 bytes, first difference at 0x530 |
| `max(count, oldSize)` in place of `max(oldSize, count)` | inferred | 4840 bytes, first difference at 0xd74 |
| locals `ab` and `bc` in the triangle arm | inferred | other size |
| order `a c b d` of the members of `SCollisionQuad` | inferred | other size |

Also inferred, because no retail symbol shows them, and not tested one by one: the types `SCollisionQuad` and `SCollisionIndices`, the helpers `readTriangle`, `isThinQuad`,
`getAngleBetween`, `getPlaneOffset`, `indexAt`, `setRelative` and `squareroot`, the sides in front of the test, and the count in both arms. `insertVertexIndexOverflow` stands in for
retail's clone at 0x2cf858, as before.

Removed again, because the unit stays exact without them: the member order `a b d c` of `SCollisionIndices` (now `a b c d`), `relativeD = 0xffff` in front of the test (now
`relativeD = index`), the helper `unmapGeometry` with its `extern template` (now written out), and `dotProduct(*this)` in `getLength` (now `getLengthSQ()`).

### Compiler facts (GCC 4.4.0)

The dumps of these forms show them, and the match agrees with them.

1. **An edge block that out of SSA makes.** When both edge blocks of a `std::min` are empty, the cleanup behind PRE removes the one with the lower number, and out of SSA makes it
   again. `split_edge` puts the new block directly behind its source if the block in front of the join falls into the join; otherwise it goes in front of the join. So the block that
   survives has to stand in front of the join when the critical edges are split (087t).
2. **Keeping a block apart for some passes.** vrp1 threads the second of two equal tests and merges the head of its `else` arm into the block of the test. A test at the head of that
   arm of a flag whose PHI is `<1, 0, 0, 0>` keeps the head apart, because the PHI only becomes constant when vrp2 has separated the classes. dom2 then folds it. The flag has to be
   assigned constants. With `flag = (x != c); if (flag)` the comparison is still an argument of the PHI, and the threads of vrp2 are lost (246).
3. **Order of the scalar names.** The late SRA (073t) gives names variable by variable, in the order of the declarations, and inside a variable in the reverse order of the first
   uses of its members. An object declared earlier takes its names earlier. Moving `ids` in front of `merged` turned the operands of `_M_finish != _M_end_of_storage` without any
   change in the constructor of the vector.
4. **The order of the zeros at a loop header** follows the order of the PHIs, that is, of the member variables. Another order in the constructor changes the stores (0x88, 0x8a in 245).
5. **Asserts of vrp2.** Their names are given back in the order of the blocks and taken again from the last one, for the old names in rising order. One assert more or fewer can put a PHI above or
   below the name of another definition. Out of SSA joins pairs of equal cost in the order of the lower name, so this decides whether a variable is split (244, 245).

Correction to rounds 88 and 90: the quad head is not the only block that can give `r0` in front of 0x1012 by the registers alone. The triangle head can as well, but its frequency as a copy
is 12 (attempt 156), and the block order allows about 4.

The research history follows. Statements there that the function does not match are out of date. Paths of `BatchGridCreateCollisionsList.cpp` and of the patches `-formN.patch` refer to
the former files in `nonmatching/rendering`, which are in the Git history.

## State before the match

Source: `BatchGridCreateCollisionsList.cpp`, a copy of the unit `tu-batch-grid` with the
candidate added. At measure, the unit's other selected functions still have no differences
outside relocations. No linked run was made.

Status: nonmatching, 242 attempts. Round 91 (attempts 238 to 242, section at the end) solves 0xd74. The best form is attempt 240 (`-form240.patch`, 4840 bytes, 13 / 4 lines). In the present unit (`-form242-unit.patch`, limit 186, linked) all 43 neighbours stay exact and 20 of 4840 linked bytes differ, all from 0x1013 to 0x1037. Earlier status: nonmatching, 237 attempts. Round 90 (attempts 235 to 237, section at the end) has no closer body, but put attempt 234 into the present unit (`-form237-unit.patch`, limit 186, linked): all 43 neighbours stay exact, 0x12d4 is right, and 24 of 4840 linked bytes differ, at 0xd74 and at 0x1012 to 0x1036. Earlier status: nonmatching, 234 attempts. Round 89 (attempts 229 to 234, section at the end) has the closest form, attempt 234 (`-form234.patch`, 4840 bytes, 15 / 4 lines, 24 bytes different outside relocations). Left are two exchanged loads at 0xd74, the reload registers at 0x1012 to 0x1036 and the stand-in at 0x12d4. Earlier status: nonmatching, 228 attempts. Round 88 (attempts 223 to 228, section near the end) saved attempt 228 (`-form228.patch`, 4840 bytes, 42 / 4 lines). It is the first form with retail's registers at 0x1012 to 0x1036, and it has the fewest masked differences, but the exchange of `sl` and `r8` at 0x5e6 is back. By all lines 221 remains the closest form. Earlier status: nonmatching, 222 attempts. Round 87 (attempts 219 to 222, section at the end) has the new base, attempt 221 (`-form221.patch`, 4840 bytes, 20 / 6 lines). It has retail's block order, every name condition, the register order at 0x5e6, the exit copies at 0xd62 and slot 52 at 0x1182. Left are two exchanged loads at 0xd74, 0xd8a to 0xd90 with the `nop` at 0x10b2, 0x1012 to 0x1036 and the stand-in at 0x12d4. Earlier status: nonmatching, 218 attempts. Round 86 (attempts 213 to 218, section at the end) saved attempt 216 (`-form216.patch`, 4816 bytes, 448 / 173 lines). It is the first form with the structure of 210 that meets every name condition, but it loses the block order, because the start pointer of `merged` is joined differently out of SSA form. By lines 205 and 207 remain the closest forms. Earlier status: nonmatching, 212 attempts. Round 85 (attempts 207 to 212, section at the end) saved two forms: attempt 207 (`-form207.patch`, 4840 bytes, 38 / 10 lines) and attempt 210 (`-form210.patch`, 4844 bytes, 82 / 14 lines), which has slot 52 at 0x1182 without steering and is the better structure to continue from. By lines and register order at 0x5e6 together, 205 remains the closest form. Earlier status: nonmatching, 206 attempts. Round 84 (attempts 201 to 206, section at the end) has the new base, attempt 205 (`BatchGridCreateCollisionsList-form205.patch`, 4840 bytes, 40 / 12 lines): `sl` and `r8` at 0x5e6 and their followers are right, and the two scratch functions are gone. Left are 0xd62 to 0xd90, 0x1012 to 0x1036 and the slot at 0x1182; the flag `isQuad` stays as steering. Earlier status: nonmatching, 200 attempts. Round 83 (attempts 195 to 200) saved no new form. Earlier status: nonmatching, 194 attempts. Round 82 (attempts 189 to 194, section at the end) has the new base, attempt 194 (`BatchGridCreateCollisionsList-form194.patch`, 4840 bytes, 46 / 12 lines). The group 0x1200 to 0x1222 is exact now; the steering is still that of 188. Earlier status: nonmatching, 188 attempts. Round 81 (attempts 183 to 188, section at the end) reached a pool that meets every name condition. The new base is attempt 188 (`BatchGridCreateCollisionsList-form188.patch`, 4840 bytes, 48 / 13 lines): no preset any more, but the flag `isQuad` and two scratch functions that keep helpers inlined late. Open: `sl` / `r8` at 0x5e6 with its followers, the exit copies at 0xd62, the slot at 0x1182, and three groups of reload registers. Earlier status: nonmatching, 182 attempts. Round 80 (attempts 179 to 182, section at the end) corrected the model of the names: vrp1 takes the names of the statements that copyprop2 removes, in reverse order, and creates its asserts by the version of the tested name, not by the walk of the blocks. Guard classes for the two buffers keep the size of 4840 bytes but mix the pool (116 / 27 lines). No new form is saved; the base is still attempt 163. Earlier status: nonmatching, 178 attempts. Round 79 (attempts 176 to 178, section at the end) put the test of the plane into a helper that is inlined late: retail's code, size and block order stay, but the pool of names is mixed (110 / 21 lines); the arms of the search must be entered at about 29 percent, and no late helper gives the slot row. No new form is saved; the base is still attempt 163. Earlier status: nonmatching, 175 attempts. Round 78 (attempts 171 to 175, section at the end) refuted the window of round 77: no uniform factor on the whole search loop fits, because the triangle branch takes the rounded frequency of the loop's exit by `j` behind vrp2. A factor on the loop body alone gives the slot row and the block order (attempt 173) but moves seven registers of the numerator block. No new form is saved; the base is still attempt 163. Earlier status: nonmatching, 170 attempts. Round 77 (attempts 168 to 170, section at the end) tested the lead that the slot row 0x1182 follows from a lower frequency of the numerator block: the arithmetic holds for the slot alone, but X of `c` then loses r9 in the search loop (attempt 168). A uniform scale of the whole search loop between 0.88 and 0.923 is what the slot, the registers and the block order allow together; the folded tests known (0.85, 0.933) lie outside it, and a folded test at the loop entry mixes the names (attempts 169, 170). No new form is saved; the base is still attempt 163 (`-form163.patch`, 4840 bytes, 57 / 13 lines). Earlier status: nonmatching, 167 attempts. Round 76 (attempts 164 to 167, section at the end) found one natural statement that adds an insn in front of gcse1 and no code (the index buffer as a byte pointer, cast at the use: attempt 165, no byte changed, 1886 insns; 1888 are needed), showed that `int index` cannot be retail's spelling in any place of its conversion, and read from attempt 167 (`-form167.patch`, 4836 bytes, 62 / 19 lines, 473 buckets, no flag) that the row 0x5e6 carries only 0x5ea, 0x10d8, 0x10da and the restores of `sl` / `r8` on the exits. The base is still attempt 163 (`-form163.patch`, 4840 bytes, 57 / 13 lines). Earlier status: Round 75 (attempt 163, section at the end) confirmed the count of round 74: with the test of the search loop spelled through a member flag (`quad.isQuad = quad.id != 0xffff; if (quad.isQuad) break;`) the test block counts 16 in dom1 and 13 in vrp2, dom1 leaves it alone, vrp2 threads the `wb` arm, and the four slot rows 20 / 36 of attempt 143 are gone with no other row changed (`-form163.patch`, 4840 bytes, 57 / 13 lines; the new base). The flag replaces the steering store of 143 and is itself steering: no natural spelling that counts 16 was found. Earlier status: nonmatching, 162 attempts. Round 74 (attempt 162, section at the end) worked on plain locals in place of the quad struct. It found why attempt 126 lost its block order (the start of `merged` split into two variables at out-of-SSA, by the order of three names), that the 473 buckets of 126 were the three copies of that split and nothing else, and that a form with four plain vectors and four plain indices (`-form162.patch`, 4800 bytes, 158 / 65 lines) has retail's block order with no steering statement at all. It also shows that no form with an early scalar `id` can have retail's exit copies: vrp1 threads the `wb` arm before `c` is scalar. Attempt 143 (`-form143.patch`, 61 / 13 lines) stays the base. Earlier status: nonmatching, 161 attempts. Round 72 (attempts 160 and 161, section at the end) tried the engine's scoped mapping classes for the two buffers: retail has them in other units and its tail has their shape, but the form with them (`-form161.patch`, 69 / 15 lines) is 8 lines behind attempt 143 (`-form143.patch`, 61 / 13 lines), which stays the base. The round also adds the front part of the replay of the free list and shows with it that no single assert of the tail solves the names. Earlier status: nonmatching, 159 attempts. Round 71 (attempts 158 and 159, section at the end) saved no new form; attempt 143 (`-form143.patch`, 61 / 13 lines) stays the base. It found why vrp2 leaves the join behind the search loop alone when the `push_back` stands in the loop (the limit of 15 statements of `thread_across_edge`: 15 real PHIs and the test), that the join can be threaded by vrp1 only on a PHI of constants, and that such a form still has a frame of 388; it also gives the rule for the pointer asserts in the function's tail, which the name model needs. Earlier status: nonmatching, 157 attempts. Round 70 (attempts 154 to 157, section at the end) saved no new form; attempt 143 (`-form143.patch`, 61 / 13 lines) stays the base. It found where the names of `b`, `c` and X of `d` come from (the ASSERT_EXPRs of vrp1, less the live thread PHIs; three live ones in place of four give full solutions of the name condition in the model), that 0xd8a is decided by the block chain at reload (the store of `push_back` must follow its compare), and that this stands against the frequency 4 of the triangle branch on every structure compiled so far. Earlier status: nonmatching, 153 attempts. Round 69 (attempts 152 and 153, section at the end) saved no new form; attempt 143 (`-form143.patch`, 61 / 13 lines) stays the base. It found the exact rule for the top of the free list in 073t (which loop header gives which names, in which order) and that the late scalar replacement creates the PHIs of the aggregates in the order of their declarations: a quad declared in front of `merged` takes the top of the pool. Calculated and refuted: no local aggregate gets a header PHI at 069t by being declared in front of the outer loop. Compiled and refuted: the quad declared in front of the loop and reset by `quad = SCollisionQuad();` (152: block order kept, 89 / 20 lines, no creation order meets the condition on its pool) or by `quad.id = 0xffff;` (153: block order lost). Earlier status: nonmatching, 151 attempts. Round 68 (attempts 150 and 151, section at the end) saved no new form; attempt 143 (`-form143.patch`, 61 / 13 lines) stays the base and 149 (53 / 16) the form with one more steering member. It listed the 13 PHIs of `merged` in 073t and found what the top of the free list is: the header PHIs that the header copy pass (070t) releases, plus four names that the pass takes and gives back, plus `k` of the first loop. No natural form around `merged` has 11 PHIs by calculation. Refuted by compile: `if (count > 0) { TriangleVector merged; for ... }` (150: 12 PHIs, but the entry block gets frequency 119 for 87, the second unmap block falls in line at 0x560, and the pool is another one) and `int j;` declared at the top of the function and not set in the else arm (151: one name earlier, not two, and `j` is copied at the latch of the outer loop, which retail does not do). Earlier status: nonmatching, 149 attempts. Round 67 (attempts 146 to 149, section at the end) corrected the name chain of the exit copies: retail needs `ic < cZ < id < dX < cY < dZ`, `id < cX`, `dY < dZ` on the names of the join inside the loop (the chain of rounds 62 and 65 had `cZ < ic` and `cX < id`, both wrong). Attempt 149 (`-form149.patch`, 4840 bytes, 53 / 16 lines) has the latch and the `wa`/`wc` exit right together for the first time and fails only `cZ < id` (the `wb` exit); attempt 143 (`-form143.patch`, 61 / 13 lines) has latch and `wb` exit right and fails only `id < dX`. 149 carries one more inferred member (`rd`) and is no better spelling; 143 stays the base without it. No creation order meets the whole chain on the pool of 143 / 146 with up to two extra scalars. Open besides: `sl`/`r8` at 0x5e6, the slots 20 / 36 / 52. Earlier status: nonmatching, 145 attempts. Round 65 (attempts 142 to 145, section at the end): attempt 143 (`-form143.patch`, 4840 bytes, retail's size, 61 / 13 lines) is the new base. It is attempt 129 with one store to a member of the quad on the break path of the search loop (`quad.other = j; break;`, never read, steering and marked). The store lives until the late scalar replacement, so the first jump threading pass threads the `wb` arm into its block, the block gets its PHIs by an SSA update, the store dies and the found code stands in front of the latch with no test and no dead arm. The round also found the rule for the predecessor order of the join behind the loop, which explains 119 to 121, 133 to 135 and 142. Open: the name order of the exit copies (no creation order solves it on this pool, with or without one or two extra scalars), `sl`/`r8` at 0x5e6, the slots 20 / 36 / 52, and a natural spelling of the statement on the break path. Earlier status: nonmatching, 141 attempts. Round 63 (attempts 136 to 141, section at the end) saved no new form; attempt 129 (`-form129.patch`, 4844 bytes, 72 / 17 lines) stays the base. It found the nearest mechanism so far for the exit copies: the first jump threading pass threads the `wb` arm through the test of `quad.id` into a block of one predecessor on the break path whose own test folds later (attempt 141, 4876 bytes, 112 / 30 lines; only that fold is missing, see the next step of round 63). Refuted: a store of `id` behind the arms (136 to 138) and a second test that stays inside the loop (139, 140). Earlier status: nonmatching, 135 attempts. Round 62 (attempts 131 to 135, section at the end) found how retail's join of the two break ways gets its PHIs: by an SSA update, in rising order of the names of the join inside the loop. Two forms give such a join (a conversion of the index in front of the arms, attempts 131 and 132; a statement on the break path, attempts 133 to 135); neither is retail's spelling, and the name order is still not retail's. Attempt 132 (`-form132.patch`, 4836 bytes, 60 / 19 lines) has the fewest differing lines; attempt 129 (`-form129.patch`, 4844 bytes, 72 / 17 lines) stays the base with the fewest masked lines and no refuted statement. Earlier status: nonmatching, 130 attempts. Round 61 (attempts 127 to 130, section at the end): attempt 129 (`-form129.patch`, 4844 bytes, 72 / 17 lines) is the new base. It is attempt 125 with the creation order `ib, ic, d, b, c, id` of the late scalar replacement, set by the member order and a dead preset of `ic` in the constructor; the comparisons with X of `b` and the index of `c` behind the loop are right with it. Open: the order of the exit copies (retail has `id` behind `d`, and `d` as Z, Y, X), `sl`/`r8` at 0x5e6 (one temporary short by calculation), slot 20 for 52. Earlier status: nonmatching, 126 attempts. Round 60 (attempts 121 to 126, section at the end) tested the style of the matched reader `CreateCollisions(void*)`: attempt 125 (`-form125.patch`, 4844 bytes, 83 / 25 lines) has raw mapped pointers, an inner block for `merged` and explicit unmap in place of the helper classes, at the line count of attempt 106; a list of `int`, plain locals with an index array, plain pointer reads and reference locals are refuted. Earlier status: 120 attempts. Round 59 (attempts 118 to 120, section at the end) refuted three natural spellings and saved no new form. Earlier status: 117 attempts. Attempt 116 (`-form116.patch`) has the retail size of 4840 bytes and every corner comparison right (83 / 35 lines), see the section of round 58 at the end. The best form by lines is still attempt 106 (`-form106.patch`, 4844 bytes, 82 / 28 lines), see the section of round 56. Attempt 105 (`-form105.patch`, 105 / 29 lines) has the retail size of 4840 bytes. Earlier status (round 54): Attempt 96 (`-form96.patch`, 129 / 55 lines) is close to attempt 78 by lines and has the ends of `push_back` right; attempts 94 and 95 (`-form94.patch`, `-form95.patch`) have nearly all corner comparisons, 0xd80, 0x1182 and the join at 0x1200 right. Earlier status: 90 forms and 93 attempts. See the section of round 53 at the end: attempts 87 to 90 are not better than attempt 86 by bytes; attempt 87 (`-form87.patch`) has the right order at 0xd80, and attempt 89 (`-form89.patch`) is the structure with the corners right. Earlier status: 86 forms and 89 attempts. The form to go on from is attempt 86 (`BatchGridCreateCollisionsList-form86.patch`): it has the retail size of 4840 bytes and the fewest differing bytes (716); see the section of round 52 at the end. Earlier status: 83 attempts. By line count the best form is still attempt 78 (`BatchGridCreateCollisionsList-form78.patch`, 4836 bytes). Attempts 82 and 83 (`-form82.patch`, `-form83.patch`) have the thin-quad block and nearly all corner comparisons right at the same time and are the better structure to go on from; see the section of round 51 at the end. Earlier status: 81 attempts, see the section of round 50. Earlier status: 77 attempts (see the section of round 49; attempts 68 to 76 are not better than attempt 65, and attempt 77 is an artificial diagnostic that must not be used as source). The best base is attempt 65 (`BatchGridCreateCollisionsList-form65.patch`, no artificial call); see the section of round 46 at the end. Earlier status: 64 attempts. The best base is attempt 64 (`BatchGridCreateCollisionsList-form64.patch`, one inferred empty call); attempt 62 (`-form62.patch`) is close to it without that call. See the section of round 45 at the end. Earlier status: 59 attempts. Attempt 59 (`BatchGridCreateCollisionsList-form59.patch`) is the best base: it has retail's angle loop latch, the thin-quad block and all six corner versions right; the known differences left are in register allocation. See the section of round 44 at the end. Earlier status: 57 attempts. Attempt 52 (`BatchGridCreateCollisionsList-form52.patch`) is still closest by instruction lines. Attempt 55 (`-form55.patch`) has retail's form of the angle loop's latch and a separate thin-quad block, but wrong
versions of two corner parts. See the section of round 43 at the end. Earlier status: The best form is attempt 52, see the section of round 42. Earlier status: Attempts 34, 45 and 47 (`BatchGridCreateCollisionsList-form34.patch`, `-form45.patch`, `-form47.patch`) are about equally close, each with a different part right; see the section of round 41 at the end, which also
corrects the open question of round 40. Earlier status: Attempt 41 (`BatchGridCreateCollisionsList-form41.patch`) solves the operand order of the corner comparisons but not the block order, see the section of round 40. The best base is attempt 34 (`BatchGridCreateCollisionsList-form34.patch`); attempt 35 (`-form35.patch`) has retail's place for the thin-quad
`continue`. Both patches apply to the saved source. See the section of round 39 at the end. The saved source is attempt 29, to be compiled with `-finline-limit=186`. `BatchGridCreateCollisionsList-form32.patch` turns it into attempt 32, which has retail's first 0x520 bytes but one register. See the section of round 38 at the end.

| attempt | size | frame | instruction ratio | change |
|---|---|---|---|---|
| 1 | 4596 | 372 | 0.318 | raw mapped pointers, explicit unmap at the end |
| 2 | 4640 | 388 | 0.343 | scope objects for the mapped streams with an `operator[]` that returns a reference |
| 3 | 4960 | 380 | 0.376 | `id == 0xffff && j < count` as the inner loop's test, no `break`; angle helper forced inline; unit flag `-fno-data-sections` |
| 4 | 4756 | 388 | 0.340 | attempt 2 with the angle formula written out, `if (k < 4) continue` for the thin-quad test, and `-fno-data-sections` |

Retail's frame is 380 bytes. The ratio is that of Python's difflib over the instructions
with operands, so a different register or stack slot counts as a difference. It understates
how close the block structure is.

The saved source is attempt 3, which has the best ratio and retail's frame size. Its inner
loop test is known to be wrong: retail leaves the loop straight from the `push_back` to the
quad checks, as `break` does in attempts 2 and 4.

## What is established

- `MappedIndices` and `MappedPositions` give retail's order at the end (free the merged list,
  unmap the vertices, unmap the indices) and the three separate index offsets of the inner
  loop. GCC 4.4 does not treat names of reference type as induction variables.
- `ab`, `ac` and `bc` have Z set to zero before the squared lengths are taken; the cross
  product uses the full vectors and the operand order of `crossProduct` in
  PhysicAttributes.cpp.
- Retail reads the counter through a section anchor at offset 4. That needs
  `-fno-data-sections` on the unit, and with it the unit's other functions measure the same.
  Retail's .bss order is `count` 0xaa54ec, `countcol` 0xaa54f0, `vHalf` 0xaa54f4.
- `insertVertexIndexOverflow` stands in for retail's local clone at 0x2cf858 (196 B) of
  `vector<SCollisionVertexIndex>::_M_insert_overflow_aux`. Its object code has the same 91
  instructions as the clone. A linked run still has to verify it as a local extra.

## Remaining differences

1. The outer loop's increment. Retail keeps `i` in r4 and computes `i + 1` and the next
   index offset in each early `continue` block. Attempts 2 and 4 do not: DOM threads the
   thin-quad `continue` past the outer loop's test, because `count > i + 1` is already known
   from the entry test of the inner loop. The outer loop then has two increments, and ivopts
   chooses differently. Attempt 3 avoids this only because its combined test hides that fact.
   A source with `break` in which the quad checks do not follow from the inner loop's
   entry test at the time of dom1 would give both properties. No such form is known.
   Replacing the `isThin` flag with a test of `k` did not help: vrp1 threads that as well.
2. The operand order of several corner comparisons. Retail compares `r` with `c` in that
   order for all three members, `b.X` before `q.X`, but `q.Y` and `q.Z` before `b.Y` and
   `b.Z`. GCC orders these by SSA version, so look at them again when 1 is solved.
3. Stack slots and registers throughout, which depend on 1.

## For other functions of this unit

- This function inlines `IBuffer::unmap` twice, so it is a second user of the kind that
  docs/matches/UpdateBillboards-research.md asks for.
- It owns `countcol`, which CreateCollisionCallbackWithSleep (0x2d65f4) needs in the unit's
  .bss before its own static.

## Sources of the facts

The body was written from the retail listing. Ghidra's decompiler output helped with the
first half only; it loses the control flow after that, because retail uses `bl` for long
branches inside the function.

## Reading of the whole listing (r19-less, nothing compiled, still 4 of 6)

- The inner loop leaves with `break`: after the `push_back` at 0x2d23a8 the code goes on to the four sides
  (0x2d23ac). The test `id != 0xffff` before the `push_back` is only made on the paths where `id = ic`
  (0x2d2064). Where `id = other` it is already known. The assignments in the saved source agree with this.
- `i + 1` and the index offset of the next triangle are computed once before the inner loop (0x2d1b5c and
  0x2d1bde) and in each early `continue`. Every `continue` then goes to one test at 0x2d1a54, also the thin-quad
  one at 0x2d28ac. That is one unthreaded outer test, whose inputs partial redundancy elimination made
  available on all edges.
- For DOM to leave this test alone, the quad checks must still be reachable from a path that skips the inner
  loop when dom1 runs. So the `break` must not have been threaded past the test of `id` in vrp1. A cause for this
  was not found. One idea is that the four indices are members of a structure which GCC splits only
  after vrp1. It is a guess, without support in the listing.
- Neither the nested `if` nor the late inliner effect applies. The conditions that are joined contain no calls, and
  a thin-quad helper would be inlined before vrp1 and give the same control flow as `isThin`.
- West Coast Hustle has no counterpart, by symbol or by source search.

## Diagnosis, round 21 (r21-d13, no new attempt)

Still 4 of 6 attempts. No form was found that keeps the `break` and stops DOM from threading the outer test, so
nothing was compiled for this function.

- As the second user of `IBuffer::unmap` it confirms the cause named in docs/matches/UpdateBillboards-research.md.
- The static initializer (0x2d41ac) and the matched functions need this function at retail's size (4840 bytes) before
  `countcol` can stand in the unit's `.bss`. See BatchGridStaticInitializer.md.

Free recheck 2026-12-25 (not counted): `nonmatching/rendering/BatchGridCreateCollisionsList.cpp` in today's `tu-batch-grid`: 4960/4840, 3160 differing bytes.

## Round 30 (2026-12-25, r30-w3): attempts 5 to 9, nine in total

All five were compiled with `-fno-data-sections` in place of `-fdata-sections`. The saved source is now attempt 9. It is
based on the unit as it was before `buildCollisions` and `isCollisionSegment` were matched, so take only the function and its
helpers from it. The two ratios are those of a sequence comparison over opcodes and over opcodes with operands.

| Attempt | Form | Size | Differing bytes | Ratios |
|---|---|---|---|---|
| 5 | the four indices in a local array, plain `j < count` loop with `break` | 4756 | 3118 | 0.705 / 0.319 |
| 6 | `int j = i; while (id == 0xffff && ++j < count)`, no `break` | 4864 | 2984 | 0.665 / 0.437 |
| 7 | attempt 3 with `if (id != 0xffff) { merged.push_back(j); break; }` and the joined loop test kept | 4850 | 2532 | 0.727 / 0.487 |
| 8 | attempt 7 with `int j = i + 1` before the test `i < count - 1` | 4850 | 2530 | 0.725 / 0.487 |
| 9 | attempt 8 with `push_back(j)` moved behind the loop, at the start of the quad branch | 4848 | 2562 | 0.728 / 0.491 |

Confirmed:

- Remaining difference 1 above is solved by attempt 7. The joined condition `id == 0xffff && j < count` is kept in a bool
  temporary, so dom1 does not learn `i + 1 < count` from the entry of the inner loop and leaves the outer loop's test
  alone. The `break` still gives retail's direct exit from the `push_back`. The frame is 380 bytes and most
  stack slots agree.
- Attempts 8 and 9: the tree sink pass moves `j = i + 1` below the test `i < count - 1` again. Retail computes it once, before
  that test, and keeps it in r8 for both arms. So in retail the value has a use in both arms at that time, probably
  the outer loop's increment.

What still differs, mostly the order of blocks:

- The third area check continues in line in retail; ours places that copy after the next test.
- After `normalize()` retail falls into the inner loop and has the minimum and maximum section of the plain triangle at the end
  (0x2d26f8 on). Ours has that section first.
- The inner loop starts at its top in retail. Ours is rotated and entered in the middle.
- At the test of `normal.Z` retail has the `>= 0.17364822f` case in line, ours the other one.

Next idea: a form in which the outer increment shares the value `i + 1` with `j`, and the reason for the lower
estimate of the triangle section. The size of 4840 bytes is needed before `updateBillboards`, CreateCollisionCallbackWithSleep
and the static initializer can be added to the unit.

## Round 31 (2026-12-25, r31-w4): attempts 10 and 11, eleven in total

The saved source is still attempt 9. Both forms start from it and only change the three tests of the squared side lengths.

| Attempt | Form | Size | Differing bytes |
|---|---|---|---|
| 10 | all three tests in an inline helper that returns one bool | 4776 | 3087 |
| 11 | the first test alone, the last two in an inline helper that returns one bool | 4776 | 3088 |

A condition joined into a bool by an inline helper raises the frequency of the code behind it (VehicleCamera::update and
MenuManager::_drawMap were matched with such helpers). Here that is wrong, and the dumps give the reason:

- PRE only inserts a value into the early `continue` blocks when an edge on which the value is already known counts as hot.
  In attempt 9 the edges out of the loop body are cold, so the outer loop keeps one `i + 1`, and the copies in the `continue`
  blocks come from the later RTL pass. In attempts 10 and 11 the edges are hot. PRE then creates six more uses of
  `i + 1`, and ivopts takes a counter that starts at 1 (cost 52 against 76 for one that starts at 0). Retail keeps `i`
  in r4, a counter that starts at 0. So the body must stay as cold as in attempt 9.
- Retail still computes `i + 1` once before the test `i < count - 1`. In attempt 9 the sink pass moves it below the test,
  because vrp1 has already threaded the path that skips the inner loop past the test of `id`, which removes the use of `j`
  on that path. This suggests, without proof, that retail threads this path only in dom2 or vrp2, after the sink pass.
  That would also give the triangle section its low estimate and its place at the end of the function.

Next step: find a natural form in which vrp1 and dom1 cannot thread the test of `id` after the inner loop. One way is
more than 15 statements between the loop and the test. Moving the four side vectors there gives only 12, so it was not compiled.

## Round 32 (2026-12-25, r32-w3): saved form rebuilt with dumps, no new form compiled, eleven attempts in total

What the listing and the dumps add:

- The offset of the next triangle is computed once in each arm (0x2d1b70 and 0x2d1bde), which is what RTL partial redundancy elimination does with a value that only one arm
  uses. `i + 1` (0x2d1b5c) stands before the test. So at the end of the tree passes `j = i + 1` was still in the block of the test `i < count - 1`, and the sink pass did
  find a use of `j` on the path that skips the inner loop. The test of `id` after the loop was therefore still a real join when the sink pass ran, and
  neither vrp1 nor dom1 had threaded it. Only a pass after sink (vrp2, dom2, or a jump pass on RTL) can have removed it.
- The inner loop of retail tests only `j < count`, in the copied header (0x2d1bd0) and at the bottom (0x2d21b4). The joined test of attempts 3 and 7 to 9 is thus not
  retail's. It only hides the entry condition from dom1, which an unthreaded join would do as well.
- A source `if (j < count)` instead of `if (id != 0xffff)` after the loop is ruled out: the path that skips the loop would need a compare there, and retail has none.
- The four side vectors were not computed before the test. The saved form, which fills `sides` after `push_back`, gives retail's instruction sequence for
  them (only the first side stays in registers, the other three are read again from the array). So the idea of a join with more than 15 statements has no
  candidate left except the three index subtractions, which are far too few.
- A bool that holds `id != 0xffff` does not stop vrp1 as far as the source of GCC 4.4 is remembered here; this was not tested.

Still open: what kept the join from being threaded before the sink pass. One mechanism that fits every fact above is `id` in memory until tree PRE
(088), which replaces a load at the join by constants and leaves the threading to dom2. It needs an object that neither scalar replacement pass can split (for example one
with a variable index) and whose stores are dead afterwards. No use of such an object is visible in the listing, so no form was compiled.

## Round 33 (2026-12-25, r33-w1): attempts 12 to 16, sixteen in total, parked

The saved source is now attempt 12. All forms were compiled with `-fno-data-sections` in place of `-fdata-sections`. The differing bytes are counted
by position in the object file with relocations unresolved, so they are comparable with each other but not with the older tables; attempt 9
has 3863 when it is counted this way. The ratios are those of a sequence comparison over opcodes, and over opcodes with operands where stack and
literal pool offsets are masked.

| Attempt | Form | Size | Differing bytes | Ratios |
|---|---|---|---|---|
| 9 (rebuilt) | saved form of round 30 | 4848 | 3863 | 0.726 / 0.684 |
| 12 | attempt 9 with a plain `j < count` loop, `if (id != 0xffff) break;`, and the four sides computed into named vectors before `if (id != 0xffff)` | 4824 | 3842 | 0.776 / 0.680 |
| 13 | attempt 12 with `if (id == 0xffff) continue; merged.push_back(j); break;` in the loop | 4856 | 4033 | 0.721 / 0.594 |
| 14 | attempt 12 with `if (id == 0xffff) continue; break;`, `push_back` behind the loop | 4844 | 4338 | 0.577 / 0.507 |
| 15 | attempt 12 with `while (id == 0xffff && j < count)`, each `continue` with its own `++j`, and `if (id == 0xffff) ++j;` at the end | 4812 | 4572 | 0.438 / 0.605 |
| 16 | attempt 12 with `if (j < count) do { ... } while (id == 0xffff && ++j < count);` | 4864 | 4316 | 0.652 / 0.539 |

Confirmed in the dumps:

- The question left open in round 32 has an answer. The four named side vectors are 12 subtractions with their copies, which is more than the 15 statements that
  vrp1 and dom1 are willing to copy, so the join stays. The sink pass then moves the subtractions into the quad arm, and vrp2 threads the small join.
  `j = i + 1` keeps a use in both arms at the time of the sink pass and stays before the test `i < count - 1`, as in retail. The remark of round 31 that 12
  subtractions are not enough was wrong. The statement of round 32 that the sides were not computed before the test does not hold either, because the sink
  pass moves them.
- `push_back(j)` has to stay behind the loop. In the loop (attempt 13), `j` is sunk again and vrp2 does not thread the join.

What still differs is the order of blocks, and it follows from the estimates of the inner loop. An exact simulator of the block reordering pass was
run on attempt 14 with changed estimates. Of the 78 neighbouring pairs of blocks from `normalize()` to the end of the quad branch, 75 come out as in retail when

- the loop header has a frequency of 81 to 92, where attempt 12 has 137 and attempt 14 has 35 (the entry block has 87). That is a chance of about 8 to
  9.5 percent per round of leaving the loop;
- the test `id != 0xffff` at the end of the arms with `id = ic` leans to the quad side by at least 40 percent.

No tested form gives both. `break` under a plain test is estimated at 4.5 percent, and the paths that are threaded use all of it up, so the test ends at 0 percent.
`continue` with a separate `break` gives 72 percent, but then 17 percent of the rounds leave through it. The joined condition of attempt 15 gives a header of 81, but
the loop keeps a second test of `id` at its top. The guard of attempt 16 halves the frequency of the loop (28). By calculation, a test of `other` that passes
in 28 percent of the cases together with a test of `id` at 50 percent would fit. GCC estimates `!= 0xffff` at 72 percent for every
spelling that was probed (direct, inline helper, member function, bool, int, short), so no source for these two numbers is known.

Next step: find what gives `other == 0xffff` and `id == 0xffff` these estimates. One attempt of this visit was left unused, because no form was justified.

## Round 34 (2026-12-25, r34-w1): attempts 17 to 22, twenty-two in total, parked

The saved source is now attempt 22. Flags and counting are those of round 33. Attempt 12 was rebuilt with dumps first (4824 bytes, 3844 differ, 0.776 / 0.679).
The byte counts by position say little here, because one block that stands elsewhere shifts everything behind it; the ratios and the block order are the better measure.

| Attempt | Form | Size | Differing bytes | Ratios |
|---|---|---|---|---|
| 17 | attempt 12 with `facesUp` stored last in the constructor of `SCollisionVertexIndex`, nested ifs in place of the `continue`s, `while (id == 0xffff && j < count)`, `if (id == 0xffff) ++j;` | 4772 | 4593 | 0.448 / 0.591 |
| 18 | attempt 17 with `bool isFound` outside the loop, `while (!isFound && j < count)`, `if (id != 0xffff) isFound = true; else ++j;` | 4892 | 4375 | 0.429 / 0.589 |
| 19 | attempt 12 with `facesUp` last and `bool isFound = false; if (id != 0xffff) isFound = true; if (isFound) break;` at the end of the loop | 4840 | 4292 | 0.739 / 0.681 |
| 20 | `for` with nested ifs, `isFound` set inside `if (other != 0xffff)`, `if (isFound) break;` reached in every round | 4864 | 4309 | 0.743 / 0.603 |
| 21 | attempt 20 with `isFound = false` in explicit `else` arms, so that the found edge comes first at the join | 4864 | 4319 | 0.699 / 0.643 |
| 22 | nested ifs without a flag, `if (id != 0xffff) break;` as the last statement, reached in every round | 4868 | 4336 | 0.854 / 0.718 |

The two differences in the call targets are explained:

- Retail has two `memcpy` calls and the saved form had one, because retail stores `facesUp` after the four indices. With `facesUp` stored first, the ends of the two arms
  (`true` and `false`) were identical and the compiler merged them. With `facesUp` last, both calls are there (358 calls in retail and in ours).
- The other name is only that of our stand-in. `insertVertexIndexOverflow` stands for retail's local clone
  `_ZNSt6vectorI21SCollisionVertexIndex13GameAllocatorIS0_EE22_M_insert_overflow_auxEPS0_RKS0_RKSt12__false_typejb.clone.21` (0x2cf859, 196 bytes).
  A match has to map it as a local extra.

Confirmed causes:

- The estimate for leaving the loop is 9 percent divided by the number of exits. Retail's header frequency needs both exits to be reached in every round. The `continue`s of
  attempt 12 went around the second exit and gave 137. This was the open question of round 33; `other == 0xffff` and `id == 0xffff` need no unusual estimates.
- A flag is wrong: its test is threaded completely in vrp1, which leaves the latch (attempt 20) or the found path (attempt 21) with the wrong frequency.
- In attempt 22 the inner loop, the quad branch and the angle loop have retail's block order.

What still differs:

- One block stands in the wrong place, and it moves the tail. Retail has the block at 0x2d1b66 (from the test `i < count - 1` to the test of `ib`, `ic` and `ia` for their minimum and
  maximum) end with a jump to 0x2d26f8. Ours falls through, and the whole triangle branch follows it. The block order simulator (exact on attempts 20 to 22) gives retail's order
  in all 87 neighbouring pairs that were checked when that block has frequency 0, the exit from the latch 4 and the block at 0x2d26f8 4. Attempt 22 has 4, 4 and 8. The 8 arises
  when vrp2 threads the join of the test `id != 0xffff` behind the loop. In all dumps looked at (attempts 12 and 19 to 22), the block that is kept there has the frequency of the
  first edge into the join, which is the edge from `i < count - 1` (8). The exit from the latch has 4. That the first edge decides is an observation, not read from the compiler's source.
- `j` is stored too early. Retail stores `i + 1` at 0x2d1bce, after `center` and directly before `j < count`. Ours stores it before `i < count - 1`.
- Registers and stack slots differ, and the order in which the variables of the outer loop are set to zero differs (0x2d169a to 0x2d16a6).

Next step: `int j;` without a value before the test `i < count - 1`, and `for (j = i + 1; j < count; ++j)` behind `center`. The place of the store in retail supports this directly. Then look
at the order of the edges into the join of `id != 0xffff`: the exit from the loop has to come before the edge from `i < count - 1`.

### Use as an open extra

Attempt 19 is kept as `BatchGridCreateCollisionsList-form19.patch`, a change to the saved source. It is further from retail than attempt 22, but it has exactly retail's size (4840 bytes) and puts
`countcol` at offset 4 of the section anchor. As an open extra of `tu-batch-grid` it could unblock updateBillboards (0x2d1084), CreateCollisionCallbackWithSleep (0x2d65f4) and the static initializer
(0x2d41ac). This was not tried in round 34: the six attempts were used, and compiling an earlier form again counts as one. The size has to be checked again
in today's unit, whose class views differ from those of the copy.

## Open extra in `tu-batch-grid` (r34-w1, 2026-12-25): no attempt, still twenty-two in total

Form 19 now stands in `src/game/rendering/CCustomBatchGridSceneNode.cpp` at the function's retail place, as an open extra. It does not match and earns no credit. The saved source
in this folder is still attempt 22, which is the start for further work on the function itself.

In today's unit form 19 has 4832 bytes instead of 4840. The final GIMPLE is the same as in the old copy; two values change places between r8 and sl. The RTL pass
gcse1 walks its expression table in the order of the hash buckets, and `i + 1` now comes before `ivtmp + 6`. The bucket contains the register number, and the number of
`ivtmp` is 7 lower than in the old copy, because ivopts reserves registers for each multiplication cost that it looks up for the first time, and other functions of the
unit now do that first. A register number at least 5 higher restores the old order.

Two compiles were made that only try to restore the size, of the six allowed:

| Compile | Change to form 19 | Size |
|---|---|---|
| 1 | the four `getLength()` calls written out as `sqrt` of `getLengthSQ()` | 4832 |
| 2 | one variable `value` for `side`, `scale` and `angle`, and one `k` for both loops (compile 1 undone) | 4840 |

In compile 2 each reuse of a variable gives one more register with a number below that of `ivtmp`, five in all. The two shared variables are not derived from
the listing. Do not take them as evidence for the retail source.

Of the bindings that it uses, only `__aeabi_uidiv`, `__aeabi_f2d`,
`__aeabi_d2f`, `__aeabi_fcmpgt`, `memmove`, `sqrt` and `sqrtf` have no proven user in the unit; they are listed in `open_extras`.

## Round 35 (2026-12-25, r35-w5): attempts 23 to 28, twenty-eight in total, parked

The saved source is now attempt 28. Attempt 22 was rebuilt unchanged first. The differing bytes are counted by position without the relocated ones. The ratios are new: a sequence
comparison of opcodes with call targets, and of instructions with stack offsets, pool offsets and branch targets masked. They are comparable only inside this table.

| Attempt | Form | Size | Differing bytes | Ratios |
|---|---|---|---|---|
| 22 (rebuilt) | saved form of round 34 | 4866 | 2961 | 0.856 / 0.710 |
| 23 | `int j;` before the test `i < count - 1`, `for (j = i + 1; ...)` behind `center` | 4866 | 2952 | 0.858 / 0.707 |
| 24 | attempt 23 with `else { j = count; }` at the test `i < count - 1` | 4844 | 2413 | 0.926 / 0.779 |
| 25 | attempt 24 with STLport's `_M_insert_overflow` as an ordinary member template in place of the growth code written into `push_back` | 4840 | 2112 | 0.927 / 0.776 |
| 26 | attempt 25 with `-finline-limit=190` | 4840 | 2112 | the same bytes as attempt 25 |
| 27 | attempt 25 with `-finline-limit=186` | 4804 | 2785 | 0.951 / 0.857 |
| 28 (saved) | attempt 27 with `else { id = 0xffff; }` | 4800 | 2302 | 0.950 / 0.856 |

Attempt 26 was a mistake: the limit was not low enough (see below), so it measured nothing.

Confirmed causes:

- The join of `id != 0xffff` (the open point of round 34) is solved. A non-empty else arm that is folded early puts the exit of the loop before the edge from `i < count - 1`. The kept block then has
  frequency 4 instead of 8, and the triangle branch stands at the end of the function as in retail. The arm itself is inferred.
- Which value the else arm sets matters. With `j = count` a freed low SSA version is used again for `i`, and dom1 turns the test around (`i < count - 1` in place of retail's `count - 1 > i`,
  0x2d1b62). With `id = 0xffff` the test is retail's.
- Retail splits the vector `merged` into scalars in the late pass (073 sra), not in the early one (033 esra). With the early split the loop header copy (070 ch) gives the three members new names in reversed order.
  That shows in the zero stores (retail: r5 for the start, then the finish, then the end of storage, 0x2d169a to 0x2d16a6), and it made the start pointer change between r5 and r7 on every round.
  Attempts 27 and 28 have retail's stores and keep the pointer in one register.
- The late split needs the address of `merged` to be passed to a call while the early inliner runs. STLport's `_M_insert_overflow` does that when it is too large for the early inliner. It is estimated at 95
  instructions, and the limit for one function is half of `-finline-limit`. So the unit's limit has to be below 190. The full STLport 5.1 spelling (allocator proxy, `__fill_n`, `_M_set`) is estimated
  slightly lower, so a more faithful spelling does not lift it over the 100 instructions of `-finline-limit=200`. This was measured on a snippet that holds only the vector.
- The limit of 200 is not required by the unit. A copy of the unit without this function gives the same object comparison at 200, 186 and 170. At 156 the D1 destructor is no longer retail's.
  So the unit allows about 157 to 189. The unit in `src` still uses 200, because nothing that is matched needs the change.

What still differs in attempt 28:

- The block that follows the first area test (0x2d1a46). Retail has a `continue` block of its own there, the outer loop's test and the end of the function follow it, and the other two tests come later. In ours the blocks of the first and the last
  test use the same scratch register, are merged before the block reordering, and therefore stand elsewhere. This is a result of the register allocation, not of the branch estimates.
- The address of `sides` (0x2d23ac) is kept at sp + 52 in retail and in r5 in ours. The operand order of about ten corner comparisons (0x2d2242 to 0x2d2282) differs, which follows the SSA versions.
- The two `push_back` calls at the end are merged in ours up to the `memcpy`, because their registers agree. In retail they do not.

Next step: keep attempt 28 with a limit of about 170 and look at the SSA versions of `b`, `c` and `point` in dom1, since they decide the order of the corner comparisons and, through the register
numbers, probably the rest. The versions change with every temporary of the inlined helpers, so check `transformVect`, `crossProduct`, `getLength` and `operator==` against views that are proven in other
units before the function's own statements are varied again.

## Round 36 (2026-12-25, r36-w6): nothing new compiled, 28 attempts in total, parked

Form 28 was rebuilt unchanged with dumps: 4800 of 4840 bytes. 81 percent of the instructions agree exactly, 86 percent without the stack offsets and 94 percent without the register names.

- **The 40 missing bytes have no cause of their own.** They are one `continue` block (retail 0x4c2 to 0x4ce) and the end of the second `push_back` (retail 0x1238 to 0x1258). Ours merges both with equal code elsewhere, because the
  registers happen to agree. This follows from the reload registers, which are one step off from retail 0xb8 on.
- In the loop over the angles retail keeps the address of `lengths` at sp+52 and a separate copy of the index at sp+0. Ours has the address in r5 and spills another value.
- **The operand order of the comparisons comes from the reuse of SSA names.** `b` and `c` are split into scalars in the late SRA pass (073). Their names in the loop header, the latch and the exit come from the list of released names, the last
  released first. They are handed out in the order b.Z, b.Y, b.X, c.Z, c.Y, c.X. A comparison puts the lower name first. In form 28 b.Z, b.Y and c.X get low names in the header. Retail's comparisons need a low name for b.X and high ones (above those of
  `r`, 1113 to 1139) for the other five.
- The low names were released by the loop header copying pass (070): the PHIs of the j loop for the three indices, the three parts of `d`, and j itself. A shift of the list by any number of names does not give retail's pattern, so the number or
  the order of the PHIs in that loop header must differ.

Next: a form in which other variables, or `d` in another way, pass through the header of the j loop. No such form is suggested by the listing, so no attempt was used. The limit 186 was not questioned again.

## Round 38 (2026-12-26, r38-w2): attempts 29 to 33, thirty-three in total, parked

Attempt 28 was rebuilt unchanged first (4800 bytes, the same object as before). All forms use `-finline-limit=186`. The differing bytes are counted by position without the relocated ones. The
ratio compares the disassembly aligned by instruction, first with registers and then with registers masked; it is not the ratio of the earlier sections. The last column counts the aligned
lines that differ in the same two ways.

| attempt | change | size | differ | ratio | lines |
|---|---|---|---|---|---|
| 28 | rebuilt | 4800 | 2302 | 0.813 / 0.944 | 481 / 205 |
| 29 (saved) | attempt 28 with the search as `for (unsigned int k = 0;; ++k) { if (k >= merged.size()) break; if (merged[k] == i) { isMerged = true; break; } }` | 4800 | 1506 | 0.837 / 0.954 | 420 / 164 |
| 30 | attempt 28 with `while (k < merged.size() && merged[k] != i) ++k; if (k < merged.size()) continue;` | 4848 | 3107 | 0.500 / 0.845 | 1424 / 568 |
| 31 | attempt 30 with the size and the list in locals before the loop | 4816 | 2518 | 0.606 / 0.852 | 1074 / 538 |
| 32 (patch) | attempt 28 with `for (unsigned int k = 0; k < merged.size(); ++k) if (merged[k] == i) goto nextTriangle;` and the label at the end of the outer loop's body | 4818 | 2403 | 0.807 / 0.874 | 632 / 494 |
| 33 | attempt 32 with `MappedPositions::operator[]` returning the vector by value | 4818 | 2550 | 0.769 / 0.850 | 730 / 587 |

What the dumps show:

- The register rotation at the start of the function follows the order of the blocks in the insn chain, because reload takes its scratch registers in turn. The search for `i` in `merged`
  decides that order. In attempt 28 the edge of a hit is the first one at the join behind the search. vrp1 threads both edges, keeps the original block for the first edge, and puts the code
  that follows the search in a copy at the end of the chain. Retail has that code inside the chain.
- Retail needs three things together: the test at the bottom of the search loop, the copies of the peeled first round at the end of the chain, and the code behind the search inside the chain.
  Attempt 29 gives only the third. Attempt 32 has no join and gives all three: 0x0 to 0x520 equal retail with the stack slots, except that 0x43a and 0x43e use r3 for r1.
- A `&&` in the condition of the search becomes a temporary with an estimate of 50 percent. That makes the search loop cold (attempts 30 and 31).
- In attempt 32 the triangle branch is laid out inline at 0x55a and not at the end of the function. The block behind the search has the frequency 450 in place of 440, and the head of the
  triangle branch then ties at 4 with the exit of the j loop. The block order simulator reproduces attempts 29 and 32 exactly. In it, a frequency of 3 for the head of the triangle branch, or of 5
  for the exit of the j loop, gives retail's order there. Joining the two angle tests of the triangle in one condition does not, by simulation.
- The operand order of the corner comparisons depends on the SSA versions that the sra pass gives to the members of `b` and `c` in the header of the j loop. The lower version comes first. Retail
  needs a version below those of the corners (about 1030 to 1140) for `b.X`, and higher ones for the other five members. In attempt 32 they are b.X 1347, b.Y 6, b.Z 261, c.X 4, c.Y 1353 and
  c.Z 1350, so four of the six are wrong. The pass takes released versions, first for `merged` (13), then for `b` (9) and `c` (9), and the ch pass released most of them from the loop headers. In the
  list of attempt 32 no order of declaration of `merged`, `b` and `c` gives all six.
- Attempt 33 was meant to leave `normal` out of the memory partition, which would release more versions. The alias dump shows that the partition takes all 17 symbols in one step in both forms,
  so the number of loads does not matter here.

Next step: start from attempt 32, since its first part is retail's. Look for a form of the triangle branch or of the end of the j loop that breaks the tie of the two frequencies, and measure
the comparisons again after that. One attempt of this visit was left unused, because no form was justified.

## Round 39 (2026-12-26, r39-w2): attempts 34 to 37, thirty-seven in total, parked

Attempts 29 and 32 were rebuilt unchanged first and gave the same objects as before. All forms use `-finline-limit=186`. The columns are those of round 38. No linked run was made, and the unit in `src` is unchanged.

| attempt | change | size | differ | ratio | lines |
|---|---|---|---|---|---|
| 34 (patch) | attempt 28 with the four vectors `a` to `d` declared in front of the four index reads | 4796 | 1555 | 0.848 / 0.957 | 385 / 154 |
| 35 (patch) | attempt 34 with the four lengths and the angle loop in an inline helper `isThinQuad(const vector3df* sides)` that returns from inside the loop | 4784 | 1555 | 0.842 / 0.935 | 418 / 245 |
| 36 | attempt 35 with the lengths computed in the caller and passed as a second pointer | 4792 | 1564 | 0.828 / 0.930 | 498 / 263 |
| 37 | attempt 35 with the helper taking the four sides as `const vector3df&` and holding the array `sides` itself | 4808 | 1565 | 0.819 / 0.949 | 496 / 179 |

**The first cause is solved by the order of the declarations.** The block order simulator gives retail's complete order only if the code behind the search has a frequency of about 408 to 448 and the block of the
thin-quad `continue` (retail 0x1290) has 1 or 2. So the search ends in a joined flag (440), not in a `goto` (450, attempt 32). The chain order that spoiled attempt 28 goes away when the vectors are declared before the
index reads: the label of their constructor keeps the block in place, and the copy at the end of the insn chain holds only dead stores and disappears. In attempt 34 the bytes 0x0 to 0x520 equal retail's, except for the stack slots
32 and 36, which are exchanged, and r1 in place of r3 at 0x43a and 0x43e.

**The thin-quad block depends on a copy of the start pointer of `merged`.**

- In attempts 34 and 37 the pass out of SSA form leaves a copy `merged$_M_start = ...` on the two thin edges. The block that it makes for them gets what is left of the 880 of the outer join after the integer frequencies of all other
  edges are taken off, which is 15. It then stands too early (0xffc in attempt 34).
- In attempt 35 the versions of the pointer are coalesced, the edges go to the join directly, and the block stands at retail's place with retail's instructions (`mov r5, fp`, `bl 438` at the end).
- The helper is inferred. The difference comes from the SSA versions of the members of `merged`, so attempt 35 does not prove that retail has a helper.

**What is left is the handing out of SSA versions in the late SRA pass (073).** It decides three things: the coalescing above, the operand order of the corner comparisons (0xc26 to 0xc44 and others), and through them the registers.

- The pass takes released versions from a list, 13 for `merged`, then 9 for `b` and 9 for `c`, three for each member (header, latch and exit of the j loop). The headers of the six members therefore take the places 1, 4, 7, 10, 13 and
  16 behind those of `merged`. Retail needs a low version only at place 7 (`b.X`).
- In attempts 34 and 35 the low versions form a run of six in that list: the three members of `d`, then `id`, `ic` and `ib`, which are released from the header of the j loop. A run of six always covers two of the six places. It cannot
  give retail's pattern, however far the list is shifted.
- So in retail the members of `d` are not in that run. Either `d` is split in the late pass too, like `a`, `b` and `c`, or its versions are high. If `d` is late, the list has to be 4 or 5 entries longer in front of the run. This is a calculation on the
  list of attempt 34, not a measurement.

Other differences of attempt 34 are listed for the next visit: the address of `lengths` (retail sp+52, ours r5) and the copy of the loop index at sp+0, the tails of the two `push_back` calls (one `memcpy` call in place of two), the store
order of the shorts at 0x1064 and 0x1226, and the slots 196 and 204. In attempt 37 the constructor loop of `sides` has separate registers for its bound and for the address of `lengths`, as retail has at 0xd90 to 0xda8.

Next step: a natural form in which the address of `d` is passed to a call that the early inliner leaves alone, as `transformVect` does for `a`, `b` and `c`. Compute the list of released versions from the dumps 070t.ch and 073t.sra before anything is
compiled. None is suggested by the listing, so two attempts of this visit were left unused.

## Round 40 (2026-12-26, r40-w1): attempts 38 to 43, forty-three in total, parked

Attempt 34 was rebuilt unchanged first and gave the same object as before. All forms use `-finline-limit=186`. The columns are those of round 38: in the last two, the first value counts registers and stack slots and the second does not.
No linked run was made, and the unit in `src` is unchanged.

| attempt | change | size | differ | ratio | lines |
|---|---|---|---|---|---|
| 38 | attempt 34 with a struct `SCollisionCorner` (index and position, constructor sets the index to 0xffff) for `a` to `d`, and the choice of the free corner with the barycentric test in a helper `mergeNeighbour`, called once in the j loop | 4850 | 2543 | 0.552 / 0.810 | 1332 / 699 |
| 39 | attempt 38 with `j = 0` in place of `d.index = 0xffff` in the else arm of `i < count - 1` | 4850 | 2544 | 0.553 / 0.810 | 1324 / 697 |
| 40 | attempt 39 with `int j = 0` in front of the test and `isMerged = false` in the else arm; object identical to attempt 39 | 4850 | 2544 | 0.553 / 0.810 | 1324 / 697 |
| 41 (patch) | attempt 40 without the else arm | 4844 | 2480 | 0.587 / 0.859 | 1152 / 491 |
| 42 | attempt 41 with the whole j loop in a helper that returns `j` | 4896 | 2429 | 0.677 / 0.843 | 1021 / 596 |
| 43 | attempt 41 with `mergeNeighbour` returning whether `d.index` was set, through `return true` and `return false` | 4852 | 2513 | 0.627 / 0.848 | 1030 / 563 |

None is better than attempt 34 (4796, 1555, 0.848 / 0.957, 385 / 154). That stays the best base by every measure except the size, where attempt 41 is 4 bytes from retail.

**The operand order of the corner comparisons is reproduced (attempts 39, 40, 41 and 43).** The cause named in round 39 is confirmed by the dumps:

- `d` has to be split into scalars in the late SRA pass, together with its index. A helper that takes the corners by reference and is inlined late does that.
- The pass takes released versions from a last-in, first-out list: 13 for `merged`, then three for each member of `b`, `c` and `d` (header, latch and exit of the j loop), with the members of one corner in reverse order of
  their first access. With the index in the same struct as the position, the one low version of the list lands on `b.X`, and the others are high.
- In attempt 38 `c.Z` still gets a low version. In attempt 39 `j` has no PHI at the header of the outer loop, which shifts the list by one, and all six members are as retail needs them.
- The versions were calculated from the dumps before attempts 38 and 39 were compiled, and the result agreed. This shows that such a form gives retail's order. It does not prove that retail has this struct or this helper; both are inferred.

**What is left is the block order.** All these forms lay out the head of the triangle branch inline at about 0x55a and not at the end of the function.

- In attempts 38 and 39 the empty else arm outlives the early passes, because `d.index` is in memory and `j` has its address taken by `push_back` until pass 052. When it is removed, the edge that skips the j loop
  is the first one at the join. In attempt 40 the arm is gone in 030t, but the skip edge is the first one there too, and the object does not change.
- In attempt 41 an edge of the j loop comes first in 054t and 064t, as in attempt 34, but the triangle branch still stands inline. So the order of the edges alone is not the cause.
- The profile of attempt 41 differs from that of attempt 34 inside the j loop. The early-return prediction (39 / 61 percent) applies to the edges that go to the return block of the helper. Attempt 43 removes it: most of the frequencies in
  the choice of the corner return to those of attempt 34 (62, 31, 16, 8), and the triangle branch still stands inline. So that prediction is not the only cause either.
- The remaining cause is not known. Attempts 38 to 43 also differ from retail in the registers of the j loop. That was not traced to a cause.

Next step: rebuild attempts 34 and 41 and compare the passes from 064t to 117t at the join behind the j loop and at the test of `d.index`, to find which copy of the join becomes the head of the triangle branch and where its frequency
comes from. A form is worth compiling only when the block order simulator puts the triangle branch at the end with the versions above unchanged.

## Round 41 (2026-12-26, r41-w5): attempts 44 to 49, forty-nine in total, parked

Attempts 34 and 41 were rebuilt unchanged first and gave the figures of the tables above. The unit in `src` is unchanged and no linked run was made. The columns are those of round 38.

| attempt | change | limit | size | differ | ratio | lines |
|---|---|---|---|---|---|---|
| 44 | attempt 41 with the j loop as `for (j = i + 1;; ++j) { if (j >= count) break; ...` | 186 | 4820 | 2295 | 0.604 / 0.895 | 1070 / 352 |
| 45 (patch) | attempt 34 with that loop, no else arm, the four corners in one struct `SCollisionQuad`, no helper | 186 | 4800 | 1576 | 0.838 / 0.936 | 423 / 234 |
| 46 | attempt 45 with four separate `SCollisionCorner` variables | 186 | 4796 | 1454 | 0.834 / 0.957 | 428 / 151 |
| 47 (patch) | attempt 44 with the choice of the free corner in the caller (`SCollisionCorner other`) and only the barycentric test in a helper `addCorner`, which tests `corner.index` first and returns `d.index != 0xffff` | 180 | 4808 | 1539 | 0.847 / 0.955 | 403 / 161 |
| 48 | attempt 47 with the test of `other.index` in the caller (`&&`), and the helper ending in `if (d.index == 0xffff) return false; return true;` | 178 | 4816 | 1837 | 0.711 / 0.831 | 903 / 652 |
| 49 | attempt 48 with the result ignored and `if (d.index != 0xffff) break;` in the caller | 178 | 4824 | 2515 | 0.515 / 0.687 | 1650 / 1207 |

**Why the triangle branch moves (confirmed).** It is the order of the edges into the join behind the j loop. vrp2 (116t) threads all edges into that join. The target of the join's first edge keeps the original block and the frequency of that
edge alone; the other target becomes a copy with the proper sum.

- In attempt 34 the exit of the loop condition comes first. The head of the triangle branch keeps the original block with frequency 4, and the block goes to the end of the function as in retail.
- In attempt 41 the `break` edge comes first. The triangle branch is the copy with frequency 12 and is laid out inline at 0x55a. With 0 and 4 put into the dump of attempt 41, the block order simulator gave retail's order.
- The order in attempt 41 comes from an empty forwarder block at the join, which is removed at 028t; that swaps the first two edges. Writing the loop condition as a `break` in the body turns the order round. Attempts 44, 45 and 47 have
  retail's place for the triangle branch for this reason.
- In attempt 49 the leftover test at the end of the helper makes a second copy of the `break` edge, which comes first again.

**Helper and registers of the j loop.** In attempts 38 to 44 `point` is a local of the inlined helper, and copyrename merges it with `c`. Retail keeps the two apart, so the free corner is a variable of the caller. Attempt 47 has it there, and the
operands of all corner comparisons are in retail's order.

**Spill slots.** The slots of the j loop agree with retail in attempts 34 and 45 except for two exchanges, 32/36 and 196/204, both between values of equal frequency. This supports the block frequencies of attempt 34: 50 percent for every
barycentric test and 62 for the block that computes the coordinates. In attempts 44 and 47 that block has 69, in attempts 48 and 49 it has 44.

**Versions in 073.** In attempt 45 only `c.Y` (807) and `c.Z` (769) are too low. These are the names of the vrp1 assertions `i < count` and `ext != 0`. The assertions take their names from those that copyprop2 (062) frees, starting with the
code at the end of the function. In attempt 46 `c.X` and `b.Z` are too low and `b.X` is too high. In attempt 47 all six are right.

**What is left in attempt 47:** the slot exchanges; the copies and registers around 0xa40, 0xb76 and 0xd62; the thin-quad `continue`, which has its own block at 0x1290 in retail and in attempt 45; and the second `push_back`, which retail keeps
apart (two calls of `memcpy`) while attempts 46 and 47 share its end with the first.

The helper is inferred; no retail symbol shows it. Its size is 88 to 91 insns, so it is inlined after the profile only with a limit of about 180 or less. That is inside the range of 157 to 189 found in round 35. No linked run was made with 180 or 178.
Sizes and profiles of helper variants were read from scratch copies of the unit, with `CreateCollisionsList` itself as in attempt 44 or 45 and the helpers as extra functions. These builds are not in the attempt count.

Next step: keep the edge order and the versions of attempt 47, and bring the frequency of the block behind `other.index != 0xffff` from 69 to 62. Then look for what gives the thin-quad `continue` its own block: compare the versions of
`merged$_M_start` on the two thin edges in attempts 45 and 47 (see round 38). A form that only moves the test of `other.index` between helper and caller has been tried (47, 48, 49).

## Round 42 (2026-12-26, r42-w8): attempts 50 to 53, fifty-three in total, parked

Attempt 47 was rebuilt unchanged first and gave the figures above. The unit in `src` is unchanged and no linked run was made. The block order simulator was run before every compile. It reproduces the order of attempts 45, 46, 50, 51 and 52 from their
own frequencies. The columns are those of round 38.

| attempt | change | limit | size | differ | ratio | lines |
|---|---|---|---|---|---|---|
| 50 | attempt 47 with the body of `addCorner` inside `if (corner.index != 0xffff)`, its end as `if (d.index == 0xffff) return false; return true;`, and `center = (a.position + b.position + c.position) * (1.0f / 3.0f)` | 180 | 4804 | 1618 | 0.796 / 0.939 | 547 / 219 |
| 51 | attempt 50 without the helper: the test and the barycentric code are in the j loop, `SCollisionCorner other` stays | 186 | 4800 | 1424 | 0.833 / 0.949 | 435 / 177 |
| 52 (patch) | attempt 51 with `const unsigned int next = (k + 1u) % 4;` in the angle loop | 186 | 4804 | 1322 | 0.854 / 0.961 | 381 / 139 |
| 53 | attempt 52 with the angle loop as `for (int k = 0;; ++k) { if (k >= 4) break; ...` | 186 | 4804 | 1348 | 0.851 / 0.957 | 396 / 152 |

**Solved: the frequency 62.** All four forms have it. It needs a test of `other.index` that is neither an early return nor in the same condition as the call.

**Solved: the slots 196 and 204.** The parts of `center` have the same frequency, so the lowest pseudo gets the first slot. Written out, they are temporaries of the function itself and Z is the lowest. With the operators of `vector3d` they come from inlined
functions, and X is the lowest, as in retail.

**The barycentric test is probably not in a helper (from the dumps, not proved).** Retail has the product in the first operand and `scale` in the second at 0x982, 0x9c8 and 0xa0e. Attempts 34, 45, 46 and 51 to 53, without a helper, have that. Attempts
47, 48 and 50, with a helper, have the two exchanged at all three places, because inlining numbers `scale` before the products.

**The thin-quad block: a rule for the versions.** The copy of `merged$_M_start` on the thin edges is absent exactly when the version of the PHI at the join of the quad and triangle branches is lower than the version of the PHI at the join of all
`continue`s. This holds for all fifteen dumps that were compared (34 to 37, 41, 44 to 53, of which only 35 and 45 have no copy). It is an observation; the reason inside the pass was not found. Both names come from the list of released
versions, places 10 and 11. With 1 or 2 put in for the thin block the simulator moves it to the end of the function, behind the triangle branch; with 15 it stays inline.
On the list of attempt 47, two more released names in front would give the right order; on the list of attempt 52, one more or one less. These are calculations. No natural form that does this was found.

**The angle loop.** Attempt 53 tested whether the order of the edges into the join of `isThin` sets the frequency of the thin block. It does not: the block keeps 15.
Retail keeps the index at sp+0 over `k + 1` in the latch, reads `lengths[k]` through that copy, and compares the index with 4 before it is incremented. The costs of ivopts, read from a dump of attempt 47, explain this if ivopts takes an unsigned
candidate that starts at 1 and is incremented at the end of the loop. The original counter wins there by one point (24 against 25). With the unsigned index in attempt 52 the original counter loses, but the candidate that is incremented in
front of the exit test wins, together with a pointer into `lengths`. So the head of the loop agrees with retail, but the compare is with 5 and `lengths[k]` is read with `ldmia`. The `1u` is inferred.

**What is left in attempt 52:** the slots 32 and 36; the latch of the angle loop and the address of `lengths` at sp+52; the thin-quad block; the two `push_back` tails, which still share one `memcpy`; the memmove arm in the growth of `merged` (retail inline
at 0x12ac); the operands at 0x11c0 to 0x11c4; and the registers around 0xa54, 0xb92 and 0xd62.

Next step: start from attempt 52. Find a form of the angle loop in which the candidate incremented at the end wins, and check it against the cost table in the 111t dump with details. That changes the registers of the whole quad branch, so
look at the tails and at 0xd62 only after it. Two of the six attempts of this visit were left unused, because no remaining form was supported by the dumps.

## Round 43 (2026-12-26, r43-w4): attempts 54 to 57, fifty-seven in total, parked

Attempt 52 was rebuilt unchanged first, with an identical object. Attempt 51 was also rebuilt unchanged to read its dumps. It is not the saved form, so the rules of the round count this as an attempt; it is number 57 in the total and no new form. The unit
in `src` is unchanged and no linked run was made. The columns are those of round 38.

| attempt | change | limit | size | differ | ratio | lines |
|---|---|---|---|---|---|---|
| 54 (patch) | attempt 52 with `int next = (k + 1) % 4;` in the angle loop | 186 | 4804 | 1448 | 0.833 / 0.950 | 434 / 175 |
| 55 (patch) | attempt 54 with the four corners in one local `SCollisionQuad`, as in attempt 45 | 186 | 4804 | 1576 | 0.842 / 0.937 | 415 / 232 |
| 56 | attempt 55 with the two angle formulas of the triangle branch written out, and the end of the loop body (relative indices and the two `push_back`) in a static helper that returns whether the triangle was added | 186 | 4800 | 1095 | 0.812 / 0.915 | 510 / 316 |
| 57 | attempt 51 unchanged, only for its dumps | 186 | 4800 | 1424 | 0.833 / 0.949 | 435 / 177 |

The lower byte count of attempt 56 does not show progress; by instructions it is the worst of the four. The block order simulator was run before attempts 54 and 56. It was **not** run before attempt 55. The orders of attempts
51, 52, 55 and 56 are reproduced from their own frequencies. The call targets of attempts 54 to 56 agree with retail except for the known clone of the overflow helper and one `memcpy`, which is the shared tail.

**Solved: the form of the index code in the angle loop.** The lead of round 42 was wrong. A model of the candidate selection in ivopts, which reproduces this loop in attempts 47, 51 and 52, shows that the candidate that starts at 1 and is incremented at the end
never wins. ivopts keeps the original signed counter and a pointer into `sides`. The register that starts at 1 comes later, from partial redundancy elimination in gcse, which finds `k + 1` in the latch. The copy at sp+0 stays only if `k + 1` is
computed there before `lengths[k]` is read. That happens when the tree pass out of SSA does not put `k + 1` into `(k + 1) & 3`. It leaves the two apart when both have the same temporary, and PRE uses one temporary only for expressions of the same type. With
`const int next` the types differ. With a plain `int next` they agree, and attempts 54 to 56 then have retail's copy to the stack, the increment behind the compare with 4, and `lengths[k]` read through the copy. The registers still differ: the address of
`lengths` stays in a register where retail has it at sp+52.

**The thin-quad block** is separate in attempts 55 and 56, as in attempt 45. Attempt 54 does not have it. With one local struct for the four corners the released versions fall right. The block still copies four registers in attempt 55 where retail copies two.

**What the struct form costs.** Retail's operand order in the corner comparisons needs a low version for the first PHI of `b.X` and high ones for `b.Y`, `b.Z`, `c.X`, `c.Y` and `c.Z`. In attempts 45, 55 and 56 `c.Y` and `c.Z` get low versions (818 and 780 in
attempt 55, 739 and 775 in different joins of attempt 56). These are names that copy propagation releases in the triangle branch and at the end of the function: the copies of `std::min`, `std::max` and the `push_back` calls. A shift of the whole list does not help
both; single names would have to leave it. Attempt 56 tried this by changing how much of that code is inlined late. It moved the names but did not remove the low ones.

**What is left in attempt 54:** the compare of `i` with `count - 1` at 0x548, exchanged; the slots 20 and 32 of the product of lengths, exchanged; the address of `lengths`; the thin-quad block; the shared end of the two `push_back`; the corner comparisons between
0xc22 and 0xd18; the registers around 0xa54, 0xb92 and 0xd62.

**The two `push_back` tails** did not follow from the form of the loop. All forms of this visit share one `memcpy`. In the dumps of attempt 51 both calls are there up to 186r.dse2 and one is gone in 187r.csa, so the tails are joined by the jump cleanup in that
pass, before block reordering. The listing shows why retail's stay apart: its first arm loads `ext` into r4 in front of the compare and uses r4 again after the call, while its second arm loads it into r3 and loads r4 again after the call. The equal end is then only three
instructions. In our forms both arms load r3 first and r4 after the call, so the whole end is equal. The cause is therefore the reload register of `ext` in the first arm. Why reload takes r4 there was not found.

Next step: start from attempt 55. Find why `c.Y` and `c.Z` take released names of the triangle branch, and look for a spelling of the smallest, longest and middle side that releases fewer names there. Then compare
the reloads of `ext` in the two `push_back` arms in the 178r.ira dump. Two of the six attempts of this visit were left unused, because no further form was supported by the dumps.

## Round 44 (2026-12-26, r44-w2): attempts 58 and 59, fifty-nine in total, parked

Attempt 55 was rebuilt unchanged first, with an identical object. The unit in `src` is unchanged and no linked run was made. The columns are those of round 38.

| attempt | change | limit | size | differ | ratio | lines |
|---|---|---|---|---|---|---|
| 58 | attempt 55 with the overflow path of `push_back` as a specialization of `_M_insert_overflow_aux`, meant to be inlined late; the two angle formulas of the triangle branch written out; the four relative indices computed from one `const unsigned short offset` | 186 | 4776 | 2594 | 0.672 / 0.920 | 882 / 294 |
| 59 (patch) | attempt 55 with the two angle formulas written out, and the destructor of the mapped position stream reading the buffer through its own accessor (`getPositionBuffer`) and not through `getPositionStream()->buffer` | 186 | 4796 | 1563 | 0.846 / 0.939 | 404 / 222 |

Attempt 52 still has fewer differing lines (381 / 139) and bytes (1322). Attempt 59 is saved because more of its structure agrees. The block order simulator was run before attempt 58. It was **not** run before attempt 59; afterwards it gave the same order as for
attempt 55. The call targets of attempt 59 agree with retail except for the known clone of the overflow helper and one `memcpy`, the shared end of the two `push_back`.

**Attempt 58** failed because `push_back` stayed an out-of-line call. The early inliner takes a member function with two callers only when the total size does not grow, and here it grew. The late inliner rejects it as unlikely and growing.

**Solved: the versions of `c.Y` and `c.Z`.** The names were followed pass by pass in attempt 55. Copy propagation (062) releases names. The range pass vrp1 takes them for its assertions, in the order of the versions of the asserted variables; the released names come
with the blocks descending. The assertion names are released again and become the corner PHIs in 073. The first PHI of `c.Y` gets the name of the assertion on `i < count`, and that of `c.Z` the name of the second assertion `ext != 0`. In attempt 55 the
`push_back` copies and the reads through the pointers of `std::min` and `std::max` supplied low names there. In attempt 59 the first PHIs are `c.X` 1139, `c.Y` 1138, `c.Z` 1156, `b.X` 9, `b.Y` 1269 and `b.Z` 1270, and the operands of the corner comparisons are in retail's order. What
moves the list in attempt 59 is the unmapping code at the end of the function: when it does not recompute the stream address, vrp1 has other assertions on it. The two changes were not compiled separately.

**The angle formulas of the triangle branch are written out in retail (from the listing).** Retail adds `middle + longest` and `shortest + middle` in source order. A helper loses that order in our forms, because its expressions are put into version order when they are folded into the caller.

**What is left in attempt 59 points to one decision of the allocator.** Retail keeps the address of `lengths` at sp+52. Attempt 59 keeps it in r7 (pseudo 978 in the 178r dump, cost 160, priority 13 in the region of the search loop). The following differences agree with that: retail has the first
parts of the sides in r7, r9 and fp, ours in r9, fp and on the stack; retail loads all three parts before the first product; the temporaries of the angle loop are in r6 and not in r8; the thin-quad block restores two registers and not four; and the slots 28 and 36 differ. The order of
the register copies around 0xa54, 0xb92 and 0xd62 and the shared end of the two `push_back` may follow from it too. That was not tested.

88 of the cost of 160 come from the loop that clears `sides`: its end pointer `&sides[4]` equals `&lengths[0]`, and gcse makes one pseudo of the two. Without that part the cost would be 72, below the temporaries of the angle loop (84), and the address would probably be spilled as in
retail. Retail copies the address to r2 in front of the clearing loop (0xd9a and 0xd9c). That fits a separate pseudo for the end pointer, but it can also come from a move at the border of an allocator region, so this is a lead and no proof. A single copy does not
survive the copy propagation at the end of gcse, so a source form that keeps the two apart was not found.

The accessor `getPositionBuffer` is inferred: no retail symbol shows it. The angle formulas are inferred from the listing.

Next step: start from attempt 59. Find why retail spills the address of `lengths`. Compare the pseudo of the end pointer of the clearing loop in 144r to 157r with a form in which `sides` is constructed differently, and look at the reload of `ext` and the slots only after that. Four of the six attempts of this visit were
left unused, because no further form was supported by the dumps.

## Round 45 (2026-12-26, r45-w3): attempts 60 to 64, no match, parked

All forms start from attempt 59 and were compiled in the scratch copy with the limit 186. "Differ" counts bytes outside relocations, "lines" counts marked lines of the aligned listing with and without registers and slots.

| attempt | change to attempt 59 | size | differ | ratio | lines |
|---|---|---|---|---|---|
| 59 | rebuilt unchanged, no new attempt | 4796 | 1563 | 0.846 / 0.939 | 404 / 222 |
| 60 | `sideCD` and `sideDA` computed after `push_back` | 4836 | 1160 | 0.841 / 0.961 | 408 / 146 |
| 61 | two tests of `quad.d.index`, the first one only around `push_back` | 4808 | 2252 | 0.772 / 0.942 | 619 / 222 |
| 62 (patch) | the arrays `sides` and `lengths` and the angle loop in a helper `isThinQuad` that takes the four sides by reference and is inlined late | 4800 | 1568 | 0.912 / 0.980 | 206 / 72 |
| 63 | the array `sides` as the only member of a struct `SQuadSides` | 4800 | 1540 | 0.849 / 0.938 | 398 / 225 |
| 64 (patch) | an empty call, inlined late, between `push_back` and `sides` | 4800 | 1563 | 0.909 / 0.982 | 209 / 65 |

The block order simulator was run before every compile. It reproduced the order of attempt 59, and that order did not change when the clearing loop got the frequencies 33, 44 and 55. It also reproduces the order of attempts 60 to 64.
The call targets of attempts 62 and 64 agree with retail except for the known clone of the overflow helper and one `memcpy`.

**Solved: why retail spills the address of `lengths`.** The cost of 160 has three parts: 44 outside the loops, 32 in the angle loop and 88 in the loop that clears `sides`. A replay of the allocator's region says that the address is spilled at a cost of about 128 or less.
In attempt 59 the clearing loop has the frequency 116, because GCC does not know its trip count when it estimates the profile (pass 040). The start values of the loop pass through PHIs with equal arguments (`PHI <3, 3>`) at the join behind the inlined `push_back`, since that join holds no statement.
With any statement at the join the trip count is known and the frequency is 46. The address then goes to sp+52, it is copied to r2 in front of the clearing loop as in retail, and the first side gets r7, r9 and fp. A separate pseudo for the end pointer is not needed.
A snippet with only the vector and the array shows the same effect: the loop is unknown without a statement, unknown with an empty constructor at the join, and known with an empty call that is inlined late.

**Attempt 60** is wrong because the sink pass does not move the two sides behind the clearing loop. **Attempt 61** gives retail's quad section, but vrp1 threads the second test, and that spoils the PHI of the start pointer of `merged` and the versions of `b.X` and `c.X`.
**Attempt 63** changes nothing in the profile: the early inliner takes the generated constructor of `SQuadSides`.

**The corner comparisons.** Retail needs a low version for the first PHI of `b.X` and high versions for `b.Y`, `b.Z`, `c.X`, `c.Y` and `c.Z`. In attempt 62 `b.X` has 1164 and `c.Y` 758, so six comparisons have the wrong operand order.
The cause is the reference parameters: the four sides stay in memory until late inlining, and their 12 stores and 8 PHIs put 20 more names on the list of released versions that pass 073 takes its names from. Attempt 64 keeps the sides out of memory. Its first PHIs are `b.X` 9, `b.Y` 1271, `b.Z` 1272, `c.X` 1139, `c.Y` 1138 and `c.Z` 1156, and all operands are in retail's order.

The empty call of attempt 64 (`trace(BatchGridTrace<int>::event)`) is inferred and artificial. It shows what the join needs, not what the source said. The helper `isThinQuad` of attempt 62 is inferred too. No retail symbol shows either. A natural statement at the join has to disappear later and must not put the sides into memory.
Moving `quad.d.index -= firstVertex` there is ruled out by the listing, because retail has separate copies of the index subtractions in the two arms, which needs the later test of `quad.d.index`.

What is left in attempt 64:

- The stack slots of the corner values and their copies at the exits of the search loop (0xa52 to 0xa78, 0xb76 to 0xba4, 0xd62 to 0xd82, 0xff8 to 0x100e). Retail has the index of `d` after the loop in its own slot sp+16. Ours shares the slot sp+84 with the index of `c`.
  The out-of-SSA pass does not join the two, since they belong to different variables. The slots are shared later, when the allocator joins spilled pseudos that are connected by copies. The exchanges 112/116 and 32/36 and of sl and r8 at 0x5e6 also remain.
- The two `push_back` calls for `vertexIndices` share one end with one `memcpy`. Retail has two ends (0x1238 to 0x1256). The store order of the shorts at 0x1064 differs as well.
- The `memmove` arm in the growth of `merged` stands at 0x12b0 in retail and at the end in ours.
- The branch forms at 0x114e and 0x115c, which depend on distance only.

Next step: start from attempt 64. Compare the order of the copies in the 178r dump ("Coalescing spilled allocnos" and the list of slots) with the sharing that retail shows for sp+16, sp+20, sp+44 and sp+84, and find which copy frequency or pseudo order separates the index of `d` from that of `c`. Look for a natural statement for the join at the same time.
One of the six attempts of this visit was left unused, because no further form was supported by the dumps.

## Round 46 (2026-12-26, r46-w1): attempts 65 to 67, no match, parked

All forms were compiled in the scratch copy with the limit 186. The columns are those of round 45.

| attempt | change | size | differ | ratio | lines |
|---|---|---|---|---|---|
| 64 | rebuilt unchanged, no new attempt | 4800 | 1563 | 0.909 / 0.982 | 209 / 65 |
| 65 (patch) | attempt 62 with a local `primitives` for `info.primitives`; `quad.d` first takes the corner of the other triangle, and `other` is a copy of it made after the test | 4804 | 1531 | 0.936 / 0.980 | 159 / 72 |
| 66 | attempt 65 with `p`, `q` and `r` declared in front of both loops | 4804 | 1531 | 0.936 / 0.980 | 159 / 72 |
| 67 | the changes of attempt 65 on attempt 64 (empty call instead of `isThinQuad`) | 4804 | 1421 | 0.865 / 0.954 | 397 / 165 |

The objects of attempts 65 and 66 differ in two bytes only, the order of the loads of sp+88 and sp+172 at 0x0d80. The block order simulator was run before every compile, and it reproduces the order of all three forms.

**Solved: the slots 112 and 116.** Two spilled values with equal frequency get their slots by pseudo register number. In attempt 64 both pointers were temporaries, and `info.vertexStreams` had the lower number. A named local gets a lower number than a temporary, so the local `primitives` gives retail's slots in attempts 65 to 67.

**Solved in part: the index of `d` after the search loop.** It no longer shares a slot with the index of `c`. It has a slot of its own in attempt 65, but at sp+28 and not at sp+16, because the other corner values are still shared differently.

**Why the corner values share the wrong slots (from the dumps).** The out-of-SSA pass joins the value of a corner part at the exit of the loop either with its value at the loop header (H) or with its new value at the latch (L), whichever has the lower SSA version. Retail's slots need L below H for `c.X`, `c.Z` and `c.index` and H below L for `c.Y`: retail has `c.Y` before and after the loop in sp+20. `c.Y` then conflicts with the address of `lengths`, which is why retail has that address in sp+52 and ours has it in sp+20.
The versions come from the list of released names. Pass 070 releases some names and takes 22, and pass 073 takes the rest in the order `merged` (13 names), `d` (16), `c` (12), `b` (12), newest first.

For the list of attempt 65 a script tested every start position of `c` against 13 conditions: the comparison operands, the sharing above and the registers at the latch. Exactly one position meets all of them. It lies 20 names further down the list. The same condition holds for the list of attempt 62 at one position only.
The list of attempt 67 has no such position; the best one meets 11. This speaks for the helper with reference parameters and against a form that keeps the sides out of memory. It is a calculation and not a proof, because a change of the source also changes the list.

What was ruled out for the 20 names: moving the declarations of `p`, `q` and `r` out of the loops (attempt 66) does not shorten the list, since the nine zero stores are still deleted by pass 065. By calculation, leaving out the zero stores or the nine result stores needs 11 more names, leaving out both needs 2 more, and leaving out the 12 stores of the sides needs 8 more. No source form was found that does one of these.

What is left in attempt 65:

- The slots and registers of the corner values at the exits of the search loop (0xa44 to 0xa8a, 0xb78 to 0xba4, 0xd62 to 0xd8e, 0xff8 to 0x100e), and the operand order of the corner comparisons that depend on the same versions.
- The address of `lengths` (sp+52 in retail, sp+20 in ours), which is expected to follow.
- The exchange of sl and r8 at 0x5e6, the store order of the shorts at 0x1064 and the two ends of `push_back` for `vertexIndices` (0x1238 to 0x1256), where retail does not reload `ext` in the first arm. The reload registers are one step apart from 0x1012 on, so these may be consequences. That was not tested.
- The `memmove` arm at 0x12b0, and the branch forms at 0x114e and 0x115c.

Inferred statements in the patch: the helper `isThinQuad`, the local `primitives`, the use of `quad.d` for the corner of the other triangle, and the earlier inferences of attempt 59. No retail symbol shows them. The natural replacement for the empty call of attempt 64 is the helper.

Next step: start from attempt 65 and look for a natural form that takes 20 more names before `c`, or releases 20 fewer above `sideAB` in the list of pass 065. Three of the six attempts of this visit were left unused, because no further form was supported by the dumps.

## Round 47 (2026-12-26, r47-w1): attempts 68 and 69, no match, parked

Both forms were compiled in the scratch copy with the limit 186. The columns are those of round 45. No linked run was made and the unit in `src` is unchanged. The saved form is still attempt 65.

| attempt | change to attempt 65 | size | differ | ratio | lines |
|---|---|---|---|---|---|
| 65 | rebuilt unchanged (three times, with more dumps), identical object, no new attempt | 4804 | 1531 | 0.936 / 0.980 | 159 / 72 |
| 68 | `isThinQuad(const SCollisionQuad& quad)`, which computes the four sides itself; no sides in front of the test of `quad.d.index` | 4826 | 2380 | 0.797 / 0.877 | 691 / 477 |
| 69 | `quad` declared once in front of the loop over `i`, with `quad.d.index = 0xffff;` in each round | 4812 | 2915 | 0.562 / 0.699 | 1492 / 1157 |

The block order simulator was run on the dumps of attempt 65 before both compiles, and it reproduces the order of all three forms from their own dumps. It did not predict the orders of 68 and 69 in advance.

**Ruled out.** Attempt 68: the triangle branch moves inline to 0x55a again, which fits a join that is threaded before the late passes. The sides have to stand in front of the test, also when the quad is in memory.
Attempt 69: the three coordinates of `quad.d` stay alive around the outer loop and get two more PHIs each. `c` starts 6 names further down and not 9, and the code of the outer loop no longer agrees with retail. `quad` belongs inside the loop over `i`.

**The count for attempt 65.** Pass 065 releases these names, newest first. Place 0 is the newest.

| places | number | released by |
|---|---|---|
| 0 to 2 | 3 | copies in the growth of `merged` |
| 3 to 14 | 12 | stores to `sideDA`, `sideCD`, `sideBC`, `sideAB` |
| 15 to 23 | 9 | stores of the transformed `r`, `q`, `p` |
| 24 to 32 | 9 | zero stores of the constructors of `r`, `q`, `p` |
| 33 to 49 | 17 | PHIs with constant arguments that jump threading leaves: 1 from `isThinQuad`, 5 from each of the three corner conditions, 1 `isMerged` |
| 50 | 1 | `k` of the search in `merged` |
| 51 to 57 | 7 | memory PHIs of the four sides and `r`, `q`, `p` at the head of the outer loop |
| 58 to 64 | 7 | the same seven at the join of all `continue`s |
| 65 to 68 | 4 | `isThinQuad`, the growth of `merged`, the loop that clears `sides` (2) |
| 69 to 71 | 3 | memory PHIs of `r`, `q`, `p` behind the search loop |
| 72 to 86 | 15 | the original PHIs of the three corner conditions, all with low numbers |

Between that and the start of `c`, pass 070 takes 22 names (10 for copied statements, 12 for PHIs) and gives 9 back, 8 older names lie on top of the list, and pass 073 takes 13 for `merged` and 16 for `d`. So `c` starts at place 34. The 20 names of round 46 mean place 54, the PHI of `sideAB`.

**What follows from the count (calculation, not proved by a compile):**

- The first PHI of `b.X` is taken 18 places behind the start of `c`, now at place 52. It must be a low number. Places 51 to 71 are always high, so the start has to move at least 20 places down, or 2 up, to `k`.
- The assertions of vrp1 only give the numbers at places 33 to 49. More or fewer of them at the end of the function (the destructor of the mapped buffer, the `push_back` calls, the minimum and maximum) cannot repair `b.X` alone. Moving 2 places up would also need about 15 fewer low names from the end of the function.
  This closes the lead of the unmapping code for forms with the sides in memory.
- With the start at place 54 the conditions on `c.X`, `c.Y` and `c.Z` hold because exactly seven variables in memory have PHIs at the outer loop: the four sides and `p`, `q`, `r`. Variants with fewer of them, for example only two or three sides passed by reference, meet the conditions at no start within 3 places.
- Seven variables with 12 + 18 dead stores need 20 more names taken in front of `c`. Leaving out the 9 zero stores leaves 11, and leaving out the 12 stores of the sides leaves 8. Leaving out both is one too many.
- Subtraction with operators, by components or with `set` stores each side three times in every case, so it changes nothing in these counts. The same holds for a length by `getLength` or by `sqrtf` of a product. Copying a corner as a struct or member by member only changes names that pass 073 takes after its PHIs.
  Indices kept outside the corner struct meet the conditions at no start position.
- A flag or a bool helper that jump threading resolves releases one more name each and moves `c` the wrong way.

These points were calculated from the lists of attempt 65 and not compiled. A change of the source can also change the numbers themselves.

**Neighbours.** The matched `AddCollisionForTri` in PhysicAttributes.cpp uses named `const` copies of the positions, `p1 - p0` with operators, `crossProduct`, `getLengthSQ() * 0.5f` and `normalize()`, as this function does already. It has no counterpart of the search over other triangles or of the angle test. `vector3d(NoInit)` exists in
PhysicAttributes.cpp and SpawnPoint.cpp only as an inference, so it is no evidence for `p`, `q` and `r` without zero stores.

**The address of `lengths`** is still at sp+20. Round 46 derives this from the second PHI of `c.Y`, which has to be higher than the first. No form with the right start of `c` exists yet, so it is not tested whether sp+52 follows.

Four of the six attempts of this visit were left unused: no natural form was found whose count gives 20.

Next step: keep attempt 65 and look for more names taken in front of `c`, not for fewer released ones. Candidates have to be values in memory until pass 073 with PHIs in the search loop, or statements in a loop head that pass 070 copies. Count them with the table above before compiling.

## Round 47, second visit (2026-12-26, r47-w4): attempts 70 and 71, no match, parked

This visit questioned the structure and not the list of released names. Attempt 65 was rebuilt unchanged with dumps first (identical object, no attempt). Both forms were compiled in the scratch copy with the limit 186. The columns are those
of round 45. No linked run was made and the unit in `src` is unchanged. Attempt 65 stays the saved form.

| attempt | change to attempt 65 | size | differ | ratio | lines |
|---|---|---|---|---|---|
| 65 | rebuilt unchanged | 4804 | 1531 | 0.936 / 0.980 | 159 / 72 |
| 70 | `SCollisionQuad found = quad;` behind the search loop, used from there on; no sides in front of the test of `d.index`, `isThinQuad` gets the four differences as temporaries | 4992 | 2499 | 0.592 / 0.735 | 1334 / 1054 |
| 71 | the three comparisons of two sides in one inline helper `isSameSide(a, b, p, q)`, which returns `(a == p && b == q) \|\| (a == q && b == p)` | 4824 | 1631 | 0.836 / 0.906 | 527 / 368 |

The block order simulator reproduces attempts 65, 70 and 71 from their own dumps. It was run on attempt 65 before the compiles. It did not predict the orders of 70 and 71 in advance.

**What the listing says from 0x2d1c14 to 0x2d28b0, and what it rules out:**

- The search computes `p`, `q` and `r`, and each of the three arms has its own difference to `center`, its own `normalize` call and its own temporary (sp+316, sp+304, sp+292). After the two tests of the side, the arm reads the index of its corner from
  the index buffer a second time, through a pointer kept in a stack slot (sp+148, 152, 156). So the index of a corner of the other triangle is not kept in a local structure. Only the positions could be, and by calculation the list of attempt 65 with `p`, `q` and `r` as one variable has no start of `c` that meets the 13 conditions.
- All arms then go to one comparison of that index with 0xffff (0x2d1f28). A search function that returns 0, 1, 2 or -1 would not leave this comparison behind, because the test of the result is threaded and the index itself is not tested. The corner search is therefore not a function that returns an index.
- The two tests of the triangle branch are not the test of the quad. The quad leaves for `angle <= 2` and for `angle >= 178`. The triangle leaves only for `<= 2` with its first angle and only for `>= 178` with its second. One yes/no helper cannot serve both; at most a function that returns an angle could.
- The three sides are compared in the pattern of one helper, `(u == s && v == t) || (u == t && v == s)` for (c, a, r, p), (a, b, p, q) and (b, c, q, r). Attempt 71 tested this.
- Corner `a` keeps its registers and slots in the loop and behind it. `b` keeps its slots too. No statement that assigns the whole quad is visible.
- No copy or store of retail in this range lacks a statement in attempt 65. The statements of attempt 65 without direct support in the listing are `isThinQuad`, the four named sides in front of the test, `quad.d` as the first place of the free corner, and the local `primitives`.

**Attempt 70** tested whether copies of the four corners, and not the four sides, keep the join behind the search loop from being threaded. They do not have retail's effect: `i + 1` is computed separately in the two arms again (retail computes it once, before the test), the triangle branch moves inline, and the four sides are computed in front of the loop
that clears `sides`, where retail computes them behind it. So the subtractions have to stand in front of the test of `d.index`.

**Attempt 71** changes the estimates. The test of `d.index` in the loop goes from 30 to 42 (129t dump), and the first arm from 4 and 13 to 6 and 22. The third arm of the convex test is then laid out inline at 0xa72 and not at 0xfce. So the comparisons stand in the function itself, or in a helper that keeps the estimates of attempt 65.

**Conditions for the next form (calculated on the list of attempt 65 only).** Let V be the variables that are in memory until pass 065 and have PHIs at the outer loop, t those that also have one behind the search loop, S their dead stores and P the PHIs with constant arguments that threading leaves (17).

- `b.X` gets a low name and `b.Y` a high one only if 4 + V + 4 + t is 16 to 18. Attempt 65 has V = 7 and t = 3.
- `c` starts at the right place when the names taken in front of it exceed those of attempt 65 by V + S + P - 34. With V = 7, S = 30 and P = 17 this is 20, as in the note above. Without the nine zero stores it is 11 (checked by script).
- On the list of attempt 67 (sides not in memory) a solution needs four more variables in memory with about one store each, and 12 or 13 more names in front of `c`; without the zero stores 3 or 4.
- An angle helper with three `const float&` parameters, meant to keep the operand order of the triangle branch, adds 3 variables and 5 stores. It meets the conditions at no start: 12 of 13 at a shift of 28, and without the sides in memory 12 of 13 at a shift of 12. It was not compiled.

A change of the source also changes the numbers, so these are guides and no proof.

Two of the six attempts of this visit were used, four were left. No other form had support in both the listing and the calculation. The unit is not exact: this function still differs in 159 lines.

Next step: look for a form with the four subtractions in front of the test, the comparisons written in the function, V = 7 and fewer dead stores (S + P about 27 to 31), for example evidence in another matched function of this file for a vector that is constructed without zero stores or by a function that returns it.

## Round 48 (2026-12-26, r48-w3): attempts 72 and 73, no match, parked

This visit asked how `p`, `q` and `r` come into being. Attempt 65 was rebuilt unchanged with dumps first (twice, once with `-details-vops`; identical object, no attempt). Both forms were compiled in the scratch copy with the limit 186. The columns
are those of round 45. No linked run was made and the unit in `src` is unchanged. Attempt 65 stays the saved form.

| attempt | change to attempt 65 | size | differ | ratio | lines |
|---|---|---|---|---|---|
| 65 | rebuilt unchanged | 4804 | 1531 | 0.936 / 0.980 | 159 / 72 |
| 72 | `const vector3df p = transform.transformVect(positions[...])` and the same for `q` and `r`, with a second `transformVect` that returns the vector by value | 4816 | 2181 | 0.927 / 0.969 | 204 / 115 |
| 73 | `p`, `q` and `r` built by a constructor that stores nothing (`vector3df p(vector3df::noInit)`); diagnostic, to check the calculation | 4816 | 1474 | 0.928 / 0.978 | 190 / 84 |

Block order: the simulator gives the real order for attempt 65. For 72 and 73 the prediction before the compile was only that the graph and the order stay those of attempt 65. The simulator reproduces both orders from their own dumps. In 72 the graph did change (see below), so that prediction was wrong.
The call targets of both forms agree with retail except for the known clone of the overflow helper and one `memcpy`.

**The calculation is confirmed.** Neither form met the target in advance; both were compiled to check the rules.

- Attempt 73, predicted: the nine zero stores leave the list, `c` still starts at place 34 and takes 274, 263, 1168 (`Z`), 1170, 1096, 1173 (`Y`), 1141, 219, 1266 (`X`), 1264, 1262, 1260 (index), and `b` starts with 1258, 1254, 1250. The dump of pass 073 has exactly these names.
  So the count of released names can be trusted for changes that leave the graph alone, and without the zero stores 11 more names are needed in front of `c`, as calculated in round 47.
- Attempt 72, predicted: the same list as 73. That did not happen, for a reason that rules out more than this form.

**`p`, `q` and `r` do not come from a function that returns the vector, as long as the corners use `transformVect(out, in)`.** The early inliner refuses `transformVect` in attempt 65, "code size would grow by 6 insns", with six calls in this function. In attempt 72 the six calls are split
between two functions with three calls each, and both are taken early. The address of `quad` is then no longer passed to a call, `quad` is split in 033t instead of 073t, and vrp1 threads the test of `quad.d.index`. The search loop gets additional PHIs, which is the fault of the forms before attempt 34.
Making all six calls return by value does not help either (from the dumps, not compiled): `quad.a.position = transformVect(...)` goes through a temporary, so the address of `quad` is not taken at all. The same holds for a vector built from three floats in the loop.
Retail therefore very probably has one `transformVect` with an output parameter for all six positions, and `p`, `q` and `r` exist before the call.

**The ways to build the vectors.** V, S and P are the counts of round 47, "needed" is the number of additional names in front of `c`; 0 would be a form worth compiling. The values come from the list of attempt 65, by script (13 conditions).

| form | V | S | P | needed |
|---|---|---|---|---|
| `p`, `q`, `r` default constructed, then set (attempt 65); declared in an outer or an inner scope | 7 | 30 | 17 | 20 |
| copied from the stream (`const vector3d&`), then transformed in place: three copy stores instead of three zero stores | 7 | 30 | 17 | 20 |
| a reference or pointer to the stream's vector as the input only | 7 | 30 | 17 | 20 |
| no zero stores (attempt 73) | 7 | 21 | 17 | 11 |
| returned by value, or built from three floats | 7 | 21 | 17 | 11, but `quad` is split early |
| `p`, `q`, `r` in one array or struct, with or without zero stores | 5 | 30 / 21 | 17 | no solution |
| `p`, `q`, `r` not in memory | 4 | 12 | 17 | no solution |
| sides as an array passed on, with or without zero stores of `p`, `q`, `r` | 4 | 30 / 21 | 17 | no solution |
| sides default constructed, then assigned | 7 | 42 | 17 | 32 |
| the same without the zero stores of `p`, `q`, `r` | 7 | 33 | 17 | 23 |

Sides built with `operator-`, from three floats or by a copy have three stores each in every case. So no way to build `p`, `q`, `r` and the sides meets the target, and the two suspects of round 47 are closed.
The rule for `b.X` can be written shorter: V + t has to be 8, 9 or 10, where t counts the variables that also have a PHI behind the search loop.

**Other counts from this visit (calculated, not compiled):**

- With V = 7 and three stores for each vector S is at least 21, so P would have to be about 6 instead of 17. The 17 are `isThinQuad`, `isMerged`, and for each of the three conditions four from `operator==` and one from the joined condition. A form without the twelve of `operator==` would need written-out comparisons, which is not natural source.
- The versions of `p`, `q` and `r` do not matter: with free thresholds for the comparisons the conditions among `c` and `b` alone still give 20 and 11 only.
- Each additional PHI place for `quad.d` in front of the search loop's end puts 4 more names in front of `c`. The case for this would be a join that survives until pass 073, for example at the end of each of the three arms (12 names). In attempt 65 the arms have no such join. An inlined
  constructor or destructor leaves a label that keeps a block apart, but no object with a destructor is known in the arms. One additional join for `b` and `c` as well gives no solution.
- The names that the 17 PHIs reuse are the vrp1 assertions in reverse block order: the unmapping code at the end first, then the two `push_back`, the test of `d.index`, the angle loop, the clearing loop. This is visible in `064t.vrp1` with `-details`.

Two of the six attempts of this visit were used, seventy-three in total. The other four were left, because no form met the target. The unit is not exact: this function still differs in 159 lines.

Next step: do not vary the construction of `p`, `q`, `r` or of the sides any more, and keep `transformVect(out, in)` with six calls. Look for a natural reason for a join at the end of the three arms (12 names; needed are 11 without zero stores, 12 with one more resolved flag, 20 with zero stores),
or for another variable with PHIs in the search loop that is split before `quad.c`.

## Round 49 (2026-12-26, r49-w1): attempts 74 to 77, no match, parked

This visit asked whether 20 more released names in front of `quad.c` (11 without the zero stores of `p`, `q` and `r`) complete the function, and whether a join at the end of each of the three arms can supply them. Attempt 65 was rebuilt unchanged with dumps first (identical object, no attempt).
All forms were compiled in the scratch copy with the limit 186. The unit in `src` is unchanged and no linked run was made. Attempt 65 stays the saved form.

**Attempts 75, 76 and 77 are diagnostics and not candidates.** They add `^ x ^ x` pairs to the end test of the loop over `merged`. These cancel out and have no support in the listing. Their only purpose was to put a chosen number of names in front of `quad.c`. Do not move them to `src`, also not as steering source.

| attempt | change | size | differ | ratio | lines |
|---|---|---|---|---|---|
| 65 | rebuilt unchanged | 4804 | 1531 | 0.936 / 0.980 | 159 / 72 |
| 74 | attempt 73 with `int k` in the search loop, and in each arm a local `corner = 0xffff` that is set in the `if` and stored in `quad.d.index` behind it | 4908 | 2334 | 0.687 / 0.923 | 886 / 270 |
| 75 | diagnostic: attempt 65 with twenty `^ k` in the loop test | 4840 | 2638 | 0.808 / 0.964 | 493 / 137 |
| 76 | diagnostic: attempt 73 with `int k` and eight XORs with conversions | 4816 | 1488 | 0.936 / 0.978 | 165 / 82 |
| 77 | diagnostic: attempt 76 with `unsigned int k` | 4812 | 1359 | 0.950 / 0.981 | 136 / 72 |

The size of attempt 75 equals retail's by accident; its code is further away.

**Predicted and actual.** V, S and P are the counts of round 47.

| attempt | V, S, P | predicted | actual |
|---|---|---|---|
| 74 | 7, 21, 17 | `c` starts 10 names later, retail's block order holds if the failing edges are threaded past the test of `d.index` | The names were as predicted. The edges are not threaded, so the code prediction was wrong. |
| 75 | 7, 30, 17 | `c` starts 20 names later and all 13 conditions hold | Wrong. Pass 070 did not copy the loop header (the 20 XORs appear once behind it, not twice), so its names were not taken. Four conditions fail. The likely reason is GCC's limit on the size of a copied header. |
| 76 | 7, 21, 17 | `c` starts 11 names later and all 13 conditions hold | Wrong by a few names. The condition `L.Y>H.Y` fails. |
| 77 | 7, 21, 17 | the same as 76, corrected for `int k` | Right: the names of `c` and `b` are the calculated ones, shifted by 12 because the numbering changed, and all 13 conditions hold. The code still does not match. |

Block order: a simulation before the compile was made for attempt 74 only, with changed frequencies on the graph of attempt 65. For 75 to 77 none was made in advance; it was only assumed that the graph stays that of the base. The simulator reproduces the real order of all four forms from their own dumps.

**The 13 conditions are necessary at best, and not sufficient.** This is the main result. Attempt 77 meets every one of them with the names read from its own dump of pass 073, yet 136 lines differ (72 when registers and slots are masked, as many as in attempt 65).
A natural form that reaches 11 or 20 names would therefore not have to match either. The following stays different in 77:

- The copies at 0xa40 to 0xa78, 0xb78 to 0xba4 and 0xd62 to 0xd8e still have other registers and another order.
- `sl` and `r8` are exchanged at 0x5e6 and 0x10d8, as in attempt 65.
- The store order of the shorts at 0x1064 is unchanged.
- The ends of the two `push_back` for `vertexIndices` are still merged. Retail keeps the second one at 0x1230 to 0x1256.
- The overflow path still calls the stand-in helper in place of retail's clone.

One limit of this result: 77 has no zero stores for `p`, `q` and `r`, and its additions could disturb something else. It does not show that the target of 20 names with the zero stores is wrong, because attempt 75 missed that target.

**The join at the end of the arms is closed for values stored there.** 063t (mergephi2) is the last pass that merges such blocks. By that point the join has to hold a statement, or a PHI result with several uses, to survive. End labels of inlined functions and constructors do not keep it, so `quad.setCorner(...)`, `break` and `continue` add nothing (from the pass order and the dumps, not compiled).
If the join survives with a PHI of `d.index`, it stays in the code: in attempt 74 the test of `d.index` in 129t still has the three joins as predecessors. Retail goes from a failed coplanarity test straight to the latch at 0x2d2192.
A dead statement at the join, removed by 065, would cost one released name and leave three per arm. It was not compiled.

Other forms were judged by calculation only:

- Three sequential `if (!found && ...)` are at least one name short by a hand count and raise the arm frequencies as attempt 71 did.
- A corner struct returned by value from a helper breaks the condition on V + t or orders the temporaries behind `b`.
- For the member order, only `c` before `b` with Z, Y, X, index meets the conditions at 20 and at 11 in a natural way.

Four of the six attempts of this visit were used, seventy-seven in total. The unit is not exact: this function still differs in 159 lines in the saved form.

Next step: do not search for more names as a goal of its own. First explain a difference that is the same in attempts 65 and 77, for example the exchange of `sl` and `r8` at 0x5e6, from the allocator's dump (178r.ira), and derive further conditions from it. Extend the 13 conditions so that they reject attempt 77 before they are used to screen another form.

## Round 50 (2026-12-26, r50-w1): attempts 78 to 81, no match, parked

This visit left the released SSA names aside and explained the masked differences of attempt 65 one by one. Attempt 65 was rebuilt unchanged with dumps first (identical size and counts, no attempt).
All forms were compiled in the scratch copy with the limit 186. The unit in `src` is unchanged and no linked run was made. Offsets are relative to 0x2d161c. No artificial statement was used.

| attempt | change | size | differ | ratio | lines |
|---|---|---|---|---|---|
| 65 | rebuilt unchanged | 4804 | 1531 | 0.936 / 0.980 | 159 / 72 |
| 78 (patch, best) | attempt 65 with `++countcol;` as the last statement of both `push_back` arms, in place of `else continue; ++countcol;` | 4836 | 1557 | 0.947 / 0.987 | 126 / 47 |
| 79 (patch) | attempt 78 with the five lines that subtract `firstVertex` in a member function of `SCollisionQuad` | 4836 | 1071 | 0.935 / 0.975 | 170 / 93 |
| 80 (patch) | attempt 78 with four separate `SCollisionCorner` variables `a` to `d` in place of `SCollisionQuad` | 4828 | 1444 | 0.876 / 0.954 | 367 / 159 |
| 81 | attempt 80 with an own variable `other` for the free corner, as before attempt 65 | 4808 | 1429 | 0.819 / 0.949 | 528 / 173 |

**The 72 masked differences of attempt 65.** "Before" means that the cause exists before register allocation (178r), with the first pass that shows it.

| retail offset | retail | attempt 65 | reason | cause |
|---|---|---|---|---|
| 0x83e, 0x840 | `mov r0, sl; ldr r1, [sp, #20]` | the same two operands exchanged | operand order of a corner comparison | before: SSA versions given in 073t |
| 0xa5a to 0xa7e | a copy through r5 (`mov r5, r9; str r5, [sp, #24]`), 17 instructions | 15 instructions, no copy through r5 | copies of the corner values on a loop exit, other order and slots; two instructions missing | mostly allocation, fed by the coalescing out of SSA form |
| 0xa7c, 0xa7e | `ldr r0, [sp, #36]; mov r1, r9` | exchanged | corner comparison | before: 073t |
| 0xba0 | `str r3, [sp, #20]` first | `str r1, [sp, #84]` first | order of the copies for the swap of two corners | before: out of SSA order, from the versions |
| 0xc26 to 0xc28, 0xc4a to 0xc4c, 0xd0a to 0xd0c | register or slot order of two operands | exchanged | corner comparisons | before: 073t |
| 0xd62 to 0xd7a | corner copies before the reload of slots 212 and 216 | reloads first | copies on the found exit of the search loop | allocation, fed by the coalescing |
| 0xd8a to 0xd8e | `stmia r2!, {r4}` with the value loaded for the comparison | `merged` end loaded again (`ldr r3, [sp, #88]`) | the operands of `finish != end` are exchanged (0xd80), so reload uses other registers | before: SSA versions of `merged$_M_finish` and `merged$_M_end_of_storage` (073t, visible in 075t) |
| 0xff8, 0x1002 | `ldr r4, [sp, #36]` first | `mov r4, fp` first | corner copies, other order | allocation, fed by the coalescing |
| 0x106e, 0x1070 | `strh r3, [r2, #6]; movs r3, #1` in front of the other stores | behind them | reload registers are handed out in turn; retail is one turn further | before: the source (solved by 78) |
| 0x108c | none | `ldr r4, [sp, #136]` | the same turn: retail still has the address in r4 | before: the source (solved by 78) |
| 0x10b2 | `nop` | none | alignment of the literal pool | size only (solved by 78) |
| 0x114e to 0x115e | `bne; b 1266` twice | `beq` twice | the target is out of range in retail | size only (solved by 78) |
| 0x1204, 0x120e | loads of the indices in the order r4, r0, r1 | r1, r0, r2 | reload turn; retail starts behind the triangle branch | before: which copy of the join block is the original (075t dom1) |
| 0x1230 to 0x1256 | own test, `memcpy` and `finish += 10` for the second `push_back` | shared with the first one | 187r (cross jumping in csa) merges the ends when the registers agree | before: the source (solved by 78) |
| 0x12ae to 0x12ba | `beq` over an inline `memmove` | `bne` to a `memmove` at the end of the function | the block has frequency 0 in ours | before: estimates, 040t and 045i |
| 0x12d4 | call to the clone of the overflow function | call to the stand-in | name only | not a code difference |
| 0x12da | `nop` | none | alignment of the literal pool | size only |

**The missing 36 bytes** are: 28 for the test, the `memcpy` and `finish += 10` of the second `push_back` (0x123c to 0x1256), 4 for the two long branches (0x1150, 0x115e), 4 for two instructions in the copies at 0xa44 to 0xa7e, and 4 for the two `nop`s.
Against this, ours has 4 bytes that retail has not (`ldr r4, [sp, #136]` and the branch behind the `memmove` at the end). In attempt 78 only the 4 bytes of the copies and one `nop` are missing, and one branch is too many.

**`++countcol` belongs to both arms.** The reload pass hands out r0 to r4 in turn along the instruction chain. At the second arm (0x1064) retail is one turn further than attempt 65. That turn is the load of the address of `countcol` in the first arm.
With it the second arm keeps the address of the list in r4, the ends of the two arms no longer agree, and 187r merges only the counter itself. This is inferred from the listing; the two forms do the same.

**`sl` and `r8` at 0x5e6 are not a question of priorities.** In both programs r8 holds `i + 1` or the next index offset, and `sl` the other one, for the outer loop. Both are saved around the search loop in the slots 212 and 216.
The slots belong to pseudos that ira creates at the border of the loop, in the order of the pseudo numbers, at equal frequency. In attempt 65 the offset has r970 and `i + 1` has r973; both come from the pass gcse (146r), which numbers its registers in the order of its hash table.
That order depends on the pseudo numbers and the size of the table, so on everything in front of it. Retail has the reverse order. Attempt 81 supports this: the exchange disappears there, although the change does not touch the outer loop. So this is a consequence and no lead.

**Predicted and actual.** The block order was simulated with `bbro_zero.py` before the compile where the graph could be edited.

| attempt | predicted | actual |
|---|---|---|
| 78 | order of attempt 65, with the second `memcpy` block directly behind the first arm, as in retail; about 32 bytes more | as predicted, 32 bytes more |
| 79 | the triangle edge comes first at the join of `quad.d.index`, the order of the blocks stays, 0x1200 to 0x120e get retail's registers | edge, block order and 0x1200 to 0x120c as predicted. Not predicted: the index of `a` now gets fp in place of slot 36, which moves the indices and the stores of both arms |
| 80 | order of attempt 78 if the thin-quad block stays | the thin-quad block (0x1290) is gone, so the condition did not hold. Eight comparisons and the address of `lengths` at sp+52 are now as in retail |
| 81 | `finish` first at 0xd80 and the comparison at 0xbea right, as in attempts 46 to 54 | wrong: neither changed, and six comparisons of attempt 80 are lost |

The simulator reproduces the order of all four forms from their own dumps. For 80 and 81 no edited graph was simulated, only the order of attempt 78 was assumed.

**Which copy of the join stays in place.** dom1 threads both edges of the second test of `quad.d.index`. In the forms with full dumps (45, 55, 56, 65, 78) the block that stays is the one of the first edge in the predecessor list, whatever the block numbers are.
Attempts 56 and 79 have the triangle edge first, because inlining a function at the join rebuilds the edge list. Retail's registers at 0x1200 fit the triangle edge.

**The inline `memmove` needs a frequency of 1 for its block and 1 or 2 for the test in front of it** (simulated on attempt 78; all other blocks then keep their place). The growth function is inlined with frequency 1, and the `memmove` has 29 percent of that.
Doubling the frequencies of the whole tail breaks the order elsewhere. Taking the call heuristic away from `merged.push_back(j)` (15 in place of 6.7 percent) gives the right numbers but moves the growth block. No natural form was found.

**The corners.** Attempt 80 is the first form with `isThinQuad` and separate corners. It gets 0x82e, 0x83e, 0xa7c, 0xa88, 0xc1a, 0xc4a, 0xc56, 0xd0a and 0x1182 right, all of which are wrong in 78. It loses the thin-quad block.
Attempts 78 and 80 are therefore right in different places: 78 in the block structure, 80 in the versions.

Inferred statements in attempt 78: the counter in both arms, `isThinQuad`, the local `primitives`, `quad.d` as the first place of the free corner, `getPositionBuffer`, the four sides in front of the test, and the structs `SCollisionCorner` and `SCollisionQuad`.

Four of the six attempts of this visit were used, eighty-one in total. The other two were left, because no further form had support in the listing. The unit is not exact: this function still differs in 126 lines.

Next step: find what gives attempt 80 the thin-quad block back (the version of the start pointer of `merged`, see round 42), because the comparisons and the address of `lengths` are already right there. The change of attempt 79 can be combined with it later.

## Round 51 (2026-12-26, r51-w2): attempts 82 and 83, no match, parked

The question was why attempt 80 loses the thin-quad block. It is answered, and the block is back in both new forms. Attempts 78 and 80 were first rebuilt unchanged with more dumps (identical objects, no attempts).
All forms were compiled in a scratch copy with the limit 186. The unit in `src` is unchanged and no linked run was made. "Differ" counts bytes outside relocations, "lines" are full / with registers masked.

| attempt | change | size | differ | ratio | lines |
|---|---|---|---|---|---|
| 78 | for comparison | 4836 | 1557 | 0.947 / 0.987 | 126 / 47 |
| 80 | for comparison | 4828 | 1444 | 0.876 / 0.954 | 367 / 159 |
| 82 (patch) | attempt 78 with the corners `a`, `b`, `c` in a struct `SCollisionTriangle` and `d` as a separate `SCollisionCorner` | 4832 | 1576 | 0.943 / 0.976 | 154 / 84 |
| 83 (patch) | attempt 82 with an own variable `other` for the free corner, as in attempt 81 | 4804 | 1048 | 0.918 / 0.981 | 210 / 69 |

**Why attempt 80 loses the thin-quad block.** Out of SSA form (129t) joins the versions of `merged$_M_start` in the order of cost and then of version number. The block exists only if the version J of the PHI at the join of the quad and the triangle is lower than the version N of the new buffer in the growth of `merged`.

| attempt | J | N | thin-quad block |
|---|---|---|---|
| 78 | 948 | 1095 | present |
| 80 | 1147 | 1126 | missing |
| 82 | 25 | 1126 | present |
| 83 | 197 | 1120 | present |

J comes from the late scalar replacement (073t), which takes released names from a list, for `merged` first and then for the corners. The names at the head of that list were released by loop header copying (070t), one for each variable that has a PHI in a loop header.
In attempt 80 `b` and `c` are two such variables in the outer and in the inner loop. A list model showed that everything behind the head has to move by two names. One struct for `a`, `b` and `c` is one variable in place of two in both loops, which gives exactly these two names.

**What is right now.** Of the eighteen places followed since round 50, attempt 82 has fourteen as in retail: 0x82e, 0x83e, 0xa7c, 0xa88, 0xaea, 0xbea, 0xbf6, 0xc1a, 0xc26, 0xc4a, 0xc56, 0xd0a, 0x1182 and 0x1200. Wrong are 0x5e6, 0xb78, 0xd80 and 0x12ae.
Attempt 83 has the same four wrong and also shows 0xa7c, 0xa88, 0xbea and 0x1182 as different. The first three of these are only the slots sp+0 and sp+36 exchanged.
Against that, attempt 83 keeps the pointer of 0x906 in fp and the index of `a` in slot 36, as in retail. Attempt 82 puts the first in slot 4 and the second in fp.

**What is still wrong, with the cause.**

- 0xd80, `finish != end`: the operand order follows the versions of the two loop header PHIs. Retail needs the one of `finish` above the one of `end_of_storage`. They are 5 and 1314 in attempt 82, 5 and 1308 in attempt 83. In the list model, one more name taken in front of `merged` gives 1301 against 1300 and 1295 against 1294. The corners must not move with it, so one name fewer is needed between the two. No natural source for this was found.
- 0xa40 to 0xa7e, 0xb76 to 0xba4, 0xd62 to 0xd7e and 0xff8 to 0x100e: order of the corner copies on the loop edges, which follows the versions of the corner PHIs.
- 0x1230 to 0x1256 in attempt 83: the ends of the two `push_back` are merged again, because the reload registers of the two arms agree. This explains 28 of the 36 missing bytes. Attempt 82 keeps them apart.
- 0x12ae: the block of the inline `memmove` still has frequency 0 (see round 50).
- 0x5e6: `sl` and `r8` exchanged (see round 50, a consequence).

**Predicted and actual.** The list model predicted a low J, the thin-quad block and the corner comparisons for a move of two names; that came out in attempt 82, except for the copies at 0xb78. The block order was not simulated on an edited graph before these two compiles, although the task asked for it, and no prediction of the block order was written down.
Afterwards the simulator reproduced the order of both forms from their own dumps (141 blocks each). By position the order of attempt 82 is that of attempt 78.

**Checked by simulation or calculation only, not compiled.**

- `std::swap` of two corners: a call in the arm of `wc` breaks retail's block order, a call in the arm of `wa` alone keeps it.
- A constructor of `SCollisionVertexIndex` that takes the corners by reference and is inlined late breaks the order when the first arm gets the call estimate.
- Another order of the members of `SCollisionCorner`, or `b` in front of `c`, does not meet all conditions with the lists of attempts 82 and 83.

Inferred statements in the two patches: the structs `SCollisionCorner` and `SCollisionTriangle`, the separate `d`, `isThinQuad`, the local `primitives`, the counter in both arms, `getPositionBuffer`, the four sides in front of the test, and in attempt 82 `d` as the first place of the free corner. No retail symbol shows them.

**Patches.** Needed for the next visit: 78, 82 and 83. Redundant now: 19, 32, 34, 35, 41, 45, 47, 52, 54, 55, 59, 62, 64, 65, 79 and 80. Their results are in the tables of this note. None was deleted.

Two of the six attempts of this visit were used, eighty-three in total. The other four were left, because no further form had support in the dumps.

Next step: start from attempt 83 and look for a variable that takes one name in 073t in front of `merged`, together with one name fewer behind it. Then check whether the corner copies fall into place and with them the reload registers that merge the two `push_back` ends.

## Round 52 (2026-12-26, r52-w1): attempts 84 to 86, no match, parked

All forms were compiled in a scratch copy with the limit 186. The unit in `src` is unchanged and no linked run was made. "Differ" counts bytes outside relocations, "lines" are full / with registers masked.

| attempt | change | size | differ | ratio | lines |
|---|---|---|---|---|---|
| 78 | for comparison | 4836 | 1557 | 0.947 / 0.987 | 126 / 47 |
| 82 | for comparison | 4832 | 1576 | 0.943 / 0.976 | 154 / 84 |
| 84 | attempt 82 with the four positions in one struct `SCollisionQuad`, the indices as plain `unsigned short` variables, and an own variable `index` for the free corner | 4834 | 2385 | 0.839 / 0.885 | 530 / 455 |
| 85 | attempt 84 with `j < count` as the condition of the search loop in place of a `break` | 4834 | 2385 | 0.839 / 0.885 | 530 / 455 |
| 86 (patch) | attempt 84 with the four indices as members behind the positions of `SCollisionQuad`, and a constructor that sets `id` to 0xffff | 4840 | 716 | 0.942 / 0.986 | 143 / 53 |

The object of attempt 85 is identical to that of attempt 84.

**Attempts used.** Attempts 85, 78 and 82 were also rebuilt unchanged with virtual operands in the dumps of 062t to 073t. The objects are identical to the first ones. The round counts such a rebuild of an earlier form as an attempt, so this visit used all six: three new forms and three rebuilds.

**Predicted and actual.**

| attempt | predicted before the compile | actual |
|---|---|---|
| 84 | block order of attempt 83; corner comparisons right if `d` takes 12 or 15 names; 0xd80 wrong | block order wrong; `c` starts three names too early; 0xd80 wrong |
| 85 | block order of attempt 83, if the loop condition restores the frequencies of the triangle branch (simulated on the graph of 84 with blocks 77, 79 and 80 set to 0, 4 and 2) | no change |
| 86 | block order of attempt 78. This was an expectation from the graphs of 78 and 83, not a simulation of an edited graph. No list of names was predicted | as predicted, except that the numbers of two blocks (144 and 145) are exchanged |

**Why the block order of attempt 84 is wrong.** The join behind the search loop gets its predecessors in another order. After the inliner (028t) they are loop exit, header test, `break` in attempt 82, and header test, loop exit, `break` in attempt 84. The jump threading of 116t then leaves the triangle branch with frequency 8 in place of 4, and it is placed inline.
In attempt 84 the indices are SSA names, so the join has PHIs from 025t on. In attempts 78, 82 and 86 the indices are in memory and it has none. That fits the difference, but the code of the compiler was not checked for it.

**Correction for 0xd80, `finish != end_of_storage`.** Rounds 50 and 51 looked at the wrong PHIs. The comparison uses the versions of the PHIs at the header of the outer loop, and the lower version stands first. Retail needs `finish` below `end_of_storage`. In attempt 86 they are 1109 and 411. Among the forms with dumps (45 to 59, 65 and 78 to 83) only 47, 49 and 50 have this order, so the statement that attempts 46 to 54 are all right there is wrong.
The version of `finish` is a name released from `j`. By the list model it is high because `push_back(const int&)` takes the address of `j` until 052t.

**List of names for 073t.** The model below was checked on attempts 78, 82 and 84. The list consists of the old names of the outer loop header, the old and the new names of the inner loop, the names of the `k` loop, the second copies of the outer loop, a rest of the names released by dead stores, and the constant PHIs of the jump threading in 064t. `merged` takes 13 names first, then the corners follow in the order of the scalar replacement.
In attempt 86 that order is `ic`, `ib`, `id`, then the positions of `d`, `c` and `b`, each as Z, Y, X.

**What is still wrong in attempt 86.** Of the eighteen places followed since round 50, eight are as in retail: 0x82e, 0x83e, 0xa7c, 0xa88, 0xc1a, 0xc4a, 0xc56 and 0xd0a. Attempt 82 has fourteen, so attempt 86 is not better in every respect.

- 0xaea, 0xbea, 0xbf6 and 0xc26: operand order of four corner comparisons, which follows the versions of the corner PHIs.
- 0xa40 to 0xa78, 0xb76 to 0xba4, 0xd62 to 0xd7e and 0xff8 to 0x100e: order of the corner copies on the loop edges, the same cause.
- 0xd80: see above.
- 0xd9a to 0x1192: the slots sp+20 and sp+52, and sp+8, sp+20 and sp+24, are exchanged.
- 0x1200 to 0x1222: registers and order of the index subtractions.
- 0x12ae: the block of the inline `memmove` is still placed out of line (see round 50).
- 0x5e6: `sl` and `r8` exchanged.

**Search for a known struct.** The matched units have `triangle3d<T>` with three points and `CollisionMesh::Triangle` with three indices, but no struct with both. West Coast Hustle has no counterpart of this function.

Inferred in attempt 86: the struct `SCollisionQuad`, its member order and its constructor, the variable `index`, `isThinQuad`, the local `primitives`, the counter in both arms, `getPositionBuffer` and the four sides in front of the test. No retail symbol shows them.

Next step, not compiled: from attempt 86, find a form in which the address of `j` is not taken, for example a list of another integer type. By the model this gives `finish` a low version and corrects 0xd80. Simulate the list with the order of names given above before the compile. After that, look for a member order of `SCollisionQuad` that corrects the four comparisons.

## Round 53 (2026-12-26, r53-w1): attempts 87 to 90, no match, parked

### Attempt 87, prediction written before the compile

Change against attempt 86: `merged` is a list of `unsigned int`, so `push_back(j)` takes the address of a converted copy and `j` stays an ordinary SSA variable. Nothing in retail shows the
element type: the search loads whole words and compares for equality only, and the unit has no out-of-line clone of the growth function for this vector. So it is an inference.
Because `j` then has a PHI at the join behind the search loop from 025t on, the join is no longer removed as an empty block by the inliner's cleanup, and its predecessors keep the order they have
in 013t (this is what broke attempt 84). By hand simulation of `remove_forwarder_block`, `for (j = i + 1; j < count; ++j)` together with an else arm that sets `j = 0` gives loop exit, header test,
`break`, as in attempt 86.

- Names: `finish` at the outer loop header takes the old name of `j`, now a low one from 025t (below 100). `end_of_storage` stays near 411. So 0xd80 is right. The other names of the list keep their
  place, with small shifts of their numbers.
- The 18 places: the eight of attempt 86 and 0xd80, nine in all.
- Block order: that of attempt 86.

Result: as predicted for `finish` (version 7, `end_of_storage` 409), the place 0xd80 and the block order; the size is 4840. Not predicted: one released name fewer in the rest of dead stores (9 instead of 10),
which moves the corners by one place. `c.Y` and `c.Z` then get low names, and 0x83e, 0xa88, 0xc56 and 0xd0a turn round.

### Attempt 88, prediction written before the compile

The names of attempt 87 for 073t were put into a list, and the creation order of the scalar elements was read from the dumps: the late scalar replacement makes them in the order in which the blocks of the
chain touch them, and hands out the names in the reverse order. The constructor that runs first after the search in `merged` is an exception. Its block is a copy of the jump threading of vrp1 and stands at
the end of the chain, so its elements are created by their next use.
A script tried all orders of the members, with the index in front of or behind the position, set in the constructor or not, on the list of attempt 87 and on a list for a separate free corner `other`
(three high names more at the head of the names of vrp1). Of the forms with the member order a, b, c, d none has all twelve comparisons. The order d, a, b, c of corner structs (position, then index, index set to
0xffff in the constructor) together with a separate `other` has them all, for a rest of 8 and of 9 names and for three variants of the list.

- Names: `b.X` low at the loop header, `b.Y`, `b.Z` and all of `c` above 1070. The condition that the latch value of `c.Y` lies above its header value fails.
- The 18 places: 0x82e, 0x83e, 0xa7c, 0xa88, 0xaea, 0xbea, 0xbf6, 0xc1a, 0xc26, 0xc4a, 0xc56, 0xd0a, 0xd80, perhaps 0x1200. Wrong: 0xb78, 0x1182, 0x5e6, 0x12ae.
- Block order: that of attempt 87. No edited graph was simulated, because the change does not touch a branch.

Result: 4848 bytes, 1537 differ, 182 / 52 lines. The block order is as predicted and `sl`/`r8` at 0x5e6 became right by itself. Eleven of the twelve comparison places have the predicted order of the values. `b.Z` got 748 and
is wrong, because the names of vrp1 begin with one more low name (222) than in the assumed list. In 87 and 88 the two frames differ only by the exchange of sp+32 and sp+36 in most places.
In both, the search in `merged` has its two operands exchanged at 0xac, because the comparison is made in `unsigned int`; retail compares as `int`.

### Attempt 89, prediction written before the compile

With the list of attempt 88 no order of the members meets all conditions unless `c` is created before `b`, which no natural declaration gives. On the list of attempt 82 the natural order does: the positions a, b, c in
front of the indices in one struct, `d` separate, if the rest of dead stores has 4 names (6 in attempt 82). One name less comes from the ordinary `j` (as in attempt 87), and one more is taken by the loop header copy (070t)
if the search counter is `int k`, because `k < merged.size()` then has a conversion in the copied header. So: attempt 82 with these three changes, and the element of `merged` compared as `int`.

- Names (header, `d` test, latch, exit): ic 1418 1419 1420 1421; ib 1422 1497 1386 7; cZ 1307 760 257 453; cY 1298 1331 1330 1329; cX 1328 1152 1175 1150; bZ 1203 1201 272 1162; bY 1163 264 1164 1165; bX 279 754 1166 1167.
  All conditions hold except the one for the index of `c`.
- `finish` low (a name of `j`), `end_of_storage` about 407.
- The 18 places: the fourteen of attempt 82 and 0xd80; 0xb78 perhaps. Wrong: 0x5e6, 0x12ae.
- Block order: that of attempt 82.

Result: 4836 bytes, 1558 differ, 177 / 87 lines. The names of `b` and `c` are the predicted places of the list, and all conditions hold except the one for the index of `c`. Fourteen of the 18 places are right, the same ones as in attempt 82;
the block order is as predicted (the simulator gives the same order for 82 and 89). The slots of the corners behind the loop (0xd90 to 0xff8) are now all as in retail. Wrong prediction: 0xd80. The scalars of `d` stand in front of `j` in the list, so `finish` gets the old name of
`d.index` (805) and not that of `j`.

### Attempt 90, prediction written before the compile

Two independent changes to attempt 89, whose effects are at different places.

1. `SCollisionCorner` has the position in front of the index. The early scalar replacement then makes X the first scalar of `d`, and `finish` gets its low name (33 in attempt 89), so 0xd80 is right.
2. `SCollisionTriangle` gets a constructor that takes the three indices, which stand in front of the positions. The three stores then belong to the block behind the search in `merged`, which the jump threading puts at the end of the chain.
   The index elements are therefore created by their next use, the first convex arm, and there the index of `c` comes before that of `b`. In the list `ib` takes 1410 to 1413 and `ic` 1414, 1489, 1378, 7. The latch value of the index of `c` is then below its
   header value, as retail's slot sp+4 behind the loop requires.

- The other names stay. All conditions hold. The 18 places: all except 0x5e6 and 0x12ae, 0xb78 perhaps.
- Block order: that of attempt 89.

Result: 4836 bytes, 2906 differ, 344 / 136 lines. Worse than attempt 89, and most of the prediction was wrong.

- 0xd80 is not right. The first released scalar of `d` gets 804 whichever member it is, so the order of the members in `SCollisionCorner` does not matter for this place.
- The indices got the predicted names (`ib` 1410 to 1413, `ic` 1414, 1489, 1378, 7), but the slot behind the loop is still not sp+4.
- The names of vrp1 changed their order, which was not predicted. `b.Z` got 229 at the loop header, and 0xb02, 0xc0e, 0xc3e and 0xcfa turned round. The slots sp+36 and sp+40 are exchanged globally, and the place 0x1182 is lost.
- The block order is not that of attempt 89: the call of the comparison at 0x42e and its neighbours stand in another place than in retail.
- Two changes were made together, so it is not known which of them caused these losses. Calling them independent was a mistake.

### Summary of round 53

| attempt | size | differ | lines full / masked | places right of 18 | saved | change |
|---|---|---|---|---|---|---|
| 87 | 4840 | 1139 | 153 / 56 | see text | `-form87.patch` | attempt 86, `merged` as `unsigned int`, ordinary `j` |
| 88 | 4848 | 1537 | 182 / 52 | see text | `-form88.patch` | attempt 87, corners d, a, b, c with the position first, separate `other` |
| 89 | 4836 | 1558 | 177 / 87 | 14 | `-form89.patch` | attempt 82, the change of 87, positions in front of the indices, `int k` |
| 90 | 4836 | 2906 | 344 / 136 | 10 | no | attempt 89, position first in the corner, constructor for the three indices |

All forms are scratch compiles with the limit 186. No linked run was made, `src` is unchanged, and the unit is not exact. In 87 and 88 the place 0xd80 has retail's operand order but another register, and in 88 many places
differ only by the exchanged slots sp+32 and sp+36, so an automatic count of the places would be too low there. The call targets of attempt 89 agree with retail except for the known clone of the overflow helper.

**Supported by the dumps**

- `merged` with an element type that needs a conversion from `int` keeps `j` out of memory from the start. With the whole quad in one local (87, 88), `finish` gets the low name of `j`, and 0xd80 has retail's order.
- With a separate `d` (89, 90) the scalars of `d` stand in the list before `j`. `finish` then gets 805 or 804 against 412 for `end_of_storage`, and 0xd80 is wrong.
- The model of the list gives the names of `b` and `c` when the list itself is known. It does not predict the order of the names that vrp1 releases. This is why the predictions of 88 and 90 failed.

**Open conflict.** 0xd80 wants no scalars of `d` in front of `j`, while the corner comparisons and the slots behind the loop want a separate `d`. No form with both was found.

**Inferred statements in the saved forms.** Nothing in retail shows the element type `unsigned int` of `merged`, the arm `else { j = 0; }`, the cast of `merged[k]` to `int` (89), or the order of the members in the corner structs.

**Not reached.** Step 3, the subtractions at 0x1200, the exchanged slots and the `memmove` block at 0x12ae, was not worked on. `sl`/`r8` at 0x5e6 became right in attempt 88 only, and the cause was not examined.

**Next step.** First derive the release order of the names of vrp1 (`064t`) from the dumps of 82 and 87 to 90, so that the list can be calculated before a compile. Then look for a form in which `d` is separate for the late scalar
replacement (073t) but has no scalars in the early one (033t), and test one change at a time.

Four of the six attempts of this visit were used, ninety-three in total. The other two were left, because the list of vrp1 cannot be predicted yet and no further form had support.

## Round 54 (2026-12-26, r54-w1): attempts 91 and following

### The model of the released names (no compile of a changed form)

The forms 82, 86, 87, 88 and 89 were rebuilt unchanged with virtual operands in all tree dumps (`-fdump-tree-all-blocks-vops`, `-details` for 064t, 065t, 070t and 073t). The five objects are identical to the first ones, so these are no attempts.
The list of released names is a stack: last released, first reused. The scripts `vr.py` (064t), `md.py`, `names.py` (065t to 073t) and `es.py` (030t to 033t) replay it. `names.py` gives the real names of every PHI of 073t for all five forms.

| pass | rule |
|---|---|
| 030t ccp1, 031t forwprop1 | 031t releases the eleven comparisons that it folds into a condition, in the order of the block chain; they lie on top of the address temporaries that 030t releases |
| 033t esra | takes the PHI names first, one variable after the other in the reverse order of creation (Z, Y, X, then the index in attempt 89), each in the order of the block numbers |
| 064t vrp1 | releases the results of the dead copies that it folds, in dump order, then the results of the ASSERT_EXPRs in the order of the block chain. Jump threading then takes names from the top: the PHIs of the copied joins in the order of their block numbers. So the constant PHIs of the corner tests get the names of the last assertions of the chain |
| 065t dce1 | releases all dead PHIs, then all dead statements, both in the order of the block chain. The cleanup behind it releases the PHIs of merged blocks (11 in 82 and 89, 8 in 86 to 88), which then lie on top |
| 070t ch | takes one name for the new preheader of the search in `merged`, then copies the headers of the outer loop, the `j` loop and the `k` loop: one name per PHI and statement of the header, then one per new PHI. Afterwards the list is, from the top: the old names of the outer header (last PHI first), those of the `j` header (last PHI first), the copies of the `j` header, the copy and the old name of `k`, the copies of the outer header, and what 065t left |
| 073t sra | takes the names of all PHIs, one variable after the other: end, finish and start of `merged`, then the corners in the reverse order of creation |

What follows for 0xd80: `end_of_storage` takes the fourth name at the header of the outer loop, the old name of `merged` (412), and `finish` takes the eighth, the old name of the last non-virtual PHI at the head of the `j` loop. That PHI has to have a low name.
In attempt 89 it is `d.index`. In 033t `d.index` is the fourth variable, takes the places 13 to 17 and so gets an address temporary of 030t (805). The third variable takes the places 9 to 12, and its header PHI the eleventh name, 33, which is the last one of 031t.

### Attempt 91, prediction written before the compile

One change to attempt 89: the fourth corner is a plain position `d` and a plain index `id`, not a struct. Then only the three coordinates of `d` are split in 033t, `d.X` is the last PHI at the head of the `j` loop, and its name is 33.

- Names: `finish` 33 against 412 for `end_of_storage`, so 0xd80 is right. The numbers may shift by a few. `start` takes low names at the quad/triangle join, so the thin-quad block stays. The corners `b` and `c` keep their places in the list.
- The 18 places: the fourteen of attempt 89 and 0xd80. Wrong: 0x5e6, 0xb78, 0x12ae.
- Block order: that of attempt 89. The join behind the search loop has a PHI for `j` from 025t on in both forms, so its predecessors keep their order. No branch changes, so there is no edited graph to simulate.
- Of the other candidates (corner `d` in memory until 073t, created before or behind the triangle, with five or six variables at the outer header) none meets more conditions than attempt 89 in the model (`cand.py`), and 0xd80 fails in all of them. They are not compiled.

Result: 4836 bytes, 1543 differ, 191 / 92 lines. The names are as predicted: `finish` 38 against 413 for `end_of_storage`, and 0xd80 has retail's operand order for the first time together with a separate `d`. `start` has 206 at the join, so the thin-quad block is there.
Fifteen of the 18 places are right by operand order (at 0xd80 the registers are r1/r2 in place of r2/r3); wrong are 0x5e6, 0xb78 and 0x12ae. The simulator gives the real order of the blocks from the dumps of 91. Bytes and lines are not better than in 87 and 89:
the index of the free corner sits in slot 4 and not in fp (0x906, 0xa46, 0xbc0, 0xce8, 0x1002), and the copies on the loop exits (0xa46, 0xd62) differ with it.

### Candidates on attempt 91 (nothing compiled)

`canda.py` and `canda2.py` put every order of the members and both directions of the coordinates on the lists of 83, 89 and 91. With an own position `other` for the free corner no natural order fails fewer than two conditions. On the list of attempt 91, only orders with X created before Z and with `ib` before `ic` do better than attempt 91 (which fails just the one for `ic`), and only if 2 or 5 names are left over; attempt 91 leaves 4. So the model has no better order of the members.

### Attempt 92, prediction written before the compile

One change to attempt 91: the index of the free corner has its own variable `index`, as in attempt 87, and `id` is set only in the arms of the convex quad. `d` still takes the position first.

- Names: `id` and `index` are plain variables and take no name in 033t, so the scalars of `d` stay in the same places of the list. `finish` low, 0xd80 right. The list of 064t can change by the assertions of `index` and `id`; this part is not calculated.
- The 18 places: the fifteen of attempt 91 if the list of 064t keeps its order.
- The free index gets fp, as in 86 to 88, where it also has its own variable. Block order as in attempt 91.

Result: 4808 bytes, 184 / 84 lines. As predicted: `finish` 38 against 411, 0xd80 has retail's operand order, and the free index is in fp (0x906, 0xbc0 and 0xce8 are equal). The whole join 0x1200 to 0x1224 is equal to retail, which no earlier form had.
Not predicted: the corner scalars take three names each (no block of their own on the arm that keeps the corners), so they stand elsewhere in the list, and four comparisons outside the 18 places turn round (0xaf6, 0xc02, 0xc32, 0xcec: Y and X of `b` and `c`). The two `push_back` ends are merged again as in attempt 83, because the reload registers of the two arms agree; this is the missing 28 bytes.

### Attempt 93, prediction written before the compile

One change to attempt 92: the triangle is three `SCollisionCorner` (index and position, as in attempt 82) in place of three positions and three indices; `d` and `id` stay plain.

- `canda3.py` puts every order of the members on the real list of attempt 92. The present order fails four conditions (b.Y, latch of c.Y, latch of c.X, index of c). The order of the corner structs fails one, the latch of c.Z, and is the best natural order.
- Names (header, latch, exit): cZ 1385 1386 1387; cY 1388 1389 1464; cX 1352 6 1277; ic 1136 1135 525; bZ 1268 1338 1337; bY 1336 742 1102; bX 748 281 286; ib 738 1145 1146. `finish` 38 against 411.
- The 18 places: those of attempt 92, and the four comparisons back to retail's order. Block order as in attempt 92.

Result: 4800 bytes, 1503 differ, 175 / 75 lines. The four comparisons are right again and the names are the predicted places of the list. Fourteen of the 18 places are right (0xd80 by operand order); 0x1182 is lost only by the slot of the address of `lengths` (sp+20 in place of sp+52), and 0x5e6, 0xb78 and 0x12ae are wrong as before.

**What the coalescing out of SSA form shows** (`goo.sh`: 129t with details, unchanged rebuilds of 91 and 93).

- Only versions of one variable are joined. Pairs are taken by falling cost, at equal cost the pair with the lower first version first. The value of a corner scalar behind the search loop has two partners, the header and the latch, and joins the one with the lower version. The latch conditions of the model are therefore coalescing conditions.
- Read back from the copies at 0xa52 and 0xd62, retail joins X, Z and the index of `c` with the latch and Y with the header, and `id` behind the loop is a variable apart from the free index (fp to slot 16). Attempt 93 misses only Z, attempt 91 only the index of `c`.
- The two `push_back` ends stay apart (28 bytes) when the block with the copies for the unchanged corners stands in front of the subtractions in the instruction chain, because reload hands out its registers in turn along that chain. This is so in 82, 89 and 91, where each scalar has four names in 073t: the failed arms have a join of their own, because `id` is set to 0xffff in the loop and is known there. In 83, 92 and 93 (three names) the block comes later and the ends are merged.

So retail needs four names per scalar, as in 91, and an own variable for the free index, as in 92.

### Attempt 94, prediction written before the compile

One change to attempt 91: the free index has its own variable `index`, set to 0xffff at the top of the loop body together with `id` (attempt 92 did not set `id` there).

- Four names per scalar; `finish` low against about 412; 0xd80 right; the free index in fp; the two `push_back` ends apart, so about 4836 bytes.
- Order of the members as in 91, so the index of `c` still joins the header (one condition fails); the comparison with b.Z can fail as in 91. Fifteen of the 18 places.

Result: 4808 bytes, 165 / 78 lines (full lines are the fewest since attempt 86, 143). Four names per scalar, `finish` 38 against 412, the free index in fp, 0x1182 right; fifteen of the 18 places. As the model says, the comparisons with b.Z (0xb02, 0xc0e, 0xc3e, 0xcfa) and the coalescing of the index of `c` are wrong.
Not as predicted: the two `push_back` ends are merged although the copy block stands in front of the subtractions. So four names are not enough for them; the turn of the reload registers also depends on the copies in that block.

**Why b.Z turns round.** Its header takes the name of an assertion on `id` in 064t. vrp1 inserts the assertions in the order of the versions of the tested names. A plain `id` has a low version (9), its assertions get low names (749, 282, 287, 739). `d.index` as a scalar of 033t has a high version (804 in attempt 89) and gets names above 1140. Retail needs the second case, so `id` is a member of a struct.
At 0xd80 the header PHI of `d.index` then needs a low name. With an own variable for the free corner each scalar of `d` has one PHI less in 033t (three in 83 against four in 82), and the index comes down to the names of 031t (28 in 83).

### Attempt 95, prediction written before the compile

One change to attempt 89: the free corner is an own `SCollisionCorner other`; `d.index = 0xffff` stays at the top of the loop body.

- `finish` about 28 against about 412, so 0xd80 right; the free index in fp; four names per scalar.
- `canda7.py`: with the four dead PHIs of `other` in the list, only the condition for the index of `c` fails, as in 89. With `ib` taken before `ic` none would fail.
- The 18 places: the fourteen of 89 and 0xd80; wrong 0x5e6, 0xb78, 0x12ae.

Result: 4808 bytes, 256 / 67 lines. The names are as predicted: `finish` 33 against 412, all comparisons have retail's order and only the index of `c` joins the wrong side. 0x5e6 and 0x1182 are right too, so by operand order sixteen of the 18 places are right (wrong: 0xb78, 0x12ae), the most of all forms.
The count of full lines is high because three pairs of slots are exchanged through the whole function (sp+0 and sp+36, sp+20 and sp+24, sp+140 and sp+144). The own positions of `other` are copied to `d` at 0xd62, which retail does not do: retail keeps the free position in `d` itself and only the index apart. The two `push_back` ends are merged again.

### Attempt 96, prediction written before the compile

Attempts 87 (ends apart, 4840 bytes) and 88 keep the whole quad in memory until 073t. `canda8.py` puts every order of the members of such a quad on the real lists of 86, 87 and 88. On the list of 87 the best order is four corners d, a, b, c with the index in front of the position; one condition fails (the latch of c.Y).
Attempt 88 had this order of the corners, but the position first and an own `other`. One change to attempt 87: its members become `SCollisionCorner d, a, b, c`, index first.

- `finish` about 7 against 409; the free index in fp; block order and the two ends as in 87, so 4840 bytes.
- All corner comparisons right; wrong 0x12ae, and perhaps 0x5e6 and 0xb78.

Result: 4832 bytes, 129 / 55 lines; the full lines are the fewest since attempt 78 (126). `finish` 8 against 409 as predicted, and the two `push_back` ends are apart. The prediction for the corners is wrong: 073t did not take the names in the reverse order of the members.
It took `d` first (index, Z, Y, X), then `c` (Z, Y, X, index), then `b`, although `d` is declared first. So c.Z gets 1136 and c.Y 740, and twelve corner comparisons among the 18 places turn round. In attempt 88, with the position first and an own `other`, `d` came last. `canda8.py` is therefore only valid for the orders that were seen, and its ranking must not be used
until the rule for the order in which 073t creates the scalars is known.

### Summary of round 54

| attempt | size | differ outside relocations | lines full / masked | places right by operand order | saved | change |
|---|---|---|---|---|---|---|
| 91 | 4836 | 1543 | 191 / 92 | 15 | no | attempt 89 with a plain position `d` and a plain `id` |
| 92 | 4808 | 490 | 184 / 84 | 15 | no | attempt 91, own `index` for the free corner |
| 93 | 4800 | 1503 | 175 / 75 | 14 (0x1182 lost by a slot) | no | attempt 92, the triangle as three `SCollisionCorner` |
| 94 | 4808 | 853 | 165 / 78 | 15 | `-form94.patch` | attempt 92, `id = 0xffff` at the top of the loop body |
| 95 | 4808 | 1039 | 256 / 67 | 16 | `-form95.patch` | attempt 89, own `SCollisionCorner other` |
| 96 | 4832 | 1560 | 129 / 55 | 2 (0xd80, 0x1182) | `-form96.patch` | attempt 87 with corners d, a, b, c, index first |

The six attempts of this visit are used, ninety-nine in total. All are scratch compiles with the limit 186. No linked run was made, `src` and `config` are unchanged, and the unit is not exact. The places are read from the listing: an exchanged slot or another register with retail's operand order counts as right, which `cor.py` does not do.
The size decides how far the code behind 0xa50 is shifted, so the byte counts of forms of different size cannot be compared. The simulator gives the real block order of 92 to 96 from their own dumps.

**Supported by the dumps and the listing**

- The names that 073t hands out follow from the list of released names; the model gives the real ones for all eleven forms with dumps (82, 83, 86 to 89, 91 to 96).
- A low name for the last PHI of the `j` loop header puts 0xd80 right, also with a separate `d` (91 to 95).
- The free index in a variable of its own gets fp at 0x906, as in retail (92 to 96).
- The sides on which the values behind the loop are joined (see the result of attempt 93).

**Refuted**

- Four names per scalar do not keep the two `push_back` ends apart (94 and 95). They are apart in 82, 87, 89, 91 and 96 and merged in 83 and 92 to 95. The cause is the turn of the reload registers in the block of the subtractions at 0x1012; what sets it was not found.

**Not reached.** Part C as such: the exchanged slots and the `memmove` block at 0x12ae, which is out of line in all forms. The join at 0x1200 to 0x1224 became equal to retail in 92 to 94 as a side effect.

**Inferred statements in the saved forms.** Nothing in retail shows the element type `unsigned int` of `merged` and the cast of `merged[k]` to `int`, the arm `else { j = 0; }`, the place of `id = 0xffff` (94) or `d.index = 0xffff` (95) in the loop body, the own variables `index` and `other`, or the order of the members (96).

**Next step.** First find the rule by which 073t creates the scalars of a struct, from the dumps of 82, 87, 88, 93 and 96 (no compile of a changed form). Then correct `canda8.py` and search the quad in one struct again, because 87 and 96 are the forms with the ends apart. The target is: `finish` low, no failing corner condition, X, Z and index of `c` joined with the latch, Y with the header.

### Scripts of the model

They stood in the ignored folder `build/r54` and are kept here in full. The candidate scripts (`cand.py`, `canda*.py`) only put orders of members on these lists and are not kept. Input are the dumps of `CreateCollisionsList`, one file per pass in `<dir>/x/`, compiled with `-fdump-tree-all-blocks-vops` and `-details` for vrp1, dce1, ch and sra.

`md.py`

```python
"""md.py dir : replay of the list of released names through 065, 070 and 073.
Rules: 065 releases first the PHIs, then the statements, both in the order of the block chain (all definitions of a statement: real, then virtual);
070 takes one name per definition of the copied header and per new PHI and releases the replaced names; 073 takes in the order of `takes`."""
import re,sys
def load(p,cut=True):
    t=open(p).read()
    if cut: t=t[t.rindex('\nstatic void CCustom'):]
    B=[]
    for q in re.split(r'\n(?=  # BLOCK \d+)',t)[1:]:
        k=int(re.search(r'BLOCK (\d+)',q)[1]); L=[];pend=[]
        for l in q.split('\n'):
            m=re.match(r'  # ([\w$.]+)_(\d+)(?:\([^)]*\))? = (PHI|VDEF)',l)
            if m and m[3]=='PHI': L.append(('PHI',[(m[1],int(m[2]))])); continue
            if m: pend.append((m[1],int(m[2]))); continue
            if l.startswith('  #') or not l.startswith('  '): continue
            m=re.match(r'  ([\w$.]+)_(\d+) = ',l); D=([(m[1],int(m[2]))] if m else [])+pend; pend=[]
            L.append((l.strip(),D))
        B.append((k,L))
    return B
def defs(B): return {v:(n,k,s if s=='PHI' else 'def') for k,L in B for s,D in L for n,v in D}
if __name__=='__main__':
    d=sys.argv[1]+'/x/'
    P={n:load(d+f) for n,f in (('63','063t.mergephi2'),('64','064t.vrp1'),('65','065t.dce1'),('69','069t.tailr2'),('70','070t.ch'),('72','072t.cplxlower'),('73','073t.sra'))}
    N={k:defs(v) for k,v in P.items()}
    st=[]
    alive=N['65']
    gone=lambda n,v,A: A.get(v,(None,))[0]!=n
    for kind in (1,0):
        for k,L in P['64']:
            for s,D in L:
                if (s=='PHI')==bool(kind):
                    for n,v in D:
                        if gone(n,v,alive): st.append((v,n,k,'PHI' if kind else s[:40]))
    st=st[::-1]
    print('released by 065:',len(st))
    a,b,c=N['65'],N['70'],N['73']
    for v,n,k,s in st:
        print('%5d %-14s bb%-4d %-42s 070:%-26s 073:%s'%(v,n,k,s,b.get(v,'-'),c.get(v,'-')))
```

`names.py`

```python
"""names.py dir... : model of the list of released SSA names (last in, first out) from 064t (vrp1) to 073t (sra).
Input: the dumps up to 069t (with -vops; 064t with -details). Output: the names that 070t and 073t hand out, against the real ones.

064t  1. vrp1 pushes the results of the dead copies that it folds ("Removing dead stmt", in dump order), then the results of the ASSERT_EXPRs
         in the order of the block chain (remove_range_assertions).
      2. jump threading takes from the top: the copies of the joins (PHIs of the blocks in the order of their numbers), then the statements.
065t  3. dce1 pushes the dead PHIs, block chain order, then the dead statements, block chain order (real result first, then the virtual one).
      4. the cleanup behind it merges blocks and pushes the PHIs with one argument (C, on top of the rest).
070t  5. one name for the PHI of the new preheader of the search in `merged`; then the loops outer, j, k. Each takes one name per PHI of the header
         and per statement of the copied header (copies), then one per new PHI.
      6. afterwards the list is, from the top: the old names of the outer header (last PHI first), those of the j header, the copies of the j header
         (last PHI first), the copy and the old name of k, the copies of the outer header, then what 065 left.
073t  7. takes all PHI names, one variable after the other, each in block number order, then the names of the definitions."""
import re,sys
from md import load,defs
from collections import OrderedDict
def form(d):
    d+='/x/'; P={n:load(d+f) for n,f in (('64','064t.vrp1'),('65','065t.dce1'),('69','069t.tailr2'),('70','070t.ch'),('73','073t.sra'))}
    N={k:defs(v) for k,v in P.items()}
    t=open(d+'070t.ch').read()
    hd={int(m[1]):int(m[2]) for m in re.finditer(r'Duplicating header of the loop (\d) up to edge (\d+)->',t)}
    A=N['65']; dead=lambda n,v: A.get(v,(None,))[0]!=n
    dp,ds,mg=[],[],[]
    raw=dict()
    for k,L in P['64']:
        for s,D in L:
            for n,v in D:
                if dead(n,v): (dp if s=='PHI' else ds).append(v)
    # PHIs with one argument, or whose block was merged, leave in the cleanup
    x64=open(d+'064t.vrp1').read(); x64=x64[x64.rindex('\nstatic void CCustom'):]
    uses=open(d+'065t.dce1').read(); uses=uses[:uses.rindex('\nstatic void CCustom')]
    return P,N,hd,dp,ds,t
def takes73(N,P):
    D=OrderedDict()
    for k,L in P['73']:
        for s,X in L:
            for n,v in X:
                if N['70'].get(v,(None,))[0]!=n and s=='PHI' and '$' in n: D.setdefault(n,[]).append((k,v))
    return {n:[v for k,v in sorted(x)] for n,x in D.items()}
if __name__=='__main__':
    for f in sys.argv[1:]:
        P,N,hd,dp,ds,t=form(f)
        # what 070 took from the pushes of 065, by the replacement tables
        blk={k:L for k,L in P['69']}
        H={k:[D[0][1] for s,D in blk[b] if s=='PHI'] for k,b in hd.items()}
        tab=[[tuple(map(int,re.findall(r'_(\d+)',l))) for l in q.split('\n') if '->' in l] for q in re.findall(r'O_1, \.\.\., O_j\n\n(.*?)\n\n',t,re.S)]
        maps=[{} for _ in tab]
        cp=[]
        for ln,q in zip((1,3,2),tab):
            pass
        real=takes73(N,P)
        seq=[]
        for n,x in real.items(): seq.append((n,x))
        olds=lambda l:H[l][::-1]
        pool=[v for v in ds[::-1]]
        # merged PHIs: dead PHIs that 070 took while names of S were still on the list
        S=ds[::-1]; Phi=dp[::-1]; used70={v for v,(n,k,s) in N['70'].items() if N['69'].get(v,(None,))[0]!=n}|{a for q in tab for (a,*_) in q}
        C=[v for v in Phi if v in used70]; Phi=[v for v in Phi if v not in C]
        real73=[v for n,x in seq for v in x]
        nO=len(H[1]); nI=len(H[3])
        outer=[a for a,*r in tab[0]]; inner=[a for a,*r in tab[1]]; kk=[a for a,*r in tab[2]]
        n70=1+len(outer)+len(inner)+len(kk)
        L=C+S+Phi
        took,rest=L[:n70],L[n70:]
        ok70=set(took)==set(outer+inner+kk)|({v for v in used70})
        o0=1+0; ci=took[1+len(outer):1+len(outer)+nI]      # copies of the j header, in PHI order
        kc=took[1+len(outer)+len(inner)]
        inv={a:r[0] for a,*r in tab[0]}
        newphi={v for v in outer if v in N['70']}
        co=[]
        for h in H[1]:
            c=[a for a in outer if inv[a]==h and a not in newphi]; co+=c
        lst=olds(1)+olds(3)+ci[::-1]+[kc,tab[2][0][1]]+co[::-1]+rest
        # in 073 the names are taken variable by variable
        # order of the variables: found by place in the list, checked for contiguity
        order=sorted(seq,key=lambda e:min(lst.index(v) if v in lst else 9999 for v in e[1]))
        got=[v for n,x in order for v in x]
        print('==',f,'070 names',ok70,len(took),'C',len(C),'S',len(S),'Phi',len(Phi),'S left',max(0,len(C)+len(S)-n70),
              '| 073 list equal:',got==lst[:len(got)],len(got))
        for i,(a,b) in enumerate(zip(got,lst)):
            if a!=b: print('   first difference at',i,a,b,lst[max(0,i-4):i+8],got[max(0,i-4):i+8]); break
        print('   order:',' '.join('%s(%d)'%(n,len(x)) for n,x in order))
        print('   finish hdr slot',lst[7],'end hdr slot',lst[3])
```

`vr.py`

```python
"""vr.py dir : 064t: stack of released names after remove_range_assertions, and what the threading takes from it"""
import re,sys
d=sys.argv[1]; t=open(d+'/x/064t.vrp1').read()
a=t.index('SSA form after inserting ASSERT_EXPRs'); b=t.index('Immediate_uses',a)
ins=t[a:b]; fin=t[t.rindex('\nstatic void CCustom'):]
sub=t[t.index('Substituting values and folding'):t.rindex('SSA replacement table')]
T=t[t.rindex('SSA replacement table'):t.rindex('\nstatic void CCustom')]
rel=[]
for m in re.finditer(r'Removing dead stmt ([\w$.]+)_(\d+) =',sub): rel.append((int(m[2]),'dead '+m[1]))
nd=len(rel)
for m in re.finditer(r'\n  (?:# )?([\w$.]+)_(\d+) = ASSERT_EXPR',ins): rel.append((int(m[2]),'assert '+m[1]))
print('dead',nd,'asserts',len(rel)-nd)
st=[x for x in rel][::-1]
def names(s):
    D={}
    for q in re.split(r'\n(?=  # BLOCK \d+)',s)[1:]:
        k=int(re.search(r'BLOCK (\d+)',q)[1])
        for m in re.finditer(r'\n  # ([\w$.]+)_(\d+)(?:\([^)]*\))? = (PHI|VDEF)',q): D[int(m[2])]=(m[1],k,m[3])
        for m in re.finditer(r'\n  ([\w$.]+)_(\d+) = ',q): D[int(m[2])]=(m[1],k,'def')
    return D
old=names(ins); new=names(fin)
mp={int(m[2]):m[3] for m in re.finditer(r'\n([\w$.]+)_(\d+) -> \{ ([^}]*)\}',T)}
if __name__=='__main__':
    for v,w in st:
        n=new.get(v); print('%5d %-22s now %-32s %s'%(v,w,n if n and n[0]!=w.split()[1] else (n or '-'),'map '+mp[v] if v in mp else ''))
```

`es.py`

```python
"""es.py dir : names released between 029t, 030t, 031t and the ones 033t takes (PHIs), with the statement"""
import sys
from md import load,defs
d=sys.argv[1]+'/x/'; F=['028t.einline2','029t.copyrename1','030t.ccp1','031t.forwprop1','033t.esra']
B=[load(d+f) for f in F]; N=[defs(b) for b in B]
E=[(v,x) for v,x in N[4].items() if N[3].get(v,(None,))[0]!=x[0]]
new={v:x for v,x in E}
for i in range(3):
    print('released',F[i],'->',F[i+1])
    for k,L in B[i]:
        for s,D in L:
            for n,v in D:
                if v not in N[i+1]: print('  %5d bb%-4d %-60s esra: %s'%(v,k,s[:60],new.get(v,'-')))
print('esra PHIs',sorted([(x[0],x[1],v) for v,x in E if x[2]=='PHI']))
```

## Round 55 (2026-12-26, r55-w1): attempts 100 to 105, no match, parked

### The order in which 073t creates the scalars of a struct (no compile)

`acc.py` rebuilds the order from the dump in front of the pass and gives the real order of the instantiation in all nine forms with dumps (82, 87, 88, 91 to 96), for 073t (from 072t) and for 033t (from 031t).

- `lookup_element` puts a new element at the front of the list of its parent. The scalars of one struct are therefore created in the reverse order of the first access, level by level: first the members of the struct, then the fields inside each member.
- The accesses are read in the order of the block chain, within a statement the left side first. The names are handed out in the order of creation.
- The member that is constructed first behind the search in `merged` is the exception that attempt 96 fell over. Its stores stand in the block that vrp1 copies to the end of the chain, up to the first label of an inlined constructor. So this member counts from its next access, and not from its constructor. In attempt 96 this is `d`.

With this order the model of the names has to be corrected: the ranking of `canda8.py` is replaced by `q1.py` and `q2.py`.

**Candidates.** On the real lists of 87 and 96 the walk "c (Z, Y, X, index), b (Z, Y, X, index), a, d (Z, Y, X, index)" gives all 36 corner comparisons retail's operand order; only the latch condition of `c.Y` fails. Member orders that give it with the index in front: `a, d, b, c`, `c, d, a, b`, `c, a, d, b`,
and `d, a, b, c` if a labelled constructor stands in front of the quad. `normal` cannot be that object: retail clears it at sp+328 in front of the loop (0x70 to 0x74).

### Attempt 100, prediction written before the compile

One change to attempt 96: the members of `SCollisionQuad` in the order a, d, b, c.

- Names (header, latch, exit): cZ 1128 1117 1119; cY 1265 226 1339; cX 1338 1337 1336; ic 1335 1334 1333; bZ 1332 1331 746; bY 1115 1136 1097; bX 224 740 1130. `finish` 8 against 409.
- All 36 corner comparisons and 0xd80 right. Wrong 0x12ae, the copies of `c.Y` at the loop exits, perhaps 0x5e6 and 0xb78.
- Block order and the two ends of `push_back` as in 96.

Result: 4848 bytes, 1500 differ outside relocations, 126 / 48 lines. All names of the prediction are the real ones (checked with `names.py` on dumps of the unchanged form), the block order is as predicted and all 36 corner comparisons, 0xd80, 0xa7c, 0xa88 and 0xbea have retail's operand order.
What is left has five causes: the comparison in the search in `merged` (0xac, made in `unsigned int`), `c.Y` joined with the latch in place of the header (0xa42 to 0xa78, 0xb76 to 0xba4, 0xd62 to 0xd7e; it also moves the address of `lengths` from sp+52 to sp+20), the order of the copies at 0xff8 and the turn of the reload registers behind it, the join at 0x1200, and the `memmove` block at 0x12ae.

### Attempt 101, prediction written before the compile

`q4.py` tries every order of the groups d, b, c, `ib`, `ic`, `id` on the real list of attempt 100. Four orders meet every condition, all of the shape "position of d (Z, Y, X), b (Z, Y, X, index), c (Z, Y, X, index), id". So the scalars are created in the order `id`, c, b, position of d.
One change to attempt 100: `SCollisionQuad` holds `vector3df d; unsigned short id;` and then the corners c, b, a. The constructor of `d` stands in the copied block, so `d` counts from its first store in the search loop, and `id` keeps its place behind the label.

- Names (header, latch, exit): bZ 1332 1331 746; bY 1115 1136 1097; bX 224 740 1130; ib 1131 736 1132; cZ 1161 757 259; cY 1163 1166 1088; cX 1110 1108 221; ic 1255 1253 1251. `finish` 8 against 409.
- All corner comparisons and 0xd80 right, `c.Y` joined with the header, X, Z and the index of `c` with the latch, so the copies at 0xa42, 0xb76 and 0xd62 and the slot sp+52 become right.
- Wrong: 0xac, 0x12ae, perhaps 0xff8 and 0x1200. Block order as in 100.

Result: 4844 bytes, 1036 differ outside relocations, 104 / 38 lines (ratio 0.9592 / 0.9897), the best form so far. All names are the predicted ones, the block order is right, `c.Y` is joined with the header and every value sits in retail's slot at the loop ends.
Wrong prediction: the address of `lengths` is still in sp+20. The registers of the copies at 0xb76 to 0xba4 are also not retail's.

**What the registers of those copies depend on.** The four latch values of `c` get r0 to r3 from ira in the search loop, not from reload. ira pushes them in the reverse order of their allocno numbers, and those follow the order of the copies in the block behind the corner tests.
The copies stand in descending order of the names of the latch values (read from the dumps of 100 and 101). Retail has index r0, Z r1, X r2, Y r3. So the latch names must satisfy X > Z > index. This is an additional condition (`ira` in `q5.py`).

### Attempt 102, prediction written before the compile

`q8.py` tries all orders of the members for corners with the index in front of or behind the position, and `d` as a corner or as a position with an own `id`, on the list of 101 with its first run made longer or shorter.
Only one natural layout meets every condition near the real list: the corners have the position first, and `d` and `id` stand in front of them. It does so if the list has three more names of dead stores in front (d with four names), or if the scalars of `d` take three names.
Three more dead stores are what `center` gives when it is passed by reference to a function that is inlined after the early passes. The test of the plane is written three times, so a helper is plausible.
Both changes are needed together, so they are made together: `position` in front of `index` in `SCollisionCorner`, and `getPlaneOffset(corner, center, normal)`.

- Names (header, latch, exit): ib 1332 1331 1330; bZ 1329 1328 746; bY 1115 1136 1097; bX 224 740 1130; ic 1131 736 1132; cZ 1161 757 259; cY 1163 1166 1088; cX 1110 1108 221.
- All conditions hold, also the one for the registers of the copies. Block order as in 101.
- Wrong: 0xac, 0x12ae, perhaps 0x5e6 and 0x1200.

Result: 4844 bytes, 1494 differ outside relocations, 103 / 44 lines. All 53 names of 073t are the predicted places of the list, all 36 corner comparisons and the block order are right, and all values are joined on the predicted sides. Wrong: the registers of the copies at 0xb76. The additional condition of this attempt was derived from too few forms and is replaced by the following.

**What gives the index of `c` r0.** The dumps of ira (178r) for 100, 101 and 102 show it. The four latch values of `c` have the numbers 510 (index; its loop exit is visited first) and 511 to 513 (the coordinates, by register number). ira pushes the value with the fewest conflicts first; at equal numbers the highest number goes first. The last one popped gets r0.
In 100 the numbers of conflicts are 52, 51, 50 and 49 in the order in which the arm that turns the corners round (0xff8) sets them, because the free corner dies step by step between them. In 101 and 102 they are all 52, because all of `c` is set before any of `b`.
Retail needs the order X, Y, Z, index in that arm, each followed by the copy into `b`. The listing agrees: the copy of Z goes through r0 at 0xffa to 0x100a, and the index of `c` is loaded into r0 only after that. So 073t makes the scalars of `c` before those of `b`, and the index of `c` before its Z. Attempts 101 and 102 have `b` first and cannot be the retail form.

### Attempt 103, prediction written before the compile

`q11.py` and `q12.py` look for lists on which `c` comes before `b` and the index of `c` before its coordinates. With the whole quad in memory until 073t there is none for any number of left-over names: behind the constant PHIs the list then has low names at the wrong places, because the tests of `quad.id` are tests of a loaded temporary.
With a separate corner `d`, whose index is a scalar with a high version from 033t on, its three assertions give high names. On the real lists of attempts 89 and 95 (4 names left over, four names per scalar), one order meets every condition: `ib`, `ic`, `c`, `b`. It needs the index of `c` to be used before that of `b`.
That is what a constructor of the triangle that takes the three indices gives: its stores stand in the block that vrp1 copies to the end of the chain, so the indices count from the first convex arm. Attempt 90 had this constructor and got these names. It lost the comparisons because of its other change: with the position first in the corner, `d.index` gets low names in 033t, as a plain `id` does.

The form is attempt 89 with two changes, each known from an earlier form: the constructor (90, without the change of the corner) and an own variable `index` for the free corner (92, 94), with `d.index = 0xffff` at the top of the loop body.

- Names (header, `d` test, latch, exit), if the list keeps its shape: ib 1410 1411 1412 1413; ic 1414 1489 1378 7; cZ 1302 754 234 448; cY 1293 1364 1363 1362; cX 1361 1160 1175 1148; bZ 1149 1205 262 1163; bY 1164 265 1165 1166; bX 284 755 1167 1168.
- All corner conditions hold and the registers of the copies at 0xb76 are retail's. 0x5e6 is not predicted, 0x1182 and 0x1200 are right as in 91 to 94.
- Wrong: 0xd80 (`finish` gets the header name of `d.index`, about 805, against 412) and 0x12ae.
- Block order as in 89.

Result of attempt 103: 4816 bytes, 4296 raw bytes differ, 2915 outside relocations, 323 / 116 lines, ratio 0.8715 / 0.9697. Block order is exact by the simulator (141 blocks). The order of the scalars is as predicted (`ib`, `ic`, `c`, `b`, 4 names left over), but the list itself has other names than attempt 89, so the predicted numbers do not hold.
The prediction for the copy registers is refuted: at 0xb78 the index gets r2, Z r0 and X r1, where retail has r0, r1 and r2.
The dump of ira shows why. The index has the fewest conflicts (49, against Z 50, Y 51, X 52), but `d.Z`, the one value that only separates it from Z, is pushed before all four. The counts that remain are 14, 14, 15 and 16, and at equal counts the higher number, Z, goes first. The condition "`c` before `b`" is therefore not sufficient: the index must have strictly fewer remaining conflicts than each coordinate when the first of the four is pushed.
The comparisons at 0xa7c and 0xbea are also wrong, and 26 bytes are missing at the ends of `push_back`. The form is not better than attempt 101.

### Attempts 104 and 105, predictions written before the compiles

Both start from attempt 101, the best form, and each changes one thing.

- Attempt 104: the search loop compares `static_cast<int>(merged[k]) == i`, as attempts 89 to 95 do. Predicted: the operand order at 0xac becomes retail's, nothing else changes, the names of 073t stay equal, 4844 bytes.
- Attempt 105: attempt 104 with `__builtin_expect(bytes != 0, 1)` in `copyTrivial`. Exact code in `CStreamTextureManager.cpp` has the same expression in its copy helper. Predicted: the `memmove` block gets frequency 1 as the block around it has, bbro keeps it in line, the 4 bytes too many at 0x12ae go and the size is 4840. The names of 073t and the order of all other blocks stay. The hint is inferred: only the block order supports it here.

Result of attempt 104: 4840 bytes, 1848 raw bytes differ, 715 outside relocations, 117 / 41 lines, ratio 0.9513 / 0.9892. 0xac is right and the names of 073t follow the model. The rest of the prediction is refuted: the size falls by 4 bytes and registers and slots behind 0xa40 change, so the cast also reaches the allocator.

Result of attempt 105: 4840 bytes, 1809 raw bytes differ, 679 outside relocations, 105 / 29 lines, ratio 0.9547 / 0.9926. The `memmove` block at 0x12ae is in line and equal to retail, and from 0x12a0 to the end only the name of the called clone at 0x12d4 differs. The size was already 4840 in attempt 104, so the predicted gain of 4 bytes did not come from this block. The other 30 sections of the object are identical to those of attempt 101.

### Summary of round 55

| attempt | size | raw bytes differ | differ outside relocations | lines full / masked | saved | change |
|---|---|---|---|---|---|---|
| 100 | 4848 | 2693 | 1500 | 126 / 48 | no | attempt 96 with corners a, d, b, c |
| 101 | 4844 | 2191 | 1036 | 104 / 38 | no | `vector3df d; unsigned short id;` in front of corners c, b, a |
| 102 | 4844 | 2702 | 1494 | 103 / 44 | no | attempt 101, position first in the corner, `getPlaneOffset` |
| 103 | 4816 | 4296 | 2915 | 323 / 116 | no | attempt 89, triangle constructor with the three indices, own `index` |
| 104 | 4840 | 1848 | 715 | 117 / 41 | no | attempt 101, `merged[k]` cast to `int` |
| 105 | 4840 | 1809 | 679 | 105 / 29 | `-form105.patch` | attempt 104, `__builtin_expect` in `copyTrivial` |

The six attempts of this visit are used, 105 in total. All are scratch compiles with the limit 186. No linked run was made, `src` and `config` are unchanged, and the unit is not exact. Attempts 89 and 95 were also rebuilt unchanged for their dumps with virtual operands; the objects are identical to the earlier ones.

**Supported by the dumps**

- 073t creates the scalars of a struct in the reverse order of first access, level by level. The model gives the real order for all forms tested.
- The frequency of the `memmove` block decides its place. With the hint it is retail's.
- The four values of `c` at the loop latch get r0 to r3 in the reverse order in which ira pushes them, and the number of remaining conflicts decides that order.

**Refuted**

- Putting `c` before `b` and the index of `c` before its coordinates is not enough for the copy registers (attempt 103).
- The names in the lists of 89 and 95 cannot be carried over to a form with other statements; the list has to be calculated again for each form.

**Left in attempt 105.** `sl` and `r8` exchanged at 0x5e6 and 0x5ea; registers and slots of the copies at 0xa40 to 0xa78, 0xb76 to 0xba4, 0xd64 to 0xd8e and 0xffa to 0x100e; slots 20, 24, 36 and 52 exchanged between 0xd9a and 0xfca and at 0x1182 and 0x1192; reload registers at 0x1012 and 0x10d2 to 0x10da; the block at 0x1200 to 0x1222; and the name of the clone at 0x12d4. No instruction is missing in total, the sizes are equal.

**Not reached.** The rule for reload's register turn at 0x1012 and for the exchanged slots. The search did not find a form that meets all conditions with its own list.

**Inferred statements in the saved form.** Retail does not show the element type `unsigned int` of `merged` and the cast of `merged[k]`, the arm `else { j = 0; }`, the struct `SCollisionQuad` with `d` and `id` in front of the corners c, b, a, the own variables `index` and `other`, the counter in both arms, or the four sides in front of the test of `quad.id`. `__builtin_expect(bytes != 0, 1)` in `copyTrivial` is inferred from the block order and from the same expression in `CStreamTextureManager.cpp`.

**Next step.** Start from attempt 105. Write the interference counts of `ord.py` as a condition on the source: the index of `c` needs strictly fewer remaining conflicts than Z, X and Y when the first of them is pushed. Compare attempts 101 and 104 first, because one cast changes the registers behind 0xa40 while the names stay equal, so their ira dumps isolate the cause.

### Scripts of round 55

`acc.py`

```python
"""acc.py dir : order in which 073t (or 033t) creates the scalars of each split struct, from the first accesses in the dump in front of the pass.
Model: lookup_element puts a new element at the FRONT of its parent's list of children; the walk of the instantiation goes along that list."""
import re,sys,os
def rd(d,f):
    p=d+'/x/'+f
    if not os.path.exists(p): p=d+'/u.cpp.'+f
    t=open(p).read()
    return [f for f in re.split(r'\n?;; Function ',t) if f.startswith('static void CCustomBatchGridSceneNode::CreateCollisionsList')][-1]
def stmts(t):
    k=None
    for l in t.split('\n'):
        m=re.search(r'# BLOCK (\d+)',l)
        if m: k=int(m[1]); continue
        if k is None or re.match(r'\s*#',l) or not l.strip(): continue
        yield k,l.strip()
class E:
    def __init__(s,n): s.n=n; s.ch=[]; s.first=None
    def get(s,n):
        for c in s.ch:
            if c.n==n: return c
        c=E(n); s.ch.insert(0,c); return c
def walk(e,pre=''):
    if not e.ch: return [pre+e.n]
    r=[]
    for c in e.ch: r+=walk(c,pre+e.n+'.')
    return r
def tree(d,before,vars,lhsfirst=True):
    T={v:E(v) for v in vars}; log=[]
    for k,s in stmts(rd(d,before)):
        m=re.match(r'(.*?) = (.*);$',s); parts=[m[1],m[2]] if m else [s]
        if not lhsfirst: parts=parts[::-1]
        for p in parts:
            for r in re.finditer(r'(?<![\w$.&>])([A-Za-z]\w*)((?:\.\w+|\[\d+\])+)(?!\w)',p):
                if r[1] not in T: continue
                e=T[r[1]]
                for q in re.findall(r'\.(\w+)|(\[\d+\])',r[2]):
                    n=len(e.ch); e=e.get(q[0] or q[1])
                if e.first is None: e.first=(k,s); log.append((k,s))
    return T,log
def real(d,f):
    t=rd(d,f); a=t.index('Initial instantiation'); out={};cur=None
    for l in t[a:].split('\n'):
        m=re.match(r'Initial instantiation for (\S+)',l)
        if m: cur=m[1]; out[cur]=[]; continue
        m=re.match(r'  (\S+) -> ',l)
        if m: out[cur].append(m[1])
        elif l and l[0]!=' ': break
    return out
if __name__=='__main__':
    for d in sys.argv[1:]:
        for f,b in (('073t.sra','072t.cplxlower'),('033t.esra','031t.forwprop1')):
            R=real(d,f); T,log=tree(d,b,[v for v in R])
            for v,x in R.items():
                w=[y for y in walk(T[v]) if y in x]
                ok=w==x
                print(d,f[:3],v,'OK' if ok else 'DIFF',len(x))
                if not ok: print('   real ',x); print('   model',walk(T[v]))
```

`ord.py` (`ira.txt` is the part of `178r.ira` for this function)

```python
"""ord.py dir: the four latch values of c in ira's search-loop region: number, conflicts, conflicts left when each is pushed"""
import re,sys
f=sys.argv[1]; t=open(f+'/ira.txt').read()
r=open(f+'/u.cpp.174r.asmcons').read()
nm=dict((int(b),a) for b,a in re.findall(r'\(reg[^ ]*:\w+ (\d+) \[ ([^\]]+) \]',r))
i=re.search(r'  Loop 3 \(parent 1, header (bb\d+)',t).start(); j=t.index('  Loop 2 (parent 1',i); seg=t[i:j]
con={int(a):set(int(x) for x in re.findall(r' a(\d+)\(',c)) for a,b,c in re.findall(r';; a(\d+)\(r(\d+),l3\) conflicts:(.*?)\n',t)}
R=dict((int(a),int(b)) for a,b in re.findall(r'a(\d+)\(r(\d+),l3\)',t))
P=[(int(a),x) for a,x in re.findall(r'Pushing a(\d+)\(r\d+,l3\)(.*)',seg)]
order=[a for a,x in P]
F=[a for a in range(510,514)]
first=min(order.index(a) for a in F)
for k in range(max(0,first-14),first+5):
    a,x=P[k]; done=set(order[:k])
    print(k,a,'r%d'%R[a],nm.get(R[a],''),x[:40],'| left', {b:len(con[b]-done) for b in F if b not in done},'conflicts with',[b for b in F if a in con[b]])
for b in F: print(b,nm[R[b]],'not in all:',[(x,nm.get(R[x],R[x]),order.index(x)) for x in con[b]-set.intersection(*[con[y] for y in F]) if x not in F])
```

## Round 56 (2026-12-26, r56-w1)

### Table of the differences of attempt 105, made before the first compile

| address | kind | first pass that differs | cause |
|---|---|---|---|
| 0x5e6, 0x5ea | `sl` and `r8` exchanged | 146r.gcse1 | A: order of the pseudos for `i + 1` and the index offset |
| 0xa40 to 0xa4c | registers of the four values of `c` | 178r.ira | B: names of 073t |
| 0xa52 to 0xa78 | copies behind the loop, Y of `c` has to join the header and X the latch | 129t, from the names of 073t | B |
| 0xb76 to 0xba4, 0xffa to 0x100e | order and registers of the copies | order of the PHIs, from 073t | B |
| 0xd62 to 0xd8e, 0x10d0 to 0x10da | copies, then reload registers | 129t and ira | B, the pair `sl`/`r8` A |
| 0xd9a, 0xdd4 to 0xdfa, 0xe64 to 0xfca | slots 8, 20, 24, 36, 52 | ira, sharing of slots | B: the wrong join of X and Y puts other values together |
| 0x1182, 0x1192 | slot 20 for 52 | ira, sharing of slots | open, it stays when B is solved |
| 0x1012, 0x1018, 0x1200 to 0x1222 | reload registers and order of the subtractions | reload | C: turn of the spill registers, open |
| 0x12d4 | name of the clone | none | stand-in function |

**Attempts 101 and 104.** The sentence in round 55 that the names of 073t stay equal is wrong. The cast adds one SSA statement and one assertion on `i` in 064t. That moves the released names, and the header, latch and exit names of X and Y of `c` change places (101: Y 1163/1166/1088, X 1110/1108/221; 104: Y 1166/1110/1089, X 1133/1135/221). In 101 Y of `c` joins the header behind the loop and X the latch, as in retail; in 104 and 105 it is the other way round. The one value with a latch pseudo of its own gets r3 from the outer region.

**Conflicts of the four values.** In 101, 102, 104 and 105 all four conflict with the same allocnos and have 14 left when the first is pushed, so the index of `c` never wins. Retail loads the index into r0 at 0xffa after the last use of Z of `d` in r0, so there the index does not overlap X, Y and Z of `d`. This needs the index of `c` to be created in 073t before the coordinates of `b`, and those before the coordinates of `c`. A struct that holds the index and the position of a corner side by side cannot give that order. A flat quad with plain indices can.

### Attempt 106, prediction written before the compile

Change against attempt 105: the quad is one flat struct, first `a`, then `id` (still set in the constructor), then the positions `c`, `d`, `b`, then the plain indices `ia`, `ib`, `ic`. This order is inferred from the names it gives and is not shown by retail.

- 073t creates the scalars in the order `ic`, `ib`, `b`, `d`, `c`, `id`. The list of released names is that of attempt 105 (9 names left over, four names for `d` and `id`, three for the others).
- Behind the search loop Y of `c` joins the header, and X, Z and the index join the latch. The registers at 0xa40 become r0 (index), r1 (Z), r2 (X) and r3 (Y), as in retail.
- The rows at 0xa40 to 0xa78, 0xb76 to 0xba4, 0xd64 to 0xd8e and 0xffa to 0x100e go, and with them the slots 20, 24, 36 and 52 and the reload registers behind them.
- 0x5e6 and 0x5ea stay. The name of the overflow clone (0x12d4) stays in the scratch unit.
- One comparison with X of `b` gets the wrong operand order, because its header name is above 966.

Result of attempt 106: 4844 bytes, 82 / 28 lines. The names and the registers at 0xa40 are as predicted, and the slots are right except at 0x1182 and 0x1192.

### Attempt 107, prediction written before the compile

Changes against attempt 106: the free corner has an own variable `other` again (position and index, as in attempt 88), the cast of `merged[k]` is gone, `id` is the first member of the quad, and the subtraction at the end works on a local copy of `id`. On the list of attempt 88, with three names for every scalar, the order `id`, `ic`, `ib`, `b`, `d`, `c` meets every condition of the model, including the one for the order of the copies at 0xb76.

- All comparisons with `b` right again, registers at 0xa40 and the copies at 0xb76 as in retail.
- The own `other` gives a few more insns in front of gcse1. With 1888 or more its table has 473 buckets, and `sl` and `r8` at 0x5e6 are right.
- 0xac is wrong, because the cast is gone.

Result of attempt 107: 4836 bytes, 142 / 39 lines. The table of gcse1 has 473 buckets and 0x5e6 and 0x5ea are right, so the cause of the exchange of `sl` and `r8` is confirmed: 0x5e6 needs at least 1888 insns in front of gcse1 (its table has a quarter of that number of buckets, made odd). The copies at 0xb76 are right too. The comparisons with X of `b` at 0xaea, 0xbf6 and 0xc26 are still wrong, because the local `id` has one assertion more than in attempt 88 and moves the list of names by one. The slots 32 and 36 are exchanged in the whole function, as in attempt 88.

### Attempt 108, prediction written before the compile

One change to attempt 107: the local `id` starts with 0xffff and gets `quad.id - firstVertex` when `quad.id` is set. That has one assertion, as in attempt 88, so the list should be that of attempt 88 and the three comparisons should be right. The exchange of the slots 32 and 36 is not predicted.

Result of attempt 108: 4832 bytes, 136 / 25 lines. All corner comparisons are right and 0x5e6 stays right. But the local copy of `id` lets the index of `d` share the slot of the index of `c` (sp+84), where retail has sp+16, so retail subtracts from the member itself. X of `c` joins the wrong side, because the list has other names than that of attempt 88. The slots 32 and 36 stay exchanged.

### Attempt 109, prediction written before the compile

Changes against attempt 107: no local copy of `id`; `quad.id` is set to 0xffff at the top of the search loop too (as in attempt 94), and `id` stands behind the positions. The scalars then have four names each and `id` five. On the list of attempt 88 the order `ic`, `ib`, `id`, `b`, `d`, `c` meets every condition of the model with these counts.

- Comparisons, registers at 0xa40 and copies at 0xb76 right, 0x5e6 right, 0xac wrong.
- Not predicted: the slots 32 and 36, and whether the two ends of `push_back` stay apart (they were merged in attempt 94, which costs 28 bytes).

Result of attempt 109: 4836 bytes, 155 / 31 lines. The scalars have three names each and not four, but the operand order of all corner comparisons and the registers at 0xa40 are right. The slots 32 and 36 are still exchanged. Both groups of spilled values have the weight 339 (in attempt 106 the group of X of `d` has 337 and X of `b` comes first, as in retail). The own `other` adds the two units: X of `d` and `other` together have 48 against 46. So an own position for the free corner contradicts the slots, and the free corner has to go to `quad.d` first, as in attempt 106.

### Attempt 110, prediction written before the compile

One change to attempt 106: `push_back` of the vertex indices is the ordinary one of the vector template and calls `_M_insert_overflow_aux(..., __false_type(), 1, true)`, which GCC has to clone. The stand-in function is gone. If the clone is made, the name at 0x12d4 is retail's (apart from the number). The rest should stay; the open question is whether the call adds insns in front of gcse1 (1885 now, 1888 needed for 0x5e6).

Result of attempt 110: 4844 bytes, 81 / 27 lines. GCC makes the clone, and only the name at 0x12d4 changes in this function. The number of insns stays 1885, so the stand-in is not the cause at 0x5e6. The general template changes `setLoaded`, `setReleased` and `SToDelete::in` in the same unit (0x48 for 0x50 bytes in `setLoaded`), and one compare of the clone has its operands exchanged. So the form is not saved; the stand-in can stay until the rest is exact.

### Summary of round 56

| attempt | size | raw bytes differ | differ outside relocations | lines full / masked | saved | change |
|---|---|---|---|---|---|---|
| 106 | 4844 | 2691 | 1483 | 82 / 28 | `-form106.patch` | attempt 105, flat quad `a, id, c, d, b, ia, ib, ic` |
| 107 | 4836 | 2797 | 1573 | 142 / 39 | no | attempt 106, own corner `other`, no cast, `id` first, local copy of `id` at the end |
| 108 | 4832 | 2775 | 1583 | 136 / 25 | no | attempt 107, the local copy starts with 0xffff |
| 109 | 4836 | 2795 | 1571 | 155 / 31 | no | attempt 107 without the local copy, `quad.id = 0xffff` in the search loop, `id` behind the positions |
| 110 | 4844 | 2691 | 1483 | 81 / 27 | no | attempt 106, ordinary `push_back` in place of the stand-in |

Five of six attempts of this visit are used, 110 in total. The sixth was left, because no form with a prediction for the open rows was found. All are scratch compiles with the limit 186. No linked run was made, because the table is not empty; `src` and `config` are unchanged. The byte counts of 106 are higher than those of 105 because the code between 0xa52 and 0xd62 is shifted.

**Supported by the dumps**

- 0x5e6: the number of buckets in gcse1 is the number of insns divided by four, made odd. Below 1888 insns there are 471 buckets, and the offset gets its pseudo before `i + 1`. With 1888 or more there are 473 and the order is retail's (attempts 95 and 107 to 109). Attempt 106 has 1885.
- The four registers at 0xa40 follow from the creation order in 073t, as in the condition above (106 to 109).
- The copies in the latch at 0xb76 stand in the order of the latch names. Retail needs the index of `c` below Z and Z below Y.
- Slots 32 and 36: the groups of spilled values are sorted by weight, then by pseudo number. In 106 X of `b` has 339 and X of `d` 337. With an own `other` both have 339, and the slots are exchanged in the whole function (107 to 109). This supports that the free corner goes to `quad.d` first.

**Left in attempt 106.** 0x5e6 and 0x5ea; copies and reload registers at 0xa52 to 0xa76, 0xb76 and 0xd64 to 0xd8e; the comparisons with X of `b` at 0xaea, 0xbea, 0xbf6 and 0xc26; reload registers at 0xff8 to 0x1018 and 0x10d8; the slot at 0x1182 and 0x1192; the block at 0x1200 to 0x1222; the name at 0x12d4.

**Inferred statements in attempt 106.** Those of attempt 105, except the corner struct. The member order `a, id, c, d, b, ia, ib, ic` is chosen for the names of 073t and is not natural, so it is probably not the original one.

**Next step.** Two conditions are open at once: three to six insns more in front of gcse1, and a header name below 966 for X of `b`, both without an own position for the free corner. On the list of attempt 106 no order of the groups meets all name conditions with four names for `d` and `id` and three for the others, so the list itself has to change. Look for a statement outside the search loop that adds insns which the allocator removes again, and calculate the list for it.

### Scripts of round 56

`hs.py` (buckets and new pseudos of gcse1)

```python
"""hs.py dirs: buckets of the expressions that gcse replaces, with the register numbers, and the pseudo each gets"""
import re,sys
for d in sys.argv[1:]:
    t=open(d+'/x/146r.gcse1').read()
    m=re.search(r'Expression hash table \((\d+) buckets, (\d+)',t); n=int(m[1])
    s=t[m.start():t.index('SET hash table',m.start())]
    E={int(a):(int(b),' '.join(c.split())) for a,b,c in re.findall(r'Index (\d+) \(hash value (\d+)\)\n(.*?)(?=\nIndex|\Z)',s,re.S)}
    print(d,'buckets',n,'max uid',max(int(x) for x in re.findall(r'\(insn[^ ]* (\d+) ',t)), 'cuids?')
    seen=set()
    for e,r in re.findall(r'\(expression (\d+)\) in bb \d+, reaching reg is (\d+)',t):
        if (e,r) in seen: continue
        seen.add((e,r)); print('  reg',r,'expr',e,'bucket',E[int(e)])
```

`a3.py` (emission order of the corner arm, conflicts and push order; uses `lists` and `ev` of `q1.py`, which stands only in the ignored folder `build/r56` of this worktree and reads the list of `names.py`)

```python
"""model of the four latch registers. w = creation order; names H,N"""
import contextlib,io,sys,itertools
with contextlib.redirect_stdout(io.StringIO()): from q1 import lists,ev,forms
SRC={'X':'dX','Y':'dY','Z':'dZ','i':'fi'}
def key(k): return 'i'
def emit(w,arm):
    # arm 'turn': c<-b, b<-src ; arm 'one': c<-src
    nodes=[v for v in w if v in ('ic','ib','cX','cY','cZ','bX','bY','bZ')]
    e={}
    for k in 'XYZi':
        c='ic' if k=='i' else 'c'+k; b='ib' if k=='i' else 'b'+k
        if arm=='turn': e[c]=b; e[b]=SRC[k]
        else: e[c]=SRC[k]
    vis=set(); st=[]
    def fw(v):
        vis.add(v)
        s=e.get(v)
        if s and s not in vis: fw(s)
        st.append(v)
    for v in nodes:
        if v in e and v not in vis: fw(v)
    return [(v,e[v]) for v in st[::-1] if v in e]
def push(w,H,N,R=('dX','dY')):
    con={k:set() for k in ('ic','cX','cY','cZ')}
    for arm in ('turn','one'):
        seq=emit(w,arm); live=set(SRC.values()); done=set()
        for d,s in seq:
            if s in live: live.discard(s)
            if d in con: done.add(d)
            for c in done: con[c]|=live
    con={k:v&set(R) for k,v in con.items()}
    # allocno order: ic lowest; X,Y,Z by pseudo: temporaries (latch joined later than header, i.e. higher root) low, newest lowest
    named={k:N[k]<H[k] for k in con}
    idx={'cX':1,'cY':2,'cZ':3}
    al={'ic':-1e9}
    for k in ('cX','cY','cZ'): al[k]=1000+idx[k] if named[k] else -N[k]
    left={k:len(v)+3 for k,v in con.items()}; order=[]
    L=dict(left)
    while L:
        k=min(L,key=lambda x:(L[x],-al[x])); order.append(k); del L[k]
        for q in L: L[q]-=1
    return order[::-1],{k:sorted(v) for k,v in con.items()}
if __name__=='__main__':
    for f,w,dn in (('../r55/f100','cZ cY cX ic bZ bY bX ib dZ dY dX id',4),('../r55/f101','dZ dY dX bZ bY bX ib cZ cY cX ic id',4),('../r55/f102','dZ dY dX ib bZ bY bX ic cZ cY cX id',4),('../r55/f105','dZ dY dX bZ bY bX ib cZ cY cX ic id',4)):
        L=lists(f)[13:]; w=w.split(); H={};N={};p=0
        for v in w:
            n=dn if v[0]=='d' or v=='id' else 3
            H[v]=L[p]; N[v]=L[p+(1 if n==3 else 2)]; p+=n
        print(f,ev(H,N),[a for a,b in emit(w,'turn')],push(w,H,N))
```

## Round 57 (2026-12-26, r57-w1)

### Calculated before the first compile

**The insn count in front of gcse1.** The hash of `reg + constant` is linear in the register number, so the order of the two expressions at 0x5e6 can be calculated: with `n` buckets, `i + 1` stands at `(8264 + reg(i)) mod n` and the index offset at `(8269 + reg(ivtmp)) mod n`.
With the register numbers of attempt 106 (370 and 213) retail's order comes with 473 to 479 buckets, that is 1888 to 1919 insns and not only up to 1895. It also comes with 471 buckets if the register of the offset is 208 or lower.
The formula gives the seen order in all 35 forms with dumps. `ic.py` counts the insns per block (145r): 106 has 1885, 107 to 109 have 1889. The four insns are three copies in the block of the unchanged corners (bb 139; the own position of `other` is copied to `d` there) and one conversion of `i` in the search in `merged` (bb 119; there is no cast in these forms).

| spelling | insns | seen in |
|---|---|---|
| own position for the free corner | +3 | 95, 107 to 109 (contradicts slots 32/36) |
| `merged[k] == i` without the cast | +1 | 101 against 104 (contradicts 0xac) |
| `d` with four names per scalar or three | 0 | 94 against 92 |
| flat struct against corner structs | 0 | 106 against 105 |
| ordinary `push_back` in place of the stand-in | 0 | 110 |

**Natural layouts.** Creation order of the scalars in 073t (members in the reverse order of first access; separate variables in the order of their declaration):

| layout | order | conditions |
|---|---|---|
| `triangle3d` or `corners[3]` with an index array, `d` beside it | c before b | fails: the four copy registers need b before c |
| positions in one struct, indices in another | d, c, b | fails for the same reason |
| triangle constructor that takes the corners | c before b | fails for the same reason |
| four separate positions `a, b, c, d`, plain indices | b, c (`d` and the indices are split in 033t) | registers and copies right; on the lists of 89, 93 and 95 only X of `b` fails |

So the only natural layout with b in front of c is that of separate locals in the order `a, b, c, d`.

### Attempt 111, prediction written before the compile

One change to attempt 106: no quad struct. The indices are four `unsigned short` locals and the positions four `vector3df` locals. The arm `j = 0` stays, so the predecessors of the join behind the search loop keep the order that attempt 84 lost.

- 073t creates only the scalars of `b` and `c`, in this order; the indices and `d` are split before. The registers at 0xa40 and the copies at 0xb76 are retail's.
- The comparisons with Y and Z of `b` and with `c` are right. X of `b` is not certain: the list has more virtual PHIs than any list with dumps, so its place is not calculated.
- 0xd80 is not certain for the same reason. The number of insns is open.

Result of attempt 111: 4804 bytes, 321 / 110 lines, 1885 insns. The scalars of `b` and `c` are created in the predicted order, but the comparisons with Z and X of `b` and 0xd80 are wrong, the ends of the two `push_back` are merged and the slots 32/36 are exchanged. So four plain locals are worse than the flat struct. Not saved.

### Attempt 112, prediction written before the compile

`c9.py` puts every order of the groups on the list of attempt 109 with its real counts (three names for every scalar). The order `id`, `ic`, `ib`, `b`, `d`, `c` meets every condition of the model: comparisons, registers at 0xa40 and the order of the copies at 0xb76. Attempt 109 has `ic`, `ib`, `id`, `b`, `d`, `c`, which fails only for the copies.

One change to attempt 109: no constructor of the quad; `quad.id = 0xffff` is a statement behind the three reads of the indices. Its first access is then the last one of the four indices, and `id` is created first.

- Header, latch and exit names: `id` 1133, `ic` 1124.., as listed by the script; the copies at 0xb76 become right, the comparisons and 0x5e6 stay as in 109.
- 0xac stays wrong (no cast). The slots 32 and 36 stay exchanged unless the weights change with the new coalescing.

Result of attempt 112: 4832 bytes, 137 / 33 lines. All names in the 073t dump are the calculated ones (`id` 1133, 1124, 1126; `ic` 1267, 233, 1339; `ib` 1338, 1337, 1336; the positions as in 109). The copies at 0xb76 are right by operand order, and 0x5e6 stays right. As predicted, 0xac is wrong and the slots 32 and 36 are exchanged through the whole function. The copies at 0xa52 to 0xa78 and 0xd5a to 0xd8e still use other reload registers and another order than retail. Not saved, because attempt 106 has fewer different lines.

### Summary of round 57

| attempt | size | raw bytes differ | differ outside relocations | lines full / masked | saved | change |
|---|---|---|---|---|---|---|
| 111 | 4804 | 3136 | 1869 | 321 / 110 | no | attempt 106, no quad struct, separate locals |
| 112 | 4832 | 2796 | 1586 | 137 / 33 | no | attempt 109, `quad.id = 0xffff` as a statement behind the three indices, no constructor |

Two of six attempts of this visit are used, 112 in total. The other four were left, because no further form meets the conditions by calculation. Both are scratch compiles with the limit 186. No linked run was made; `src` and `config` are unchanged. Attempt 106 stays the saved form.

**Supported by the dumps**

- 0x5e6 can be calculated from the number of insns and two register numbers. It needs 1888 to 1919 insns with the register numbers of 106.
- The name model predicts all names of a form when only the order of first access changes (112).
- The name conditions and 0x5e6 can be met together (112), but only with the own position of the free corner. That position gives the group of X of `d` the weight 339 in place of 337, the same as X of `b` (slot 9: 4+4+6+7+4+44+270; slot 10: 88+88+163). The tie goes to the lower pseudo number, which is in the group of `d` (r196 against r228), so the slots are exchanged. A change of the names does not remove this tie.

**Refuted or without a form**

- Four separate locals (111).
- The list of 106 with its nine zero stores of `p`, `q`, `r`: no order of the groups with `ic` and `ib` side by side meets all conditions with four names for `d`, three to five for `id` and three for the others, for shifts of the pool from -2 to 2 (`c12.py`). It would work with three such names in place of nine and three names for `id` (orders `ic ib b d id c` and `ic ib b id d c`). No natural spelling with that count is known.
- `d` as a local beside a struct with the other members: no order that meets the conditions on the real shifts of the lists of 94, 106 and 109 (`c11.py`). This is calculated only; the counts of leftover names were assumed as 2 to 8.
- The test of `quad.id` inside `if (index != 0xffff)`, or a `continue` for the other case, was not compiled. It would give the corners a fourth name, but round 34 found that the header frequency of retail needs both exits in every round.

**Left.** The table of round 56 is unchanged for attempt 106. The slot at 0x1182 and the block at 0x1200 to 0x1222 were not worked on, and the matched functions of the unit were not searched for habits of the author.

**Next step.** Find a form in which the free corner goes to `quad.d` first and six fewer released names (two vectors less in 064t) stand in front of the PHI names, with `id` at three names. Then add the three to six insns in front of gcse1.

### Scripts of round 57

`ic.py` (insns per block of a dump), `c9.py` (orders on the lists of 105 to 109 with nine leftover names) and `c12.py` (list of 106 with another number of leftover names). They use the scripts of the earlier rounds in the ignored folder `build/r57`.

`ic.py`

```python
"""ic.py passfile-suffix dirs: INSN_P insns per basic block (cfglayout order), aligned by normalised text"""
import re,sys,difflib
def blocks(d,p):
    t=open(d+'/u.cpp.'+p).read(); t=[x for x in re.split(r'\n?;; Function ',t) if x.startswith('static void CCustomBatchGridSceneNode::CreateCollisionsList')][-1]
    B=[];cur=None
    for x in re.split(r'\n(?=\((?:insn|jump_insn|call_insn|note|code_label|barrier)[ :/])',t):
        m=re.match(r'\((\w+)[^ ]* (\d+)',x)
        if not m: continue
        b=re.search(r'\[bb (\d+)\] NOTE_INSN_BASIC_BLOCK',x)
        if b: cur=int(b[1]); B.append((cur,[])); continue
        if m[1] in('insn','jump_insn','call_insn'):
            q=re.match(r'\(\w+[^ ]* \d+ \d+ \d+ (\d+) ([^\n]*?):?(\d+)? ?(\(.*)',x,re.S)
            s=re.sub(r'\s+',' ',x); s=re.sub(r'^\(\w+[^ ]* \d+ \d+ \d+ (\d+ )?','',s); s=re.sub(r'\(reg[^ ]*:(\w+) \d+( \[ ([^\]]*?)(\+\d+)? \])?\)',lambda k:'R'+k[1],s); s=re.sub(r'u\.cpp:\d+','',s);s=re.sub(r'\(nil\).*','',s)
            B[-1][1].append((m[1],s[:140],x))
    return B
if __name__=='__main__':
    p=sys.argv[1]; F={d:blocks(d,p) for d in sys.argv[2:]}
    for d,b in F.items(): print(d,len(b),'blocks',sum(len(x) for _,x in b),'insns')
    ds=sys.argv[2:]
    for o in ds[1:]:
        a,b=F[ds[0]],F[o]
        if len(a)==len(b):
            for (i,x),(j,y) in zip(a,b):
                if len(x)!=len(y): print(o,'bb',i,j,len(x),len(y),len(y)-len(x))
        else:
            sm=difflib.SequenceMatcher(None,[tuple(s[:40] for _,s,_ in x) for _,x in a],[tuple(s[:40] for _,s,_ in x) for _,x in b],autojunk=False)
            for op in sm.get_opcodes():
                if op[0]!='equal': print(o,op[0],[(i,len(x)) for i,x in a[op[1]:op[2]]],[(i,len(x)) for i,x in b[op[3]:op[4]]])
```

`c9.py`

```python
import contextlib,io,itertools
with contextlib.redirect_stdout(io.StringIO()):
    from b3 import *
    from b2 import mk,prep
def orders(ids): return [(' '.join(o),exp(list(o))) for o in itertools.permutations(ids) if o.index('b')<o.index('c') and o.index('ic')<o.index('b')]
O=orders(['ic','ib','b','c','d','id'])
from collections import defaultdict
R=defaultdict(set)
for d in ('../r56/f106','../r56/f109','../r56/f107','../r55/f105'):
    p=prep(d)
    for k in range(-3,5):
        h,Phi=mk(p,k)
        for s in (9,):
            LL=h+[1331+s-1-i for i in range(s)]+Phi+[1]*20
            for dn,idn,cn in ((4,4,3),(3,3,3),(4,3,3),(3,4,3),(4,5,3),(4,4,4),(4,5,4)):
                n=dict(d=dn,id=idn,b=cn,c=cn,ib=cn,ic=cn)
                for o,w in O:
                    if not ok3(LL,w,n) and not lat(LL,w,n): R[(dn,idn,cn,o)].add((d[-3:],k))
for x,v in sorted(R.items(),key=lambda z:-len(z[1]))[:50]: print(x,len(v),sorted(v))
```

`c12.py`

```python
"""c12.py: list of 106 with S from -12 to 15 zero-store names; ic ib adjacent, id anywhere; d 4 names, id 3..5, others 3"""
import contextlib,io,itertools
with contextlib.redirect_stdout(io.StringIO()):
    from b3 import *
    from b2 import mk,prep
from collections import defaultdict
R=defaultdict(set)
p=prep('../r56/f106')
for k in range(-2,3):
  h,Phi=mk(p,k)
  for s in range(-12,16):
    LL=h+([1331+s-1-i for i in range(s)] if s>0 else [])+Phi[max(0,-s):]+[1]*40
    for perm in itertools.permutations(['b','c','d']):
      for i in range(0,6):
        o=['ic','ib']+list(perm); o.insert(i,'id'); w=exp(o)
        for idn in (3,4,5):
            n=dict(d=4,id=idn,b=3,c=3,ib=3,ic=3)
            if not ok3(LL,w,n)+lat(LL,w,n): R[(s,' '.join(o),idn)].add(k)
for x,v in sorted(R.items()): print(*x,sorted(v))
```

## Round 58: attempts 113 to 117

The visit looked at the statements in place of the member order. Five of the six attempts were used, all as scratch compiles with the limit 186. `src` and `config` are unchanged, and no linked run was made.

### Leads

| lead | result |
|---|---|
| (a) the three arms as swaps | The listing cannot decide it. All moves of the arms are copies made when GCC leaves SSA form, so a hand-written exchange, `std::swap` and any side of the temporary give the same moves. A hand-written or early inlined swap has the data flow and the 1885 insns of attempt 106. A swap that is inlined late adds three dead stores for each temporary. With the four sides in memory no such count meets the conditions (calculated, not compiled). The arm at 0xd62 stores the free index and copies no corner, which supports the free corner going to `quad.d` directly. |
| (b) `index` and `quad.id` | Two variables, confirmed. A pair of triangles that is not convex goes on searching, and the join at 0xa48 tests the old index of `c` against 0xffff. The new part is a reset `quad.id = 0xffff` at the top of the search loop. It gives the index three names in place of four, see below. |
| (c) sides formed by the helper | The listing agrees with sides that are formed one by one (0xdac to 0xe2c). But more than 15 statements must stand at the join in front of the test, or vrp1 and dom1 thread it and the triangle branch moves (attempt 68). A helper that forms all sides itself is excluded for that reason. The model wants three vectors in memory besides `p`, `q` and `r`, not four. |
| (d) `center`, `ab` and the others | `normal` is cleared before the loop at sp+328, so it is declared outside the loop. The rest was not compiled. `center` passed by reference counts as one of the three vectors in the model. |
| (e) subtraction in the constructor call | Contradicted. Retail subtracts once at 0x1012 to 0x103c, before the test of `normal.Z`, while the two temporaries at sp+340 and sp+352 are separate. |

### The list of names

In 064t and 065t the dead PHIs of the variables in memory are released by variable, in the order of declaration, and inside a variable by block (87, 88, 138, 139 for a variable that lives in the search loop, 138 and 139 for one that does not). `n2.py` builds the list with this rule. It reproduces the lists of 106 and 113 except for fresh numbers, whose order alone matters, and one more name in block 88 of attempt 113.

The number of fresh names in front is the number of dead stores less 12. The dead stores that count are nine for the constructors of `p`, `q` and `r` and three for every vector passed by reference. If `p`, `q` and `r` are members of one variable, that variable has one dead PHI for each block in place of three.

With one variable for the triangle, three more vectors in memory, four names for `d` and three for `id`, the model has solutions that hold for nearly every shift of the pool. This was the reason for 114 to 116, and attempts 114 to 116 confirm it.

### Attempts

| attempt | change | size | lines | result |
|---|---|---|---|---|
| 113 | 106 with `center` by reference (a helper for the plane test) and one side by reference | 4844 | 108 / 24 | Predicted three fresh names, found. The order of the members of 106 fails on this list as calculated. The masked count is the lowest so far, but registers and slots are worse. |
| 114 | 106 with the triangle as one variable, three sides by reference, `quad.id` reset in the loop, members `a c d b ia ib ic id` | 4840 | 108 / 33 | Retail size. Predicted: `id` is created first. Found: `id` is created after `ic` and `ib`, so four comparisons with `b` are wrong. On the real list `n5.py` gives only two orders: `ic ib b id d c` and `ic ib b d id c`. |
| 115 | 114 with the members `a c d id b ia ib ic` | 4840 | 85 / 31 | All corner comparisons and the copies at 0xb76 are right, as predicted. The index of `d` shares slot 44 behind the loop, retail has 16. |
| 116 | 114 with the members `a c id d b ia ib ic` | 4840 | 83 / 35 | As 115, and the index of `d` has slot 16, as predicted. |
| 117 | 116 with the members `a b c d ia ib ic id`, and `p`, `q`, `r` as locals that a constructor copies into the triangle | 4880 | 515 / 173 | Prediction wrong. The idea was a list without the nine zero stores, for which the plain order of the members meets every condition. But `transformVect` is inlined late, so `p`, `q` and `r` keep their nine zero stores and there are still six fresh names. The start of `merged` is also split into two variables (0x438), which adds two blocks and five insns. |

`-form116.patch` holds attempt 116 (the comments differ from the compiled file, the code does not). It is a form for study. The fourth side goes to the helper as three numbers only because the model wants three vectors, and the member order is fitted to the list. Neither is evidence of the original source.

### Left in attempt 116

| place | cause |
|---|---|
| 0x5e6, 0x5ea, 0x10d8, 0x10da | `sl` and `r8`. gcse1 needs 1888 to 1919 insns in front, 116 has 1885. The copies from the slots 212 and 216 at 0xa54 and 0xd6a are exchanged for the same reason. |
| 0xa52 to 0xa76, 0xd62 to 0xd8e, 0xff8 to 0x1018 | order of the copies on the loop exits, see the next part, and the turn of reload's registers behind it |
| 0xe66, 0xeaa, 0xfc0, 0xfca | slots 20 and 36 exchanged, two values of the thin-quad loop with the same frequency. Right in 106. The numbers of their pseudos have the other order. |
| 0x1182, 0x1192 | slot 20 in place of 52, as before |
| 0x1200 to 0x1222 | the same insns with reload registers that start at another place of the turn |
| 0x12d4 | name of the stand-in for the clone |

### New condition: the order behind the loop

The order of the exit copies follows from the partitions of the pass that leaves SSA form (129t, with `-fdump-tree-optimized-details`). The partition with the lowest name of a variable keeps the variable, and every other one gets a temporary. The temporaries get their pseudos in the reverse order of their creation, and ira emits the moves at the loop border by pseudo number.

- Retail stores slot 28 (Z of `c`), then 4 (index of `c`), then 8 (X of `c`), then 24. Read back through that rule, Z behind the loop is a temporary too, and the partitions stand in the order X, index, Z. In 116 the order is index, X, and Z behind the loop keeps the variable (its latch name is 349, below the 954 of the value in front of the loop).
- So the names of the last join of the search loop need X of `c` below the index of `c` below Z of `c`, Z above its first name, and X above its first name.
- With the reset, dom1 (075t) hands out these names, in 116 `ib` 917, `ic` 943, X 953, Z 349, Y 350. Without it vrp2 (116t) does, in 106 `ib` 1523, Z 363, `ic` 357, Y 1483, X 1498. Neither meets the condition. This reading of retail is an inference from the scheduled code and was not tested by a compile.
- At 0xa5a retail loads the slots 20, 44 and 84 in that order, so the index of `d` is copied after the corner `d`, as in 115 and not as in 116. Slot 16 is right only in 116. Both can be right together only when the values behind the loop share slots in another way, so the condition above comes first.

### Next step

1. Add the names of the last join (dom1 or vrp2) to the model as a condition. `dm.py` in the build folder lists what the two passes hand out. Its sources are the names released in front of 073t that are left over, so the total number of released names decides.
2. Find which three vectors are in memory in a natural form, for example `center` and two more. The model does not say which.
3. Then look for three to 34 more insns in front of gcse1.

### Scripts

`m5.py` needs the scripts of the earlier rounds. `m7.py` adds `allo`, the list of all orders that begin with `ic` and `ib`, with `id` at any place. `m9.py` adds these two:

```python
ALL=allo+[['id','ic','ib']+list(q) for q in itertools.permutations('bcd')]
def fails(LL,oo,dn,idn,cn):
    w=exp(oo); n=dict(d=dn,id=idn,b=cn,c=cn,ib=cn,ic=cn); H,M=names(LL,w,n); e=ev(H,M)
    if regs2(w,H,M)!={'ic':0,'cZ':1,'cX':2,'cY':3}: e.append('ira')
    if not M['ic']<M['cZ']<M['cY']: e.append('copies')
    return e
```

`m5.py`

```python
"""m5.py: as m2 with d.Z still uncoloured when the four latch values are pushed (ira2); natural member orders only"""
import contextlib,io,itertools
with contextlib.redirect_stdout(io.StringIO()):
    from m2 import *
from a3 import push
def regs2(w,H,N):
    order,con=push(w,H,N,('dX','dY','dZ'))
    pref=[k for k in ('cX','cY','cZ') if N[k]>H[k]]; free=[3,2,1,0]; r={}
    if len(pref)==1: r[pref[0]]=3; free.remove(3)
    for k in order:
        if k not in r: r[k]=free.pop(0)
    return r
def names(LL,w,n):
    H={};M={};q=0
    for v in w:
        k=n[v] if v in n else n[v[0]]
        H[v]=LL[q]; M[v]=LL[q+(1 if k==3 else 2)]; q+=k
    return H,M
R=defaultdict(set); B=defaultdict(list)
nat=[]
for i in range(0,6):
    for ix in (['ic','ib'],):
      for pre in (['d','c','b'],['c','b','d'],['c','d','b']):
        for front in (1,0):
            o_=(ix+pre) if front else (pre+ix)
            o_=list(o_); o_.insert(i,'id'); nat.append(o_)
def scan(tag,h,Phi,srange):
    for s in srange:
        LL=h+([1331+s-1-i for i in range(s)] if s>0 else [])+Phi[max(0,-s):]+[1]*40
        for oo in nat:
            w=exp(oo)
            for idn in (3,4,5):
              for dn in (3,4):
                for cn in (3,4):
                  n=dict(d=dn,id=idn,b=cn,c=cn,ib=cn,ic=cn); H,M=names(LL,w,n)
                  e=ev(H,M)
                  if regs2(w,H,M)!={'ic':0,'cZ':1,'cX':2,'cY':3}: e.append('ira')
                  if not M['ic']<M['cZ']<M['cY']: e.append('copies')
                  B[(len(e),)].append((tag,s,' '.join(oo),dn,idn,cn,tuple(e)))
for k in range(-3,4):
  h,Phi=mk(p,k)
  for sides in (0,1):
    base=[b for b in zip(nm,Phi) if sides or not b[0][0].startswith('side')]
    for t in range(0,4):
      out=[]
      for x,v in base:
          if x[0]=='r': out+=[1290+j for j in range(t)]
          out.append(v)
      scan((sides,t,k),h,out,range(-4,20))
for z in sorted(B)[:2]:
    C=defaultdict(set)
    for tag,s,oo,dn,idn,cn,e in B[z]: C[(tag[0],tag[1],s,oo,dn,idn,cn,e)].add(tag[2])
    print(z,len(C))
    for x,v in sorted(C.items(),key=lambda q:(-len(q[1]),q[0]))[:60]: print('  ',x,sorted(v))
```

`n2.py`

```python
"""n2.py: the dead PHIs get names by variable (order of declaration), then by block; checked on 106 and 113"""
import contextlib,io,sys,itertools
with contextlib.redirect_stdout(io.StringIO()):
    from m9 import *
def phis(vs,base):
    """vs: (name, defined in the j loop) in order of declaration -> run139, run138, run88, run87"""
    n=base; R={139:[],138:[],88:[],87:[]}
    for v,inner in vs:
        for b in ((87,88,138,139) if inner else (138,139)):
            R[b].append(n); n+=1
    return {b:x[::-1] for b,x in R.items()}
CEN=[('center',0)]; PQR=[('p',1),('q',1),('r',1)]; TRI=[('t',1)]
def S(n): return [('s%d'%i,0) for i in range(n)]
POOL={'106':('../r56/f106',18,1237-0),'113':('f113',18,1234)}
cache={}
def L_(pool,k,vs,s):
    d,npre,base=POOL[pool]
    if (pool,k) not in cache:
        if d not in cache: cache[d]=prep(d)
        cache[(pool,k)]=mk(cache[d],k)
    h,Phi=cache[(pool,k)]
    r=phis(vs,base); pre=Phi[:npre+1]
    three=[1164,1080,1109,1110] if pool=='106' else [1158,1083,1109,1110]
    tail=[3,634,627,620,613,2]
    P=pre+r[139]+r[138]+three+r[88]+r[87]+tail
    return h+([1331+s-1-i for i in range(s)] if s>0 else [])+P[max(0,-s):]+[1]*40
if __name__=='__main__':
    a=L_('106',0,PQR+S(4),9); b=lists('../r56/f106')[13:]
    print(a[:55]); print(b[:55])
    a=L_('113',0,CEN+PQR+S(1),3); b=lists('f113')[13:]
    print(a[:50]); print(b[:50])
    print(fails(b,['ic','ib','b','d','c','id'],4,4,3))
```

`n5.py`

```python
"""n5.py: orders, counts and small shifts on the real list of a form"""
import contextlib,io,sys
with contextlib.redirect_stdout(io.StringIO()):
    from n2 import *
d=sys.argv[1]; s0=int(sys.argv[2])
b=lists(d)[13:]; print(b[:60]); q=prep(d); print('n',q[4]); print('F',q[0+1])
real=mk(q,0); print('mk0',real[0],real[1][:30])
R=defaultdict(set)
npre=b.index(max(x for x in b[:5+s0+18][5+s0:] ) ) if 0 else None
for k in range(-6,7):
    h,Phi=mk(q,k)
    for s in range(max(0,s0-6),s0+7,3):
        LL=h+[1331+s-1-i for i in range(s)]+Phi
        for oo in ALL:
            for dn,idn,cn in ((4,4,3),(4,3,3),(3,3,3),(3,4,3),(4,4,4),(4,5,4),(4,3,4)):
                try: e=fails(LL,oo,dn,idn,cn)
                except Exception: continue
                if not e: R[(s,' '.join(oo),dn,idn,cn)].add(k)
for x,v in sorted(R.items(),key=lambda z:-len(z[1]))[:40]: print(*x,sorted(v))
for oo in ('ic ib id b d c','id ic ib b d c','ic ib b d id c','ic ib b d c id'):
    for idn in (3,4): print(oo,idn,fails(b,oo.split(),4,idn,3))
```

## Round 59 (2026-12-26, r59-w1)

### Review of the source of attempt 106 against retail's whole listing, made before the first compile

Read as a reviewer: what did the author most likely write at each place. Relatives used: `CreateCollisions(void*)` at 0x2d3..., matched in this unit (src line 2289), `PhysicAttributes::AddCollisionForTri` (matched) and the reader of `SCollisionVertexIndex` in GS3DStuff.cpp (matched). West Coast Hustle has no counterpart (searched for CreateCollisionsList, SCollisionVertexIndex, createCollision, CollisionVertex in its `src`).

| place in the source of 106 | natural or steered | what the relatives and retail say |
|---|---|---|
| `SCollisionVertexIndex(ia, ib, ic, id, up)` as a temporary | steered: the five-argument constructor is an invention | GS3DStuff.cpp (matched) has the default constructor that clears the four indices and the flag, and a local `SCollisionVertexIndex index;` that is filled and passed to `push_back`. Retail has two stack objects (sp+340, sp+352), one per arm, with all five members stored in each arm. So: one local per arm, default constructed, members assigned. This also makes the counter in both arms natural (the arm was copied). |
| `MappedIndices`, `MappedPositions` | steered | The sibling `CreateCollisions(void*)` has raw pointers, `map() + offset`, and `if (vertices) ...->unmap(); if (indices) ...->unmap();` at the end. Retail's end of this function has the same two tests of the data pointers (sp+56, sp+76). But the list `merged` is freed in front of them, which explicit statements at the end of the function do not give unless `merged` lives in an inner scope. Not changed in this visit: too large a change of the base. |
| `SCollisionQuad` with the members `a, id, c, d, b, ia, ib, ic` | steered | The sibling has four plain locals `a`, `b`, `c` and `vector3df d(0.0f, 0.0f, 0.0f)`. Attempt 111 (plain locals on the base of 106) is far worse, so the base has other fitted parts that depend on the struct. |
| `else { j = 0; }`, `int j;` in front of the test | steered | Retail's flow is also that of `for (int j = i + 1; ...) { ...; if (id != 0xffff) { merged.push_back(j); break; } }`: both break paths reach the `push_back` at 0xd80, the other two paths never do, and `j` (sp+120) is read only there. Attempts 7 and 13 had this in round 30 and 33 on other bases. |
| the four sides in front of the test of `quad.id`, `isThinQuad` | steered | Nothing in the relatives. Retail clears and fills `sides` behind the `push_back`. |
| `static_cast<int>(merged[k]) == i` with a list of `unsigned int` | steered | Retail compares `i` with the element (0xac), which is the order of a list of `int` without a cast. |
| `__builtin_expect` in `copyTrivial` | established by CStreamTextureManager.cpp | kept |
| `quad.d = q` in the arms and `other = quad.d` | steered by the slots 32/36 | Natural: an own `other`, copied to `d` in the arm of `wb`. Attempts 107 to 109 and 112 have it; it ties the weights of two slot groups (339 and 339). |

What the open rows are, read from the dumps of 106 and 112 (no compile):

- 0x5e6 is one bit: the order of two buckets, `(8264 + reg(i)) mod n` against `(8269 + reg(ivtmp)) mod n`. It does not show that insns are missing; another source has other register numbers.
- 0x1182: the spilled numerator of the first triangle angle (pseudo 852 in 106, frequency 2) joins the first slot group, in the order of the frequencies, that it does not overlap. In 106 that is the group of Y of `c` (pseudo 224, 182; sp+20). Retail has it in the group of the byte count of `merged` (pseudo 351, 179; sp+52). So retail has the group of the byte count in front of the group of Y of `c` (179 against 182 in 106), or a value in the group of sp+20 that lives in the triangle branch.
- The loop-exit blocks hold copies that are dead on that path and are deleted later (bb 138 of 106: X, Y and Z of `c` on the exit where the loop runs out). Such copies count as insns in front of gcse1.
- 0x1012 and 0x1200: reload hands out its registers in turn along the insn chain, so these two follow from the copies in front of them.

### Attempt 118, prediction written before the compile

One change to attempt 106: no five-argument constructor. Each arm declares `SCollisionVertexIndex vertexIndex;` (default constructor as in GS3DStuff.cpp), assigns the four indices and the flag, and passes it to `push_back`.

- The ten zero stores are dead. The tree dse pass walks the chain of single stores and should remove all of them, so the number of insns in front of gcse1 stays 1885 and 0x5e6 stays wrong. If some survive to RTL (removed by 158r.dse1), the count is 1890 to 1895 and 0x5e6 becomes right.
- The stores add virtual names that are released after 073t, so the names that vrp2 hands out at the last join of the search loop move. Direction not calculated.
- The order of the five stores in each arm stays (0, 2, 4, 6, 8 in the first arm; 6 first in the second).

Result of attempt 118: 4844 bytes, 112 / 46 lines, 1885 insns. Refuted. The two locals are in separate block scopes, so GCC gives them one stack slot (sp+276): the frame is 356 bytes in place of 380 and every slot above moves. Retail's two objects at sp+340 and sp+352 are therefore temporaries of the full expression (or two locals of one scope), and a constructor with arguments, or a function that returns the object, exists. The zero stores are removed at tree level as predicted (1885 insns, 471 buckets). The copies at the loop exits did not change. Not saved.

### Read from the dumps between the attempts (no compile)

- The copies at the loop exits of 106 in front of gcse1 (145r): where the loop runs out (bb 138) X, Y, the index and Z of `c`; in the arm of `wb` (bb 139) `id`, X, Z and the index; in the arm of `wa` (bb 69) `id`, X, Y of `d`, Y of `c`, Z of `d`. Pseudos behind the loop: X 190 (temporary), index 211 (temporary), Z 225 (the variable). ira emits the three stores at the border in this order, and retail has Z, index, X.
- In retail the order of these stores is also the order in which sched2 frees r1, r0 and r2 for the loads of sp+216, sp+212 and sp+44 that follow, so the order of the copies and the pair `sl`/`r8` are not independent rows.
- 0x5e6 has a second solution besides 3 to 34 more insns: with 471 buckets the order is retail's when the out-of-SSA pass makes 5 to 156 fewer temporaries (the pseudos of `i` and of the offset both move down). 106 has 24 temporaries in front of the offset (189 to 212), among them six for `d` and four for `middle`.
- The names that vrp2 hands out in the join of the loop exits (bb 73) changed in attempt 118 (Z 944, index 353, Y 370 in place of 363, 357, 1483) and the copies did not change. So these names alone do not decide the order of the copies.

### Attempt 119, prediction written before the compile

One change to attempt 106: `merged.push_back(j)` stands in the search loop, `if (quad.id != 0xffff) { merged.push_back(j); break; }`, and `j` is declared in the `for`. The arm `else { j = 0; }` and `int j;` in front of the test are gone. The four sides and the test of `quad.id` behind the loop stay, without the `push_back`.

- Retail's flow allows it: both break paths reach the `push_back` at 0xd80, no other path does, and sp+120 is read only there. After vrp2 the flow should be that of 106.
- The profile is estimated before the join is threaded, so the `push_back` and the growth of `merged` get the frequency of the break edge in place of that of the test behind the loop. This changes the weight of the byte count of `merged` (pseudo 351) against Y of `c`, which decides 0x1182, and may move the growth block (round 50 saw that with another frequency).
- One insn less in front of gcse1 at most (no copy of `j`), so 0x5e6 is expected to stay wrong. Round 33 (attempt 13, another base) found that vrp2 did not thread the join with the `push_back` in the loop; if that repeats, the size grows.

Result of attempt 119: 4896 bytes, 1144 / 589 lines. Refuted on this base, as round 33 found on another: with the `push_back` in the loop the join behind the loop is not threaded the same way and the block order is lost. `merged.push_back(j)` stays behind the loop, so `j` has to be declared in front of the test `i < count - 1`. Not saved.

### Attempt 120, prediction written before the compile

One change to attempt 106: `int j = 0;` in front of the test `i < count - 1`, and no `else { j = 0; }`. This is the natural spelling of the same values (`merged.push_back(j)` behind the loop needs `j` declared there, see attempt 119).

- Prediction: the object is identical to that of attempt 106, as attempts 39 and 40 were identical in round 40 (4844 bytes, 82 / 28 lines). The constant reaches the join as a PHI argument in both spellings; only an empty forwarder block differs, and it is removed before the order of the predecessors is fixed.
- If it is identical, the else arm leaves the list of inferred statements.

Result of attempt 120: 4866 bytes, 389 / 345 lines. Prediction wrong. On this base the else arm is needed: without it the join behind the search loop gets its predecessors in another order (the cause that round 53 found for attempt 84), and the block order changes. `else { j = 0; }` stays an inferred statement. Not saved.

### Summary of round 59

| attempt | size | raw bytes differ | differ outside relocations | lines full / masked | saved | change |
|---|---|---|---|---|---|---|
| 118 | 4844 | 2697 | 1489 | 112 / 46 | no | attempt 106, a default constructed local `SCollisionVertexIndex` in each arm in place of the temporary |
| 119 | 4896 | 4238 | 2892 | 1144 / 589 | no | attempt 106, `merged.push_back(j); break;` in the search loop, `j` declared in the `for`, no else arm |
| 120 | 4866 | 3677 | 2394 | 389 / 345 | no | attempt 106, `int j = 0;` in place of `else { j = 0; }` |

Three of six attempts of this visit are used, 120 in total. The other three were left: no further form has a calculated prediction for an open row. All are scratch compiles with the limit 186 in `build/r59`. No linked run was made; `src` and `config` are unchanged, and attempts 106 and 116 stay the saved forms.

**Supported by the dumps and compiles of this visit**

- Retail's two `SCollisionVertexIndex` objects are temporaries of a full expression, not block locals: block locals share one slot and shrink the frame by 24 bytes (118). The constructor with arguments stays, although GS3DStuff.cpp only proves the default constructor.
- `merged.push_back(j)` behind the loop and the else arm `j = 0` are both needed on this base (119, 120). Only the else arm is inferred; no natural spelling with the same predecessor order was found.
- 0x5e6 is the order of two hash buckets and has two solutions: 1888 to 1919 insns in front of gcse1, or 5 to 156 fewer out-of-SSA temporaries with the 1885 insns of 106. Calculated, not compiled: plain new variables for the four relative indices in place of `quad.ia -= firstVertex` remove four temporaries (ia.1437, ib.1449, ic.1450, id.1463), which puts the offset in bucket 0 and is one short.
- 0x1182: the order of two slot groups by frequency, the byte count of `merged` (179) against Y of `c` (182), see the review above. Three points decide it.
- In the arm of `wb` (0xd62) the order of the copies `id`, X, Z, index is retail's in 106. The difference there is only that retail's reload keeps `r9` in r2 for both stores (sp+24 and sp+8), which needs the copy of X directly behind the store to sp+24 in the insn chain.
- In the arm of `wa` (0xa52) retail stores Z, index, X at the border. With ira's order by pseudo number this needs the pseudo of Z behind the loop below that of the index below that of X: Z behind the loop a temporary made late, X behind the loop the variable itself or an early temporary. 106 has X 190, index 211, Z 225 (the variable).

**Refuted**: a local object per arm (118), the `push_back` in the loop (119), `int j = 0;` without the else arm (120).

**Next step**

1. Take the two conditions of the last point into the model of the names: the partition of X behind the loop (with the new value and the latch) needs a name below the first name of X in front of the loop, and that of Z needs all names above the first name of Z and above the lowest of the index.
2. Look for five temporaries less, not for three insns more: the four relative indices as own variables are four; one more is `temp.1458` (the truncated `firstVertex` of the triangle branch) or one of the four of `middle`.
3. The relatives suggest raw mapped pointers with `if (vertices) ...unmap();` at the end, as in `CreateCollisions(void*)`. That needs `merged` in an inner scope and three reference or pointer variables for the three indices of the other triangle (retail keeps three addresses, sp+148 to sp+156). Not tried; it rebuilds the base.

## Round 60 (2026-12-26, r60-w1): the style of the matched reader `CreateCollisions(void*)`

Attempt 106 was rebuilt unchanged with dumps in `build/r60/f106` (4844 bytes, 82 / 28 lines, 1885 insns in front of gcse1, 471 buckets, `i` in pseudo 370 and the index offset in 213; no attempt). The three hypotheses of this visit are taken apart, each as one change to attempt 106 first.

### Attempt 121, prediction written before the compile

Hypothesis (b). One change to attempt 106: `merged` is a list of `int`, the search is `for (int k = 0; static_cast<unsigned int>(k) < merged.size(); ++k) if (merged[k] == i)`, without the cast of the element.

- Insns in front of gcse1: 1885, as in 106. The cast of the element leaves no insn in 106, and the conversion of `k` leaves none either (both SImode). So 471 buckets, and 0x5e6 stays wrong unless the pseudos of `i` and of the offset move (not calculated: `int k` may add one out-of-SSA temporary in the copied header).
- 0xac keeps retail's operand order (`i` against the element), now without the cast.
- `push_back(j)` takes the address of `j` itself, so `j` is not an SSA name in 025t and gets its names in 032t. Round 52 found that this moves the PHI names of `finish` and `end_of_storage` in the header of the outer loop; 0xd80 is at risk. The names of 073t are not calculated for that reason.

Result of attempt 121: 4866 bytes, 425 / 345 lines, 1884 insns (one copy less in the last block), 471 buckets, pseudos 370 and 213 unchanged. Refuted on this base. The first 0x520 bytes are retail's, 0xac included, but the triangle branch stands in line at 0x520 as in attempt 120 (the byte counts are those of 120 within one byte: 3676 raw, 2393 outside relocations). So the address of `j` taken by `push_back(const int&)` has the same effect as `int j = 0;` without the else arm: the join behind the search loop gets its predecessors in the other order. A list of `int` needs a form in which `j` is not the argument of `push_back` by reference, or in which the join does not depend on `j`. Not saved.

### Attempt 122, prediction written before the compile

Hypothesis (a). One change to attempt 106: no quad struct. `vector3df a; vector3df b; vector3df c; vector3df d(0.0f, 0.0f, 0.0f);` as in the reader, and the four indices as a local array `unsigned short ids[4]` with `ids[3] = 0xffff` behind the three reads. Against attempt 111 the differences are the array (111 had four plain `unsigned short`) and the float zeros of `d`.

- 1885 insns in front of gcse1, as in 106 and 111; 0x5e6 stays wrong.
- 033t splits `d` and the array; the elements of the array are no SSA names in 025t, so they take released names in 033t (111: none). 073t creates only `b` and `c`, in this order, as in 111.
- By analogy with 111 the block order holds, but the two ends of `push_back` are merged and the slots 32 and 36 exchanged, unless the names taken by the array in 033t move the list far enough. Not calculated: the list of 033t is not in the model.

Result of attempt 122: 4868 bytes, 698 / 261 lines, frame 380. Refuted, and worse than attempt 111 (321 / 110). 033t splits `d` and the array (`ids$3`, `ids$2`, `ids$1`, `ids$0`, in this order) and 073t creates `b` and `c`, as predicted. The insn count was predicted wrong: 1888 insns in 142 blocks (473 buckets; `i` in pseudo 366, the offset in 210, which gives the buckets 116 and 438, retail's order at 0x5e6). But the code differs from 0xe2 on (load order of the first transform), and the block order behind the size tests is lost at 0x42c. So plain locals with an index array do not fit the rest of the base. Not saved.

### Attempt 123, prediction written before the compile

Hypothesis (c), first step: the spelling of the reader, nothing else changed against attempt 106. `primitives`, `indices` (`const unsigned short*`, `map() + indexOffset`), `streams`, `positions = streams->getPositionStream()` and `vertices` (`map() + positions->offset`) are plain locals; `merged` and the loop stand in an inner block; `if (vertices) streams->getPositionStream()->buffer->unmap(); if (indices) primitives->indexBuffer->unmap();` stand at the end. Every read is written out: `indices[i * 3]`, `*reinterpret_cast<const vector3df*>(vertices + index * positions->stride)`.

- The end keeps retail's order: free `merged`, test and unmap the vertices, test and unmap the indices. The start (0x0 to 0x74) stays retail's, because the helper objects are split in 033t into the same five values.
- The addresses of the index reads now have pointer type and not reference type. `simple_iv` accepts pointer type, so ivopts can take `indices + 6 * j` as an induction variable. Then the three integer offsets of the search loop (sp+124 to sp+132) and the three saved addresses (sp+148 to sp+156) become one or three pointers, and the offset of the outer loop (sp+36) becomes a pointer too. This is what section 1 reports for attempt 1. If it happens, the frame is smaller than 380 and the table of differences is a new one; the form is then judged by the block order and the calls.
- The names: `indices$data`, `positions$data`, `positions$stream` and `positions$streams` are SSA names from 025t on and release nothing in 033t, so the lists of 064t and 073t move. Not calculated. The insn count in front of gcse1 falls if the offsets merge (fewer additions in the preheader of the search loop, 0x5b8 to 0x5e0).

Result of attempt 123: 4772 bytes, frame 364, 714 / 144 lines, 1879 insns in 140 blocks (469 buckets). The prediction held. ivopts makes the index addresses pointer induction variables: `ldrh r1, [r1, #0]` at 0xbe where retail has `ldrh r1, [r1, r2]` and `adds r3, r0, r2`, one pointer with `#0`, `#2`, `#4` in the search loop, no offsets at sp+124 to sp+132 and no saved addresses at sp+148 to sp+156. The start, the end (free `merged`, unmap vertices, unmap indices), the block order and the calls are retail's up to 0x1000; behind that the two ends of `push_back` are merged (one `memcpy` tail, 68 bytes short). So the plain spelling `indices[j * 3]` on a raw pointer is refuted by retail's own code: retail adds the base and an integer offset for each index and keeps the three addresses, which GCC 4.4 does only when the address has reference type. The raw pointers, the inner block and the explicit unmap themselves cost nothing. Not saved.

### Attempt 124, prediction written before the compile

Hypothesis (c), second step. Attempt 123 with the six index reads through reference locals, the spelling of `const SCollisionVertexIndex& triangle = ...` in the reader: `const unsigned short& ia = indices[i * 3];` (and `ib`, `ic`) in front of the quad, `const unsigned short& ja = indices[j * 3];` (and `jb`, `jc`) at the top of the search loop. The free index is read as `index = jb;`, which is a second load through the saved address, as retail has at 0x8fa, 0xbb4 and 0xce4.

- After the early inliner the statements are those of attempt 106 (an address of reference type, then the load), so the three offsets, the saved addresses, the frame of 380 bytes and the two ends of `push_back` come back. Expected size 4844 or 4840.
- 1885 insns in front of gcse1, as in 106. The helper objects of 106 release their names in 033t and the plain locals do not, and the six references are named variables and no temporaries, so the names of 064t and 073t and the numbers of the pseudos move. Direction not calculated; the rows of 0x5e6, 0xa52 and 0xd62 can go either way.

Result of attempt 124: 4840 bytes (retail's size), frame 372, 540 / 120 lines, 1888 insns in 140 blocks, 473 buckets, `i` in pseudo 358 and the offset in 214 (buckets 108 and 442, retail's order at 0x5e6). The prediction that the statements are those of 106 was wrong in two places, both visible in 108t:

- The front end folds `indices[j * 3 + 2]` to `indices + (offset + 4)` of the read in front, so ivopts keeps two offsets in the search loop and adds 4 for the third (`ja = indices + ivtmp.1422; jb = indices + ivtmp.1424; D = ivtmp.1422 + 4`). Attempt 106 has `index.29 = (unsigned int) index; D = index.29 * 2; address = data + D` three times, because `operator[](int index)` scales its own parameter, and that gives retail's three offsets (sp+124, sp+128, sp+132). So retail's index reads go through an inline function with an index parameter that returns a reference. A reference local on a raw pointer is not enough.
- The three references in front of `SCollisionQuad quad;` stand in front of the label of the inlined constructor, so they belong to the block that vrp1 copies to the end of the chain (round 55). The loads of the first transform are then scheduled as in attempt 122 (0xe2, 0x182, 0x23c: the same rows as there), and the size tests lose their block order at 0x430. Attempt 122 has no constructor label at all, which explains its rows as well.

Not saved.

### Attempt 125, prediction written before the compile

Hypothesis (c), third step. Attempt 123 with the index reads through a free inline function that has the body of `MappedIndices::operator[]`: `inline const unsigned short& indexAt(const unsigned short* indices, int index) { return indices[index]; }`, used as `quad.ia = indexAt(indices, i * 3);` behind the constructor of the quad, and in the search loop in the places of attempt 106. The vertex reads stay written out as in attempt 123, the raw pointers, the inner block and the explicit unmap too. Inferred: no retail symbol shows this function.

- The statements of the index reads are those of 106, so the three offsets, the saved addresses, the frame of 380 bytes and the two ends of `push_back` come back; the first block keeps its place because the reads stand behind the constructor label. Expected size 4844.
- 1885 insns in front of gcse1 (the count of 106; the written-out vertex reads gave no extra insn outside the index reads in attempt 123). 0x5e6 then needs the pseudo of the offset at 208 or below, which is possible because the five values of the helper objects are no SRA replacements any more and get their pseudos elsewhere. Not calculated.
- The names of 033t lose the two helper objects (`indices` 2 scalars, `positions` 3), so the released list in front of 064t is shorter by the names their dead PHIs released. The rows that depend on the names of 073t and vrp2 (0xa52, 0xaea, 0xbea, 0xd62) can go either way.

Result of attempt 125: 4844 bytes, frame 380, 83 / 25 lines (106: 82 / 28), 2748 raw bytes differ and 1537 outside relocations (106: 2691 and 1483), 1885 insns in 140 blocks, 471 buckets, `i` in pseudo 356 and the offset in 214 (buckets 142 and 5, so 0x5e6 stays wrong; it needs the offset at 208 or below, six temporaries less). The prediction held: three offsets, three saved addresses, both ends of `push_back`, the first block in its place. Against 106 the copies at 0xb76 are right, and the rows at 0xa52 to 0xa78 and 0xd62 to 0xd8e are other ones: Z of `c` behind the loop is a temporary now (`quad$c$Z.1472`, pseudo 193; the variable itself in 106), which round 59 named as a condition, but the index of `d` goes to sp+84 in place of sp+16 at 0xa74 and 0x1024. There are 25 out-of-SSA temporaries in front of the offset (189 to 213; 24 in 106): two `temp.` more for the written-out vertex reads and one `pretmp.` less. Saved as `-form125.patch`, because the structure is the reader's (raw mapped pointers, `positions->stride` read in the function, explicit unmap, no helper classes) at the line count of 106.

**Why attempt 111 failed (read from its saved dumps, no compile).** Attempts 111, 122 and 124 share the same rows (0xe2, 0x182, 0x23c, 0x3ae, 0x42c) and the same block numbers in 145r (block 6 has 5 insns in place of 381). In all three the index reads stand in front of the first inlined constructor behind the search in `merged` (111 and 122: `ia = indices[...]` in front of `vector3df a;`; 124: the references in front of `SCollisionQuad quad;`). Round 39 had found this for attempt 34 ("vectors a to d declared before the four index reads"). So attempt 111 did not test plain locals alone: it also moved the index reads in front of the constructors.

### Attempt 126, prediction written before the compile

Hypothesis (a) again, with the cause of 111 removed. One change to attempt 125: no quad struct; `vector3df a; vector3df b; vector3df c; vector3df d(0.0f, 0.0f, 0.0f);` stand first behind the search, then `unsigned short ids[4];` with the three reads and `ids[3] = 0xffff;`.

- The first block keeps its place and its 381 insns; the rows at 0xe2, 0x182, 0x23c, 0x3ae and 0x42c of 111 and 122 do not appear.
- 033t splits `d` (it is not passed by reference) and the array, in the order `ids$3`, `ids$2`, `ids$1`, `ids$0`; 073t creates `b`, then `c`, as in 111 and 122. The model of round 57 gives the registers at 0xa40 and the copies at 0xb76 for this order.
- 1885 to 1888 insns in front of gcse1 (111: 1885; 122: 1888 in 142 blocks). With 1888 the table has 473 buckets and 0x5e6 is right.
- Not calculated: the comparisons with X and Z of `b`, 0xd80, the two ends of `push_back` and the slots 32 and 36, which were wrong in 111. If they are wrong again, plain locals are refuted without the side effect of 111.

Result of attempt 126: 4864 bytes, frame 380, 475 / 173 lines, 1888 insns in 142 blocks, 473 buckets, `i` in pseudo 352 and the offset in 212 (buckets 102 and 440, retail's order at 0x5e6). The first 0x438 bytes are retail's, so the rows of 111 and 122 are gone as predicted, and 033t and 073t split as predicted (`d` and `ids$3` to `ids$0` early, `b` and `c` late). But the code behind the three size tests has another block order: the blocks of the early `continue` stand in front of the tests of the triangle area (0x438 to 0x4d0), `i + 1` and the offset are in fp and r9 in place of r8 and sl, and there are two blocks more than in 106 (one of them with three insns, block 64). So plain locals with an index array are refuted on this base without the side effect of 111. Not saved.

### Summary of round 60

| attempt | size | frame | raw bytes differ | differ outside relocations | lines full / masked | insns, buckets | saved | change |
|---|---|---|---|---|---|---|---|---|
| 121 | 4866 | 380 | 3676 | 2393 | 425 / 345 | 1884, 471 | no | (b): 106 with a list of `int`, `int k` with the cast in the condition, `merged[k] == i` |
| 122 | 4868 | 380 | 3706 | 2422 | 698 / 261 | 1888, 473 | no | (a): 106 with `a, b, c, d(0.0f, 0.0f, 0.0f)` and `unsigned short ids[4]`, the reads in front of the vectors |
| 123 | 4772 | 364 | 4462 | 3065 | 714 / 144 | 1879, 469 | no | (c): 106 with raw mapped pointers, every read written out, `merged` in an inner block, explicit unmap |
| 124 | 4840 | 372 | 4140 | 2751 | 540 / 120 | 1888, 473 | no | 123 with six reference locals for the index reads |
| 125 | 4844 | 380 | 2748 | 1537 | 83 / 25 | 1885, 471 | `-form125.patch` | 123 with the index reads through `indexAt(indices, index)` |
| 126 | 4864 | 380 | 3385 | 2122 | 475 / 173 | 1888, 473 | no | (a): 125 with the plain locals first and the index array behind them |

Six of six attempts of this visit are used, 126 in total. All are scratch compiles with the limit 186 in `build/r60` (`go.sh`, the scripts of round 59). No linked run was made, because no form is exact; `src` and `config` are unchanged and the body in `src` stays the open extra of 4840 bytes. `-form125.patch` was checked: the patch applied to the saved source gives the compiled file, and the file without the two unused helper classes gives the same code as attempt 125.

**Predictions against results**

| attempt | predicted | found |
|---|---|---|
| 121 | 1885 insns, 0xac right, 0xd80 at risk | 1884 insns, 0xac right; the block order is lost at 0x520 (not predicted) |
| 122 | 1885 insns, `d` and the array split in 033t, `b` and `c` in 073t, block order kept | split as predicted; 1888 insns, block order lost at 0x42c (both wrong) |
| 123 | pointer induction variables, frame below 380, start and end retail's | all found |
| 124 | the statements of 106, frame 380, 1885 insns | wrong: two offsets in place of three, frame 372, 1888 insns |
| 125 | the statements of 106, frame 380, 4844 bytes, 1885 insns | all found |
| 126 | first block in place, rows of 111 gone, 1885 to 1888 insns | found (1888); block order behind 0x438 lost (not predicted) |

**Supported by the compiles and dumps of this visit**

- (c) The reader's raw pointers fit: `primitives`, `indices`, `streams`, `positions = streams->getPositionStream()` and `vertices` as plain locals, `positions->stride` read in the function, `merged` in an inner block, `if (vertices) ...; if (indices) ...;` at the end. Start, end, frame and block order are retail's with them (125). The helper classes `MappedIndices` and `MappedPositions` and the comment "inferred" on `primitives` are not needed.
- Retail's index reads are not `indices[j * 3 + 1]` on a pointer (123: pointer induction variables, frame 364) and not reference locals (124: the front end folds the third offset onto the first). They are calls of an inline function with an index parameter and a result of reference type: only then is each index scaled on its own and the address kept (125). Whether that function is a free function or `operator[]` of an object cannot be told from the code; the order at the end (free `merged` first) is also the order of destructors of objects declared in front of `merged`.
- (b) A list of `int` puts `j` in memory until 032t and loses the block order at 0x520, exactly as `int j = 0;` without the else arm did (120). On this base `merged` stays a list of `unsigned int` with the cast of the element.
- (a) Plain locals fail for two separate reasons. Index reads in front of the first inlined constructor behind the search move into the block that vrp1 copies to the end (111, 122, 124: the same rows at 0xe2 to 0x42c). With the vectors first that is cured (126), but the early `continue` blocks then stand in another order behind 0x438. The quad struct stays.
- The two buckets of 0x5e6 stand in retail's order in every form with 1888 insns (122, 124, 126; read from the table of gcse1, the code around it differs there) and in the other order in every form with 1884 or 1885 (121, 125), as the formula of round 57 says.

**Left in attempt 125.** 0x5e6, 0x5ea, 0x10d8, 0x10da (`sl` and `r8`; six temporaries less or three insns more); copies and reload registers at 0xa52 to 0xa78 and 0xd62 to 0xd8e; the index of `d` in sp+84 in place of sp+16 (0xa74, 0x1024); the comparisons with X of `b` at 0xaea, 0xbea, 0xbf6, 0xc26; reload registers at 0xff8 to 0x1018; slot 20 for 52 at 0x1182 and 0x1192; the block at 0x1200 to 0x1222; the name at 0x12d4.

**Inferred statements in attempt 125.** `indexAt` (new; it replaces the two helper classes), `SCollisionQuad` with its member order, `else { j = 0; }`, the element type `unsigned int` of `merged` with the cast, the four sides in front of the test of `quad.id` and `isThinQuad`, the five-argument constructor of `SCollisionVertexIndex`, `quad.d = q` in the arms with `other = quad.d`, the counter in both arms, `__builtin_expect` in `copyTrivial` (established by CStreamTextureManager.cpp).

**Next step**

1. Go on from attempt 125. Its list of temporaries is new (25 in front of the offset: `quad$c$Z` behind the loop is one of them now). Run the name model of rounds 57 and 58 on its dumps before any compile.
2. The vertex reads of 125 are written out and give two `temp.` more than 106. A function `vertexAt(vertices, positions, index)` with the body of `MappedPositions::operator[]` would take them away (calculated from the list: offset at 212, still four short of 208).
3. The explicit `if (count > 0)` in front of the loop, a habit of the reader, was not tried: it halves the frequency of the loop against the entry block, and every slot of the entry block is right today, so no dump supports it.

## Round 61 (2026-12-26, r61-w1): attempts 127 to 130

Attempt 125 was rebuilt unchanged with dumps (`build/r61/f125r`; the object is identical to the one of round 60, so it is no attempt). Four of the six attempts of this visit were used, 130 in total; the other two were left unused, because no further form had a calculated prediction. All are scratch compiles with the limit 186 in `build/r61` (`go.sh` of round 60). No linked run was made, because no form is exact; `src` and `config` are unchanged and the body in `src` stays the open extra of 4840 bytes. `-form129.patch` holds attempt 129, the new base (the patch applied to the saved source was compiled once more and gives the object of attempt 129).

### Step 1: the name model on the dumps of attempt 125 (no compile)

`names.py` reproduces the list of 125 (`073 list equal: True`). The thresholds of the comparisons are the names of `p`, `q` and `r`: 934, 973, 1012 for X, 13 more for Y, 26 more for Z (in 106 the lowest was 966).

| condition | state in 125 |
|---|---|
| creation order of 073t | `ic`, `ib`, `b` (Z, Y, X), `d`, `c`, `id`; `d` and `id` four names, the others three. `ic` before `b` before `c` holds, so the registers at 0xa40 are right |
| X of `b` below the names of `p`, `q`, `r` | fails: header name 1297, needed below 934. Y and Z of `b` (1300, 1303) and all of `c` (1223, 1096, 1102) are right |
| sides behind the loop | X, Z of `c` join the latch (1221 < 1223, 1095 < 1102) and Y the header (1100 > 1096): right. The index of `c` fails: header 722, latch 1089, so it joins the header. This is the row "index of `d` in sp+84": retail keeps the index of `c` behind the loop in sp+4, a pseudo apart from the one in the loop (sp+84), and stores `id = ic` from sp+84 to sp+16; 125 copies sp+4 back to sp+84 |
| copies in the latch (0xb76) | right: 1089 < 1095 < 1100 |
| last-join names (vrp2) | see the rule below; X of `c` 1460, Z 1462, index 369 |
| exit copies | border stores X (pseudo 190), Z (193), index (208); retail Z, index, X |
| slots 20 / 52 | read from the list of slots in the ira dump (the same in 125 and 129), not recalculated by hand: the numerator of the first angle test (`middle + longest - shortest`, r852, frequency 2) is put together with Y of `c` (r226, frequency 182, sp+20). Retail has it in sp+52, which in ours is the byte size of `merged` (r342, frequency 179). The two candidates are three units apart; which rule picks between them was not derived |
| slots 16 / 84 | no question of weights: it is the failing condition for the index of `c` above |

**Rule found for the names of the last join.** In the block where vrp2 joins the two threaded ways behind the search loop (bb 71 in 116t), the PHIs stand in the rising order of the latch names of 073t, together with `MPT` (268), `bcSquare` (648) and `acSquare` (1039), and take the fixed sequence 379, 1496, 1464, 345, 1498, 371, 369, 1463, 1462, 1461, 1460, 1477, 1459, 1476. So the values with rank 0, 3, 5 and 6 get a low name. Checked on 125 and 127, where the order of the variables differs and both follow the rule. In the two copied blocks (bb 137, 138) the PHIs keep the creation order.

### Step 2: insns and temporaries (calculated from the dumps, then partly measured by attempt 128)

125 and 129 have 1885 insns, 471 buckets, `i` in pseudo 356 and the offset in 214, with 25 out-of-SSA temporaries in front of the offset. 0x5e6 needs the offset at 208 or below, or 1888 insns.

| candidate | temporaries | insns | effect on the list | source |
|---|---|---|---|---|
| relative indices in new locals (`const unsigned short ia = quad.ia - firstVertex`, the same for `ib`, `ic`; `id` by `?:`) | -5: `quad$ia.1444`, `quad$ib.1445`, `quad$ic.1446`, `quad$id.1473`, `temp.1466` | measured only together with the next row | `id` has three names; the `?:` adds three PHIs of merged blocks, which changes the first five names of the list and splits the start of `merged` into two variables (two blocks more, the `continue` blocks at 0x438 lose their order, as in 117 and 126) | attempt 128 |
| `vertexAt(vertices, positions, index)` | +1 (`pretmp`); the two `temp.` of the vertex reads stay, so the calculation of round 60 (two fewer) was wrong | | three more dead names of `p`: 12 fresh names in place of 9 | attempt 128 |
| the position copied into a local before the transform | not calculated: the copy lives in memory until 073t and adds three dead stores per read, so the list changes | | | no compile |
| `firstVertex` as `int` | 0: the truncation at the use is the same statement | 0 | none | no compile |
| explicit `if (count > 0)` | 0 | 0 | scales every frequency in the loop alike; no slot order changes but by rounding | no compile |
| `count` in another order, `int k` with a cast | not calculated; each changes the number of statements in front of 064t | | | no compile |

So the new locals alone give five of the six temporaries (offset at 209, bucket 0, still in front of `i + 1`), and no natural sixth was found: the other temporaries are six of `d`, four of `middle`, three of `c`, two of the index of `c`, and those of the growth of `merged` (`oldSize`, start, finish), which come from the vector template.

### Attempt 127, prediction written before the compile

One model step on 125: the creation order becomes `ib`, `ic`, `d`, `b`, `c`, `id` (members `a, id, c, b, d`; `quad.ic` assigned before `quad.ib`). On the real list of 125 this order, `d ib ic b c id` and `ib d ic b c id` are the only ones that meet every name condition with four names for `id` (`s1.py`), and they hold for shifts 0 to 4 of the pool.

- Names: `ib` 722, `ic` 1233 / 728, X of `b` 738 (below 934), `c` and `id` as in 125. The four comparisons with X of `b` become right; the index of `c` joins the latch, so the extra copy at 0xa7a goes and 0x1024 reads sp+4. The copies at 0xb76 stay right (728 < 1095 < 1100).
- Risk: the two `ldrh` at 0xc6 and 0xcc change places with the statements. Not predicted: exit copies, 0x5e6.

Result: 4844 bytes, 76 / 19 lines, 1885 insns. All as predicted, also the risk: the `ldrh` of `ib` and `ic` are exchanged (four lines).

### Attempt 128, prediction written before the compile

Two changes to 127, both only for the temporaries: new locals for the relative indices (calculated: four temporaries fewer, no change of the lists) and `vertexAt` (one or two fewer, the list shifts by a few names). Offset then at 208 or 209; with 208 the rows 0x5e6, 0x5ea, 0x10d8 and 0x10da are right.

Result: 4876 bytes, 638 / 232 lines, 1890 insns in 142 blocks. Refuted as a pair; the parts are read from the dumps and stand in the table of step 2. The prediction "no change of the lists" was wrong for the `?:` of `id`. Not saved. Two changes in one compile was a mistake: it cost the attempt that would have told the two apart.

### Attempt 129, prediction written before the compile

One change to 127: the statements are `ia`, `ib`, `ic` again, and the constructor of the quad presets `ic` as well: `SCollisionQuad() : id(0xffff), ic(0xffff)`. The store is dead and leaves no code, but it is the first access of `ic` in the dump in front of 073t (block 6, behind `id`, `c`, `b`, `d`), so the creation order stays `ib`, `ic`, `d`, `b`, `c`, `id`. Predicted: the rows of 127 without 0xc6 to 0xd0; 72 / 15 lines, 4844 bytes, 1885 insns.

Result: 4844 bytes, 72 / 17 lines, 2694 raw bytes differ and 1486 outside relocations, 1885 insns; names and list as in 127. The prediction held but for two masked lines. Saved as `-form129.patch`.

**What this gives.** A dead preset in the constructor sets the creation order of 073t without touching the code, so the order no longer has to be bought with the order of statements. It is a steering statement and marked as inferred.

### Read from retail between the attempts (no compile)

In the arm of `wa` (0xa52) retail's reload registers go round in turn: r5 (r9 to sp+24), r0 (sp+212), r1 (sp+216), r2 (sp+44 to sp+140), r4 (sp+20 to sp+0), r0 (r9 to sp+36), r1 (sp+84 to sp+16); r3 is busy and r5 is taken by the start of `merged`. In 129 the same rule gives the registers of our chain. So retail's insn chain is:

1. border stores: Z of `c` (sp+28), index of `c` (sp+4), X of `c` (sp+8), then the X variable (sp+24);
2. copies: Z of `d`, Y of `d` with Y of `c`, X of `d`, then `id`.

129 has the border stores X, Z, index, X variable and the copies `id`, X, Y, Z of `d`. The copies leave SSA in the reverse order of the PHIs of the join (BB134), and those stand in the creation order of 073t. So two new conditions:

- **`id` in front of `d`.** Retail has the PHI of `id` in front of those of `d`. Attempts 111 and 112 had `id` last in the copies; 106 to 129 have it first.
- **`d` as X, Y, Z.** Retail's PHIs of `d` stand X, Y, Z; every form so far has Z, Y, X (also with `d` as a local split in 033t, attempt 111). The copies of `b` in the arm of `wc` (0xff8) stand X, Y, Z in retail and in ours, so `b` is created Z, Y, X in retail too, and `d` differs from `b`. No source for this is known. One reading: the join of retail got its PHIs from an SSA update (rising versions: `id`, then X, Y, Z of `d`) and not by copying a block.
- The border order needs the lowest name of X behind the loop below that of the index below that of Z.

On the list of 129 (9 fresh names, four names for `id`) no creation order meets the name conditions together with `id` in front of `d` (`s5.py`), and none meets them together with the border order, for 0 to 33 fresh names (`s2.py`, `s6.py`). With 12 fresh names and three names for `id` the orders `id ic ib d b c` and `ib ic id d b c` meet the name conditions and `id` in front of `d` for shifts 0 to 4 (`s3.py`).

### Attempt 130, prediction written before the compile

One model step on 129, three statements: `getPlaneOffset(corner, center, normal)` of attempt 113 (three dead stores more), `quad.id = 0xffff` at the top of the search loop (three names for `id`, as in 114 to 116), and the members `a, c, b, d, ia, ib, ic, id` without a constructor, with `quad.id = 0xffff` behind the three reads (creation `id`, `ic`, `ib`, `d`, `b`, `c`). Predicted: all name conditions for shifts 0 to 4; the copy of `id` last in the arm of `wa`; the copies of `d` still X, Y, Z (retail Z, Y, X). Not predicted: border order, 0x5e6, slots.

Result: 4832 bytes, 92 / 33 lines, 1885 insns. The list is as predicted (12 fresh names, three names for `id`, creation order as written), but the pool is shifted by -1, where the model fails for Z of `b`: the four comparisons with Z of `b` (0xb02, 0xc0e, 0xc3e, 0xcfa) are wrong. The slots 20 and 36 are exchanged as in 116, and the index of `d` behind the loop shares sp+84, so the arm of `wa` has no copy of `id` at all and the prediction about its place could not be read. Refuted, not saved.

### Summary of round 61

| attempt | size | raw bytes differ | differ outside relocations | lines full / masked | insns, buckets | saved | change |
|---|---|---|---|---|---|---|---|
| 127 | 4844 | 2698 | 1490 | 76 / 19 | 1885, 471 | no | 125 with the members `a, id, c, b, d` and `quad.ic` assigned before `quad.ib` |
| 128 | 4876 | 3942 | 2618 | 638 / 232 | 1890, 473 | no | 127 with new locals for the relative indices and `vertexAt` |
| 129 | 4844 | 2694 | 1486 | 72 / 17 | 1885, 471 | `-form129.patch` | 127 with the statements in the order `ia`, `ib`, `ic` and `ic(0xffff)` in the constructor |
| 130 | 4832 | 2767 | 1557 | 92 / 33 | 1885, 471 | no | 129 with `getPlaneOffset`, the reset of `id` in the loop, members `a, c, b, d, ia, ib, ic, id`, no constructor |

**Predictions against results**

| attempt | predicted | found |
|---|---|---|
| 127 | names, X of `b`, index of `c` behind the loop, 0x1024; risk for the `ldrh` | all found, the risk too |
| 128 | 5 or 6 temporaries fewer, lists unchanged | 5 fewer and 1 more; the lists changed, block order lost |
| 129 | the rows of 127 without the `ldrh`, 72 / 15 | 72 / 17 |
| 130 | list with 12 fresh names, `id` first with three names, name conditions for shifts 0 to 4, copy of `id` last | list as predicted, shift -1: Z of `b` wrong; no copy of `id`; slots worse |

**Left in attempt 129.** 0x5e6, 0x5ea, 0x10d8, 0x10da (`sl` and `r8`); the two exit blocks 0xa52 to 0xa78 and 0xd62 to 0xd8e (border order, order of the copies, and the turn of reload's registers behind them); reload registers at 0xff8 to 0x1018 (the same copies in the same order, one step further in the turn); slot 20 for 52 at 0x1182 and 0x1192; the block at 0x1200 to 0x1222; the name at 0x12d4. The comparisons with X of `b`, the index of `c` behind the loop (sp+4, sp+84, sp+16 at 0xa74 and 0x1024) and the copies at 0xb76 are right.

**Inferred statements in attempt 129.** Those of attempt 125, and new: the member order `a, id, c, b, d, ia, ib, ic` and the preset `ic(0xffff)` in the constructor of the quad.

**Checked and without a form.** The tools of ROUND61a.md change branch estimates and block order; the block order of 129 is retail's, so none applies to the open rows. The open rows are names (which partition keeps the variable), the PHI order of one join and the count of temporaries; for these the dumps give no natural form: see the three conditions above and the table of step 2.

**Next step**

1. Find what puts the PHI of `id` in front of those of `d` in the join of the two break ways, with `d` as X, Y, Z. Look at how retail's join can get its PHIs from an SSA update: a form in which the ways of `wa`, `wb` and `wc` reach the test of `quad.id` behind the loop without a copied block.
2. For 0x5e6: the new locals `ia`, `ib`, `ic` (without the `?:` for `id`) are calculated at three or four temporaries fewer and no change of the lists; two or three more are needed, or three insns.
3. The preset in the constructor can set any creation order. Use it to test an order as soon as a list is known for which the model has a full solution; on the list of 129 there is none.

### Scripts of round 61

`build/r61` holds copies of the scripts of rounds 58 and 60 and the new ones. `s1.py` to `s6.py` put creation orders on the real list of a form (`lists`, `prep`, `mk` of `n2.py`; `fails` of `m9.py`) with the thresholds of that form. `s6.py` is kept here; the others differ only in the loop over the fresh names and the shifts.

```python
"""s6.py dir: orders on the real list that meet the exit condition (X behind the loop below ic below Z, lowest names) and at most 2 others fail"""
import contextlib,io,sys,itertools
with contextlib.redirect_stdout(io.StringIO()):
    import m9,m5
    from n2 import *
d=sys.argv[1]; lo,hi=934,1012
T={'X':(lo,hi),'Y':(lo+13,hi+13),'Z':(lo+26,hi+26)}
def ev(H,N):
    r={'cZ':H['cZ']>T['Z'][1],'cY':H['cY']>T['Y'][1],'cX':H['cX']>T['X'][1],'bZ':H['bZ']>T['Z'][1],'bY':H['bY']>T['Y'][1],'bX':H['bX']<T['X'][0],
       'LcZ':N['cZ']<H['cZ'],'LcY':N['cY']>H['cY'],'LcX':N['cX']<H['cX'],'Lci':N['ic']<H['ic']}
    return [k for k,v in r.items() if not v]
m9.ev=ev
OTH=[268,648,1039]; SEQ=[379,1496,1464,345,1498,371,369,1463,1462,1461,1460,1477,1459,1476]
b=lists(d)[13:]; out=[]
for o in itertools.permutations(['ic','ib','id','b','c','d']):
    for idn in (4,):
        try:
            e=m9.fails(b,list(o),4,idn,3)
            w=m9.exp(list(o)); n=dict(d=4,id=idn,b=3,c=3,ib=3,ic=3); H,M=m5.names(b,w,n)
        except Exception: continue
        allv=sorted(OTH+[M[v] for v in w if v!='id'])
        low={v:min(M[v],SEQ[allv.index(M[v])]) for v in w if v!='id'}
        ex=low['cX']<low['ic']<low['cZ']
        idd=o.index('id')<o.index('d')
        out.append((len(e)+(0 if ex else 1)+(0 if idd else 1),' '.join(o),e,'exit' if not ex else '', 'id-after-d' if not idd else '',(low['cX'],low['ic'],low['cZ'])))
for x in sorted(out)[:16]: print(*x)
```

## Round 62 (2026-12-26, r62-w1): attempts 131 to 135

Five of the six attempts of this visit were used, 135 in total. Attempt 129 was rebuilt unchanged with dumps (`build/r62/f129`; the object is identical to the one of round 61, so it is no attempt). Every attempt had its prediction written before the compile (`build/r62/notes.txt`). Item (A) of ROUND62a.md (the exit copies of the search loop) was worked on; items (B) and (C) only as far as the attempts moved them. No match; the unit, `src` and `config` are unchanged.

### Read from retail and from the dumps of 129 before the attempts (no compile)

Retail's control flow at the exits of the search loop equals that of 129; only the order of the copies differs. Retail copies on the exit of the `wb` arm `id, cX', ic', cZ'` and on the exit of the `wa`/`wc` arms `dZ, dY, cY', dX, id` (a quote marks the value of the join inside the loop). Out-of-SSA emits the copies of an edge in reverse PHI order, so retail's join of the two break ways has the PHI order

    cZ < ic < cX < id < dX < dY < dZ

The index `ic` between Z and X of `c` cannot be a creation order of the late scalar replacement (073t), which keeps the three parts of a vector together. So retail's join did not get its PHIs from a copied block (PHIs in creation order) but from an SSA update, which makes them in rising order of the names it replaces: the names of the join inside the loop.

In 129 the first jump threading pass (075t dom1) threads the `wb` arm through the test `quad.id != 0xffff` inside the loop ("68 --> 73 to 151"). 116t vrp2 then threads every edge of the block behind the loop; the first group reuses the block and the found way gets a copy (block 157) with the PHIs in creation order. That is why no member order moved `id` behind `d` in round 61.

Out-of-SSA of 4.4.0 works the sorted coalesce list in rising cost, ties by the two versions. A cold edge has cost 1, and twice that if it is critical. `-fdump-tree-optimized-details` prints the list ("Sorted Coalesce list"); `build/r62/sl.py` reads it.

### Attempt 131, prediction written before the compile

Change to 129: `int index = 0xffff;` in place of `unsigned short index`. DOM cannot fold a condition through the conversion that the stores `quad.ic = index` then hold, VRP can (range [0, 65534]). Predicted: dom1 does not thread the `wb` arm; vrp2 does ("65 --> 70 to 155") and its SSA update makes the PHIs of the found join in rising name order; `d` is copied as Z, Y, X; no shift pairs in the code.

Result: 4832 bytes, 102 / 29 lines, 2194 raw bytes differ and 1049 outside relocations, 1889 insns, 473 buckets; 0x5e6, 0x5ea, 0x10d8 and 0x10da right. All predicted points held. Not predicted: the conversion is a statement of its own in the `wb` arm, so the arm is a real block and its exit edge is not critical: cost 1 against 2 for the other exit. The join then takes the partition of the loop header for all of `c` and `ic`, and the `wb` exit has no copy of `c` (retail has two). Worse, not saved.

### Attempt 132, prediction written before the compile

Change to 131: one conversion `const unsigned short corner = index;` in front of the three arms, and `corner` in the three stores. Predicted: dom1 no thread, vrp2 threads the `wb` arm, the `wb` edge critical again and both exits at cost 2, the partitions of `c` as in 129 and retail; fewer insns than 131, so 0x5e6 wrong again.

Result: 4836 bytes, 60 / 19 lines, 2988 raw bytes differ and 1734 outside relocations, 1887 insns, 471 buckets. All predicted points held ("65 --> 71 to 157"). Copies: `wb` exit `cX', id, cZ', ic'` (retail `id, cX', ic', cZ'`); `wa`/`wc` exit `dZ, dY, id, cY', dX` (retail `dZ, dY, cY', dX, id`). `d` is now copied Z, Y first as in retail. New and wrong: `index` dies at the conversion and gets r3, `corner` gets `fp` (`mov fp, r3` at 0x928). Retail keeps one value in `fp` from the load to the stores (0x900, 0x906, 0x90e, 0xbba, 0xce6). So retail has no conversion behind the test of the index, and the conversion is refuted as retail's reason. Saved as `-form132.patch` for the line count (the two statements are marked in it); differing rows: 0x5e6, 0x5ea, 0x900 to 0x928, 0xa50 to 0xa78, 0xbba, 0xce6, 0xd62 to 0xd8e, 0x1012, 0x10d8, 0x1182, 0x1200 to 0x1222, 0x12d4.

### Attempt 133, prediction written before the compile

Other way to a join with update PHIs: dom1 threads the `wb` arm as in 129, but into a block with a statement of its own on the break path. Change to 129: `unsigned int neighbour = 0;` in front of `if (i < count - 1)`, `for (int j = i + 1; ...)`, `if (quad.id != 0xffff) { neighbour = j; break; }`, `merged.push_back(neighbour);`, no `else { j = 0; }`. Predicted: dom1 threads the `wb` arm into the block of `neighbour = (unsigned int) j`, PHIs there by SSA update, both exits at cost 2, `index` in `fp`. Not calculated: predecessor order of the join behind the loop.

Result: 4852 bytes, 189 / 135 lines, 3675 / 2378 bytes, 1885 insns, 471 buckets. The mechanism held ("68 --> 73 to 152"), copies as in 132, `index` in `fp`. Lost: the block order from 0x520 on (the triangle branch falls in line), as in attempts 120 and 121. The join behind the loop has the predecessors [break block, no loop, natural end] in 040t (129: [natural end, else, break]), so vrp2 reuses the block for the found way and copies it for the others, the reverse of 129.

### Attempt 134, prediction written before the compile

Change to 133: `unsigned int neighbour;` without a value and `else { neighbour = 0; }`. Predicted: predecessors [natural end, else, break block], vrp2 as 129, block order of 129 back.

Result: 4846 bytes, 807 / 513 lines, 3956 / 2650 bytes, 1888 insns in 142 blocks, 473 buckets. Refuted. vrp2 does copy the found way again ("72 --> 75 to 158"), but the natural end of the loop carries no value of `neighbour`, so the else arm stays a block of its own (in 129 the constant of `j = 0` is a PHI argument on the edge of the test of `i`). Two blocks more; the `continue` blocks at 0x438 lose their order as in 117, 126 and 128, and r8 and r9 are exchanged from 0x2fc on.

### Attempt 135, prediction written before the compile

Change to 134: `unsigned int neighbour = 0;` with the else arm kept, so every way carries a value. Predicted: 140 blocks, block order of 129, vrp2 as 129, copies as 133.

Result: 4862 bytes, 361 / 320 lines, 3707 / 2413 bytes, 1885 insns in 140 blocks, 471 buckets. Blocks, vrp2 ("72 --> 75 to 158") and copies as predicted; the block order from 0x520 on is not back. Cause read from the dumps afterwards: the block of the conversion (frequency 4) stands between the test inside the loop and the join behind it. In 129 the break edge goes straight to that join, and vrp2's copy of it (block 138 in 116t) holds the code up to the triangle test at frequency 4 with successors 93.3% / 6.7%; in 135 the copy comes behind a block that already ends the trace, and the join that is left has frequency 8 for 4. So any statement on the break path costs the block order, with or without the else arm.

### Summary of round 62

| attempt | size | raw bytes differ | differ outside relocations | lines full / masked | insns, buckets | saved | change |
|---|---|---|---|---|---|---|---|
| 131 | 4832 | 2194 | 1049 | 102 / 29 | 1889, 473 | no | 129 with `int index` |
| 132 | 4836 | 2988 | 1734 | 60 / 19 | 1887, 471 | `-form132.patch` | 131 with one conversion `corner` in front of the arms |
| 133 | 4852 | 3675 | 2378 | 189 / 135 | 1885, 471 | no | 129 with `neighbour = j` at the break, preset 0, no else arm |
| 134 | 4846 | 3956 | 2650 | 807 / 513 | 1888, 473 | no | 133 with no preset and `else { neighbour = 0; }` |
| 135 | 4862 | 3707 | 2413 | 361 / 320 | 1885, 471 | no | 134 with the preset 0 |

**Predictions against results**

| attempt | predicted | found |
|---|---|---|
| 131 | no thread in dom1, thread in vrp2, update PHIs in name order, `d` as Z, Y, X | all found; not predicted: the `wb` arm a real block, its exit at cost 1, `c` and `ic` in the header partition |
| 132 | as 131 with both exits at cost 2 and the partitions of 129; 0x5e6 wrong | all found; not predicted: `index` in r3 and `corner` in `fp` |
| 133 | dom1 threads into the block of the statement, update PHIs, `index` in `fp`; join order open | found; the join order is the wrong one, block order lost |
| 134 | predecessor order and block order of 129 | vrp2 as 129; else arm a block of its own, order much worse |
| 135 | 140 blocks, block order of 129, copies of 133 | blocks and copies found; block order not |

**What is settled.** (1) Retail's join of the two break ways has PHIs from an SSA update. (2) The conversion of the index (131, 132) is not retail's spelling: one register from the load to the stores. (3) A statement on the break path (133 to 135) gives the join and keeps `index` in `fp`, but loses the block order at 0x520, which 129 has right. (4) With the join by SSA update, the order is that of the names of the join inside the loop at the time of the threading (075t for 133 to 135, 116t for 131 and 132). In 135 these are `bX 306, dX 1065, bY 1079, bZ 1080, ic 1082, ib 1087, cZ 1093, cY 1098, id 1216, cX 1222, dY 1299, dZ 1303` (`python jn.py f135 075t.dom1`), which gives `dX < ic < cZ < id < cX < dY < dZ`; retail needs `cZ < ic < cX < id < dX < dY < dZ`. Three exchanges are left: `cZ` with `ic`, `id` with `cX`, and `dX` behind `id`. `dX` is low because the PHI of the join inside the loop reuses a freed name; `dY` and `dZ` are fresh.

**Left open.** (A) A form in which the test `quad.id != 0xffff` inside the loop is not threaded for the `wb` arm by dom1, or is threaded into a block of one predecessor, with no conversion of the index and no statement on the break path; and in it the name order above. (B) 0x5e6: 131 (1889 insns, 473 buckets) has 0x5e6, 0x5ea, 0x10d8 and 0x10da right, 132 (1887, 471) has not; the border is 1888 as calculated in round 61 (134 has 1888 insns and 473 buckets, but its rows were not compared because the block order is lost). (C) 0x1182 unchanged in every attempt of this visit, not worked on.

**Inferred statements.** Those of attempt 129 (member order `a, id, c, b, d, ia, ib, ic`, preset `ic(0xffff)`). In `-form132.patch` also `int index` and the conversion local `corner`; both are refuted as retail's spelling and marked in the patch.

**Next step**

1. Go on from attempt 129, not from 132. Look for what makes dom1 leave the `wb` arm alone without a conversion: dom1 threads it because `quad.id = index` with `index != 0xffff` known decides the test. Candidates to calculate on the dumps of 129 (075t with `-details`) before any compile: the test inside the loop reading another value than the one stored in the arm (for example a `found` flag set in the `wb` arm and in the arms that move `ic` to `id`, tested as `if (found) break;`; a flag is a PHI of constants, which DOM threads too, so check the block count against the limit of 15 statements and PHIs first), or the stores of the three arms after a common join (`wa`, `wb`, `wc` choose values, one store of `id` behind them), which removes the edge that dom1 threads.
2. Then the name order: run the model of rounds 58 and 61 (`build/r61/names.py`, `m5.py`, `m9.py`, `s6.py`) with the chain `cZ < ic < cX < id < dX < dY < dZ` on the names of the join inside the loop in place of the old `exit` and `id-after-d` tests.
3. One more insn than 132 has puts 0x5e6 right; do not add one for its own sake.

### Scripts of round 62

`build/r62/go.sh` is `build/r61/go.sh` with `-fdump-tree-vrp2-blocks-vops-details -fdump-tree-dom1-blocks-vops-details -fdump-tree-dom2-blocks-vops-details` added. `jn.py dir pass [idx]` prints the PHIs of the header, of the join inside the loop and of the joins behind it; `ex.py dir` the exit copies in 132t.final_cleanup; `sl.py dir regex` the sorted coalesce list; `bf.py dir pass regex` the frequency, predecessors and successors of the blocks that match; `fq2.py dirA dirB` compares frequencies and successors of two forms in 129t. The dump directories were deleted; the sources `f129.cpp` and `f131.cpp` to `f135.cpp` stay, and `bash go.sh f135` makes the dumps again. `jn.py` is kept here:

```python
"""jn.py dir pass: PHIs of the header of the search loop, the in-loop join, the latch join and the found join"""
import sys,re
d,p=sys.argv[1],sys.argv[2]
t=open(d+'/x/'+p).read()
ks=[m.start() for m in re.finditer(r'\n  # BLOCK 2 ',t)]; k=ks[int(sys.argv[3]) if len(sys.argv)>3 else -1]; e=t.find('\n}\n',k); t=t[k:e]
for b in re.split(r'\n  # BLOCK ',t)[1:]:
    ph=[l.strip() for l in b.split('\n') if ' = PHI <' in l]
    names=' '.join(x.split(' = ')[0].lstrip('# ') for x in ph)
    if 'quad$d$X' in names or 'quad$c$X' in names or 'quad$id' in names:
        print('BLOCK',b.split('\n')[0]); print('   ',[l.strip()[:120] for l in b.split('\n') if 'PRED' in l][0])
        for x in ph:
            if x.startswith('# quad$') or x.startswith('# j_') or x.startswith('# index'): print('     ',x[2:140])
```

## Round 63 (2026-12-26, r63-w2): attempts 136 to 141

All six attempts of this visit were used, 141 in total. Attempts 129 and 132 were rebuilt unchanged with dumps first (72 / 17 and 60 / 19 lines as saved; no attempts). Every attempt had its prediction written before the compile (`build/r63/notes.txt`). Only item (A) of ROUND63b.md (the copies on the exits of the search loop) was worked on. No match and no better form; the unit, `src` and `config` are unchanged.

### Read from retail before the attempts (no compile)

- 0x90c to 0x912 (`ldr r0, =0xffff; cmp fp, r0; bne; b b76`) is the one test that decides whether the convexity part (0x928) runs. All three search arms load the index into `fp` (0x900, 0xbba, 0xce6) and reach it. So a compare of the index with 0xffff exists: a bool set by the search arms in place of the index is excluded, and so is the convexity part as code per arm (there is one body).
- A failed side test goes straight to the latch at 0xb76. The `wa` and `wc` ways share a runtime test of the old `ic` at 0xa48 (to 0xb7e when it is 0xffff); the `wb` exit at 0xd62 has no test.
- `continue` in the arms or an index without a start value are allowed by the listing, but the guard still dominates the `wb` arm, so dom1 threads it as in 129. They do not solve (A) on their own (see the next step for where an index without a start value may still be needed).

### Read from the dumps of 129 and 132 (no compile)

- 129: dom1 "68 --> 73 to 151" (the `wb` arm); vrp2 threads the rejecting and skipped ways through the test inside the loop and all ways through the join behind it.
- 132: no thread of `wb` in dom1; vrp2 "65 --> 71 to 157" puts it into the block that pass 087 (crited) made on the break edge. That block gets its PHIs from the SSA update in rising order of the names of the join inside the loop (seen: `bX 312, ic 732, dX 1071, bY 1085, bZ 1086, ib 1093, cZ 1099, cY 1104, id 1219, cX 1225, dY 1302, dZ 1306`).
- The PHIs of pass 025 have the versions 1 to 10 (`k_3, isMerged_2, index_6, j_4, j_5, middle_7, i_1, ...`). Any local that carries a value into the join inside the loop is therefore the lowest name there.
- `threadedge.c` gives up on a block only at more than 15 statements; a store or a copy in the test block does not stop DOM. A conversion in front of the test is folded by forwprop before pass 063. So "dom1 blind, vrp2 sees" needs two names for the index (the conversion of 131/132, refuted by the registers).

### Attempts

Each is one change to attempt 129 unless stated. "T" is the block of the test `quad.id != 0xffff` inside the loop, "M" the join of the three convexity arms.

**136** `quad.id = quad.id;` behind the arms, inside the guard (steering, marked). Predicted: M keeps a statement through mergephi2 (063), dom1 cannot thread `wb`, vrp2 or dom2 does. Result: 4844 bytes, 80 / 19 lines. Refuted: FRE (061) removes a store of the value just loaded from the same member, M is empty in 063 and is merged; dom1 threads as in 129.

**137** `unsigned short fourth = 0xffff;` in front of the arms, `fourth = quad.ic;` / `fourth = index;` / `fourth = quad.ic;` in the arms in place of the stores of `quad.id`, `quad.id = fourth;` behind them (the form that round 62 named as next step). Predicted: M stays, no thread in dom1, vrp2 threads the skipped ways through T, M and T are merged, dom2 threads the rest. Result: 4854 bytes, 1198 / 1064 lines. dom1 and vrp2 as predicted; refuted at the last step: the cleanup behind vrp2 does not merge M and T (it runs while names wait for the SSA update and T has PHIs), dom2 merges them only in its own cleanup and no threading pass follows. The test `fourth != 0xffff` stays in the code.

**138** 137 with `quad.id = 0xffff;` as the first statement of the search loop, so that dom1 can thread the skipped ways and M and T are one block for vrp2. Result: 4848 bytes, 717 / 671 lines. The mechanism held (dom1 threads the skipped ways only; vrp2 "65 --> 71 to 158" for `wb`, the rejecting ways to the latch, `wa`/`wc` keep the runtime test, no constant test left). Two things are wrong by construction: (1) `fourth` is the PHI `fourth_7` of pass 025, the lowest name, so its copy is the last on the `wb` exit where retail has `id` first; (2) T is reached only from the arms when vrp2 threads, so its frequency is exact, 8 are left for `wa`/`wc` against 4 for `wb`, and the `wa`/`wc` exit falls into the found code. In 129, 132 and retail's layout T is still joined by the skipped way (frequency 83) when the rejecting ways are threaded, nothing is left for `wa`/`wc` and the `wb` exit falls into the found code.

So retail stores `id` in the arms, and T had the skipped way as predecessor in vrp2. What is left is the other way of round 62: dom1 threads `wb` as in 129, but into a block of one predecessor (133 to 135 had a statement there and lost the block order). A block that holds only a test which folds later leaves nothing.

**139** `if (quad.id != 0xffff && index != 0xffff) break;` (steering, marked; the order `index` first was excluded by calculation: dom1 would thread every way through the index test and the test of `id` would be a copy whose PHIs rise in creation order). Result: 4952 bytes, 1377 / 632 lines. Refuted before the mechanism: the front end makes one condition `(a != K) & (b != K)` of two plain comparisons joined by `&&` on this target, so there is one block with both comparisons (063t block 111) and the compare of the index stays in the code.

**140** the same two tests as nested ifs, `if (quad.id != 0xffff) { if (index != 0xffff) break; }`. Result: 4942 bytes, 918 / 614 lines. First half held: T1 (test of `id`) and T2 (test of `index`, one predecessor) are apart, dom1 "68 --> 73 to 152" threads `wb` through T1 into T2. Refuted behind it: the false edge of T2 goes back into the loop and carries a value of `id` that VRP does not know, so the header PHI of `id` is no longer 65535 for vrp2; it threads one way through T1 only, the rejecting and skipped ways stay, T2 is not dominated by the guard in dom2 and its test stays. Also T1's edge to T2 is no loop exit and gets 70.5 percent, T2 the frequency 67.

**141** `if (quad.id != 0xffff) { if (index == 0xffff) j = 0; break; }` (steering, marked; the arm is dead). Both ways of T2 leave the loop, so T1's edge to T2 is the loop exit (4.5 percent, T2 at frequency 4 like the found join of 129) and the latch still knows `id == 0xffff`. Result: 4876 bytes, 112 / 30 lines. Held: dom1 "68 --> 73 to 153" into T2 with update PHIs in rising order of T1's names (`cY 264, ic 731, cZ 1040, dX 1096, id 1212, cX 1220, dY 1299, dZ 1303`); vrp2 threads the rejecting and skipped ways through T1 (nine edges), `wb` through T2 ("65 --> 72 to 159") and the found ways through the join behind the loop; `index` in `fp`; `wb` exit `cX', id, cZ', ic', cY'`. Not held: T2's test is not folded for the `wa`/`wc` way (`cmp fp, r3` at 0xa6e and a dead arm at 0x12ee, 36 bytes). Cause (117t dom2): the test reads `index_1181`, a PHI that the SSA update of dom1 made in T2, because T1 holds a PHI of `index` (vrp1 threads the ways without a match, where `index` is the constant 65535, around the guard). After vrp2 that PHI is a copy of `index_6`, but T2 is outside the loop, and DOM does not put a name of a deeper loop into a use outside it, so the lookup `index_1181 == 65535` finds nothing ("LKUP STMT index_1181 eq_expr 65535"). copyprop replaces the name later; no pass folds after that.

### Summary of round 63

| attempt | size | raw bytes differ | differ outside relocations | lines full / masked | saved | change to 129 |
|---|---|---|---|---|---|---|
| 136 | 4844 | 2690 | 1482 | 80 / 19 | no | `quad.id = quad.id;` behind the arms |
| 137 | 4854 | 3714 | 2419 | 1198 / 1064 | no | local `fourth` set in the arms, `quad.id = fourth;` behind them |
| 138 | 4848 | 2769 | 1577 | 717 / 671 | no | 137 with `quad.id = 0xffff;` at the top of the search loop |
| 139 | 4952 | 3707 | 2439 | 1377 / 632 | no | `if (quad.id != 0xffff && index != 0xffff) break;` |
| 140 | 4942 | 3768 | 2472 | 918 / 614 | no | `if (quad.id != 0xffff) { if (index != 0xffff) break; }` |
| 141 | 4876 | 2774 | 1569 | 112 / 30 | no | `if (quad.id != 0xffff) { if (index == 0xffff) j = 0; break; }` |

**Predictions against results**

| attempt | predicted | found |
|---|---|---|
| 136 | M keeps its statement through 063 | FRE removes the store; as 129 with shifted names |
| 137 | no thread in dom1, vrp2 threads the skipped ways, M and T merged, dom2 threads the rest | first two found; M and T merged too late, the test stays |
| 138 | dom1 threads the skipped ways only, vrp2 threads `wb` into the block on the break edge, `fourth` first in the update order | all found; not calculated and lost: the block order (frequency of T) |
| 139 | T1 and T2 apart | one block, front end folds `&&` |
| 140 | dom1 threads `wb` into T2, vrp2 as 129, dom2 folds T2; block order open | dom1 found; vrp2 loses the range of `id` at the header, T2 stays |
| 141 | dom1 into T2, vrp2 as 129, dom2 folds T2, block order of 129 | all found but the fold in dom2 (loop depth rule of DOM's copy propagation) |

**What is settled.** (1) A statement behind the arms that keeps M apart is not retail's form: with a store of the same value FRE removes it, with a local the value has the lowest name, and when dom1 clears T of the skipped way the frequencies are wrong. (2) Retail's T had the skipped way as predecessor in vrp2, and `id` is stored in the arms. (3) A block of one predecessor on the break path that holds only a test gives the update PHIs and keeps `index` in `fp`; it must have both ways outside the loop (140 against 141). (4) `ch.py`: on the pool of 129, no creation order of the late scalar replacement (5760 orders, pool offsets 0 to 6) meets the chain `cZ < ic < cX < id < dX < cY < dY < dZ` together with the ten corner conditions of `q1.py`; the best orders fail one link and one condition or two links. So the name order is not solvable by the member order alone on the structure of 129; retail's pool or the number of names per scalar differs.

**Inferred statements.** Those of attempt 129 (member order `a, id, c, b, d, ia, ib, ic`, preset `ic(0xffff)`), unchanged. The steering statements of 136 and 139 to 141 are in no saved form.

**Next step**

1. Go on from 141 (`build/r63/f141.cpp`; the change is the one line of the table). Only the fold of T2's test is missing. It folds if the test reads `index_6` itself, that is if T1 holds no PHI of `index`: the PHI comes from the start value `index = 0xffff`, which lets vrp1 thread the ways without a match around the guard. Calculate on the dumps of 141 (064t vrp1, 073t, 075t) a form in which the way without a match carries no constant of `index` into T1 (index without a start value and that way leaving with `continue`, as the coordinator proposed), and check what that does to vrp1's threads and to the frequency of the block that joins the skipped ways (block 133 in the final dump of 129, block 135 at frequency 119 in that of 141). Otherwise look for a test in T2 that vrp2 can decide on the edge from T1 (it decides the `wb` edge already, from the range of the PHI argument).
2. The dead arm `j = 0` is steering. Once the fold works, look for retail's spelling of a test on the break path with both ways outside the loop.
3. Then the name order: the names of T1 differ from 129's in 141 (`cY 264, ic 731, cZ 1040, dX 1096, id 1212, cX 1220, dY 1299, dZ 1303`), so read the pool anew (`q1.lists`) and run `ch.py` on it; expect that the number of names per scalar has to change too.
4. (B) 0x5e6 and (C) 0x1182 were not worked on; both are still wrong in 141.

### Scripts of round 63

`build/r63` holds copies of the scripts of round 62, the sources `f129.cpp`, `f132.cpp`, `f136.cpp` to `f141.cpp` and `notes.txt`. `bash run.sh f141` is `go.sh` with retries when Cygwin fails to fork (no object or no dumps; such runs are no attempts). `bl.py dir pass lo hi [lo hi ...]` prints frequency, predecessors, successors and the last statement of the blocks in the given ranges. `ch.py [offset]` tests every creation order on the pool of 129 against the chain and the corner conditions. The dump directories were deleted.

```python
"""ch.py : every creation order of the late scalar replacement on the pool of 129 (names from position 13 on), tested for the
chain of the in-loop join names  cZ < ic < cX < id < dX < cY < dY < dZ  and for the corner conditions of q1.py (ev)."""
import itertools,sys
S=[722,1089,1091,1233,728,1305,1304,1303,1302,1301,1300,1299,1298,1297,1107,1108,1067,258,1093,1082,1105,1094,1081,1106,738,308,1080,
   1102,1095,1056,1096,1100,263,1223,1221,1219,1217,1215,1211,1207,1222,1220,1218,1216,1214,1210,1206,1132,1048,1077,1078,1213,1209,1205,1212,1208,1073]
off=int(sys.argv[1]) if len(sys.argv)>1 else 0
def run(order,dirs,S):
    H={};T={};k=0
    for g in order:
        subs=[g] if g in('ib','ic','id') else [g+x for x in dirs[g]]
        for s in subs:
            n=4 if (s=='id' or s[0]=='d') else 3
            nm=S[k:k+n]; k+=n
            H[s]=nm[0]; T[s]=nm[2] if s[0]=='d' else nm[1]
    return H,T
def chain(T):
    seq=['cZ','ic','cX','id','dX','cY','dY','dZ']
    return [a+'<'+b for a,b in zip(seq,seq[1:]) if not T[a]<T[b]]
def ev(H,N):
    r={'cZ':H['cZ']>1070,'cY':H['cY']>1057,'cX':H['cX']>1044,'bZ':H['bZ']>1070,'bY':H['bY']>1057,'bX':H['bX']<966,
       'LcZ':N['cZ']<H['cZ'],'LcY':N['cY']>H['cY'],'LcX':N['cX']<H['cX'],'Lci':N['ic']<H['ic']}
    return [k for k,v in r.items() if not v]
res=[]
for order in itertools.permutations(['ib','ic','id','b','c','d']):
    for db,dc,dd in itertools.product(['ZYX','XYZ'],repeat=3):
        H,T=run(order,{'b':db,'c':dc,'d':dd},S[off:])
        c=chain(T); e=ev(H,T)
        res.append((len(c)+len(e),len(c),len(e),' '.join(order),db,dc,dd,c,e))
res.sort()
for r in res[:14]: print(r)
```

## Round 65 (attempts 142 to 145)

Base: attempt 129. Rebuilt unchanged with dumps in `build/r65`: 129 (4844 bytes, 72 / 17 lines), 141 (4876, 112 / 30) and 135 (4862, 361 / 320); all three reproduce the saved figures, none is an attempt. Four of six attempts used, 145 in total.

### Read from the dumps before the first compile

**Why 135 lost the block order.** Not because of the block X on the break path. In 135 the join J behind the loop has the predecessors `[else, natural end, X]`; in 129 and 141 the natural end is first. vrp2 threads every edge into J; the class of the first edge keeps the original block with the frequency of that edge, the other class gets a copy at the chain end. With the else arm first the kept block has 8 for 4. The found code merged with X in front of the latch is not a fault: retail has it there (143).

**What keeps a block on the break path until dom1 (075t).** `quad` and `merged` are in memory until the late scalar replacement (073t). A store to a member of `quad` on the break path is a real statement until 073t, a copy from then on and dead after dom1 has propagated it (dce2, 079t). The other candidates leave nothing: a user label (`goto found;`: the block is a forwarder), an early inlined search function with `return` (the value is a PHI argument, the return block a forwarder; with its own `return 0` the predecessor order comes out `[X, natural end, guard]` by calculation, not compiled), a late inlined one (merged in the callee), `isQuad()` (one expression), the empty destructor of `p`, `q`, `r` (none), `do { } while (0)` (no block on the break path), a flag (constant PHI argument). A sign conversion is a statement too (135, 145).

**Idea (2), `index` without start value and `continue`.** Not compiled. In 129 every way reaches the guard `index != 0xffff` at the profile (frequency 87, convexity part 62 = 72 percent; vrp1 threads the constant ways later and leaves the 62). With `continue` only the three matching ways reach it (6 + 4 + 3 = 13, convexity part about 9), and the code from 0x928 to 0xd60, which is retail's with 62, is laid out with another weight. It also adds a join in front of the latch (one more PHI name per scalar).

### Attempts

| attempt | bytes | raw | outside relocations | lines (all / masked) | saved | form |
|---|---|---|---|---|---|---|
| 142 | 4858 | 3680 | 2395 | 407 / 332 | no | 129 with member `int other;` (last), `quad.other = j; break;` and `merged.push_back(quad.other);` |
| 143 | 4840 | 1741 | 606 | 61 / 13 | `-form143.patch` | 129 with member `int other;` and `quad.other = j; break;`; `merged.push_back(j)` stays, the member is never read |
| 144 | 4820 | 4158 | 2827 | 1175 / 466 | no | 129 with a list of `int`, `unsigned int neighbour;`, `{ neighbour = j; break; }`, else arm `neighbour = 0;`, `merged.push_back(neighbour);` (the specialisation of `push_back` was left for `unsigned int`: my mistake, no test) |
| 145 | 4804 | 3481 | 2213 | 537 / 198 | no | 144 with the specialisation of `push_back` for the list of `int` |

**142.** Predicted: X from 063t to 078t, dom1 threads `wb` into X ("68 --> 73 to 152"), the copy dies in 079t, no test of the index and no dead arm. All held. Not predicted and lost: the predecessor order of J, `[else, natural end, X]` as in 135.

**The rule for the predecessor order of J** (read from 013t, 025t and 028t of 129, 135, 142, 143, then calculated):

1. The break and the natural end both jump to the break label of the loop. With an else arm that label is a block of its own in front of J: J = `[BL, E]`, BL = `[x, n]`. Removing the forwarder BL appends `x`, `n` to J and the last edge takes BL's place: `[n, E, x]` (013t of 129, 142, 143). Without an else arm the break label and the end label of the `if` are one block and J = `[guard, x, n]` in block order.
2. The early inliner splits J in front of its first statement when that is an inlined call (here `operator-` of the first side). The head is empty. If J has no PHI at that time, the head is a forwarder, and removing it turns `[p0, p1, p2]` into `[p1, p0, p2]` (same rule). With a PHI in J the head stays and the order is kept.
3. The first predecessor must be the natural end (frequency 4).

So `[n, E, x]` needs the else arm and a PHI in J in 025t to 028t. 129 and 143 have the PHI of `j` (`int j;` in front, `else { j = 0; }`, `merged.push_back(j)` behind the loop: the temporary of the conversion is passed, `j` stays an SSA name). 142 has none (`j` is dead behind the loop, `quad.other` is in memory). 135 and 121 have none because the local passed to `push_back` by reference is in memory until 032t. 119 and 120 have no else arm. `merged.push_back(j); break;` in the loop, the natural reading of the block X, cannot keep the order by this rule: `[guard, x, n]` becomes `[x, guard, n]` (found class keeps the original block), with an else arm `[E, n, x]`. Not compiled again (119 measured it on the base of 106).

**143.** Predicted: the PHI of `j` keeps `[natural end, else, X]`; the store lives until 073t and dies in 079t without a PHI of its own, so the names of 073t are those of 129; dom1 threads `wb` into X; size 4840 to 4848; the order of the exit copies not right. Result: 4840 bytes, 61 / 13 lines, pool and names of the join inside the loop equal to 129 (`names.py`), 471 buckets. The found code (conversion of `j`, `push_back`) stands in front of the latch, behind the exit copies of `wb`, as in retail. Differences left:

- 0x5e6 `sl`/`r8` (B), with the same exchange at 0xa5e / 0xa66, 0xd78 / 0xd7a and 0x10d8;
- the exit copies: `wb` (0xd62) `cX', id, cZ', ic'` for retail's `id, cX', ic', cZ'`; `wa`/`wc` (block of the test of `ic`) `dZ, dY, id, cY, dX` for retail's `dZ, dY, cY, dX, id`; 0xa52 to 0xa78;
- the slots 20 / 36 at 0xe66, 0xeaa, 0xfc0, 0xfca and 52 / 20 at 0x1182 (C); 0x1012, 0x1200 to 0x1218; 0xd8a (`finish` at sp+88 is loaded a second time for the store).

**144, 145.** A local whose type differs from the element type in signedness holds a conversion in X and is an SSA name with a PHI in J; with the loop variable `int` that is a list of `int` and `unsigned int neighbour` (retail's compare of `i` with the element at 0xac also reads as a list of `int`). 144 was no test: the unit's specialisation of `push_back` is written for `unsigned int`, so the generic one was used and the growth was a call. 145 has the predecessor order and every thread of 143 (dom1 "68 --> 73 to 152", vrp2 "72 --> 75 to 158"), but the code differs from 0x438 on (other registers for the counters of the search loop, the blocks at the latch in another order), 36 bytes short. Refuted on this base; the cause was not followed (`j` is dead behind the loop in this form).

### Names (idea 3)

The copies leave SSA in the reverse order of the PHIs of X, and those rise with the names of the join inside the loop, so the chain of round 62 holds on the structure of 143 as written. One link is not needed: `dY` is read by the copy of `cY`, so the elimination graph emits `dY` in front of `cY` whenever `dY` is below `cY`; needed is `cZ < ic < cX < id < dX < cY < dZ` and `dY < dZ`.

The list in `ch.py` of round 63 is not the list of 129. The real one (`q1.lists`, 129 and 143 equal), from position 13 on: 718, 1089, 1091, 1233, 729, 1305, 1304, 1303, 1302, 1301, 1300, 1299, 1298, 1297, 1083, 1087, 1056, 1093, 1094, 1105, 1081, 1095, 1106, 1080, 739, 301, 1107, 1103, 1096, 1057, 1097, 1101, 263, 1223, 1221, 1219, 1217, 1215, 1211, 1207, 1222, 1220, 1218, 1216, 1214, 1210, 1206, 1132, 1048, 1077, 1078, 1213, 1209, 1205, 1212, 1208, 1073, 10, 617, 610, 603, 596, 9. Recalculated on it (`ch2.py`, `ch3.py` with the relaxed link, `pool143.py`):

- 143 (`ib, ic, d, b, c, id`): three links fail (`cZ < ic`, `cX < id`, `id < dX`), no corner condition.
- No creation order meets chain and corner conditions; the best fail one link and one condition, or two links.
- One extra scalar with 1 to 14 PHI names at any place: best one failure (for example `ib, t, d, b, c, ic, id` with three names fails `id < dX` only). Two extra scalars with 1 to 6 names each: no full solution.
- A member `other` that is read has three PHI names and is created first (142): three links and four corner conditions fail with the member order of 129.

So conclusion (4) of round 63 stands on the real list: the pool of retail differs from that of 129 / 143, and the dead store of 143 does not change the pool.

### Inferred statements

Those of attempt 129 (member order, preset `ic(0xffff)`, `int j;` in front of the test with `else { j = 0; }`, the four sides in front of the test of `quad.id`). New in `-form143.patch`: the member `other` and the store `quad.other = j;`, marked there as steering. Not retail's spelling: a store that is never read.

### Next steps

1. A natural statement on the break path. It must (a) be a real statement in 063t to 075t and leave no code, (b) leave a PHI in J in 025t to 028t or a first statement of J that is not an inlined call, (c) keep the else arm or another block between the break label and J. `merged.push_back(j); break;` meets (a) only with a J whose head survives; test it with a first statement behind the loop that is not an inlined call, once a natural content of the else arm is known.
2. The pool. With X in place every exit copy is decided by the names of 073t. Read the pool of each new form with `q1.lists` and run `ch3.py` on it before judging the form by its listing.
3. (B) and (C) are unchanged by 143 (471 buckets, the same six replaced expressions as 129 in `hs.py`).

### Tools of this round

`build/r65` holds the sources `f129.cpp`, `f135.cpp`, `f141.cpp`, `f142.cpp` to `f145.cpp`, `f143s.cpp` (143 with the marking comments; same listing), `notes.txt` with the predictions as written before each compile, and the scripts of round 63 (`bash run.sh f143`). New: `bs.py dir pass lo hi` (blocks with frequency, edges and statements), `ph.py dir pass block...` (PHIs of `quad$` and `j` in the blocks; replaces the copy of round 62), `jq.py dir pass...` (predecessors of the join behind the search loop), `jp.py dir` (the block X and the latch pass by pass), `ch2.py [pool] [not]` (creation orders with one extra scalar on a pool file), `ch3.py` (the same with the relaxed link). The dump directories were deleted.

## Round 67 (2026-12-26, r67-w3): attempts 146 to 149, 149 in total, parked

Attempt 143 was rebuilt unchanged first (4840 bytes, 61 / 13 lines, raw 1741 / 606; no attempt). All forms use `-finline-limit=186`. The unit in `src` is unchanged and no linked run was made. Every prediction was written to `build/r67/notes.txt` before its compile.

### Attempts

| attempt | bytes | raw | outside relocations | lines (all / masked) | saved | form |
|---|---|---|---|---|---|---|
| 146 | 4840 | 1741 | 606 | 61 / 13 | no (inside 149) | 143 with a local `struct STriangle { vector3df pointA, pointB, pointC; }` for the three corners of the neighbour in place of `p`, `q`, `r`, and `const vector3df edges[4] = { ... }` passed to `isThinQuad(const vector3df*)` in place of four locals |
| 147 | 4840 | 1732 | 597 | 54 / 13 | no | 146 with a member `unsigned short rd;` (members `a, c, id, b, d, rd, ia, ib, ic`, constructor `id(0xffff), rd(0xffff), ic(0xffff)`), `quad.rd = quad.id - firstVertex;` and `quad.rd` in the two `SCollisionVertexIndex(...)` |
| 148 | 4872 | 3732 | 2423 | 609 / 439 | no | 143 without the local `index`: the three arms store `quad.id = indexAt(...)`, the guard reads `quad.id`, every rejecting way stores `quad.id = 0xffff` |
| 149 | 4840 | 1729 | 594 | 53 / 16 | `-form149.patch` | 147 with the member order `a, id, rd, c, b, d, ia, ib, ic` |

**146.** Predicted: listing unchanged, 49 PHIs, 9 names of S left. Held: the listing is that of 143. The pool differs only in the names of the two runs of dead virtual PHIs (one aggregate `tri` and one `edges` for three and four). So the number of local aggregates of the neighbour and of the sides does not move the names of the quad; this spelling is neither supported nor refuted.

**147.** Predicted: creation order `ib, ic, rd(1), d, b, id(3), c` and every name; held. The `wa`/`wc` exit (0xa52 to 0xa78) is retail's but for `sl`/`r8`. Not predicted: the latch (0xb76 / 0xb78) loads `ic` before `cZ` and the `wb` exit (0xd62) has `ic` and `cZ` exchanged; 143 has both right. This showed the fault in the chain.

**148.** Predicted: `quad$id` is one partition from the arms to the `wb` exit and lives in `fp`. Failed: `quad$id` has PHIs in five blocks, 62 PHIs in all, the code behind the guard is laid out differently from 0x51e on, the slots 84 / 88 / 92 move. The arms do not store to `quad.id`.

**149.** Predicted: creation order `ib, ic, d, b, c, rd(1), id(3)`, names of the join inside the loop `ic 741 < id 1058 < dX 1066 < cX 1083 < cZ 1107 < cY 1113 < dZ`, latch as 143 and `wa`/`wc` exit as 147 (both retail's), `wb` exit wrong in the place of `id` only, about 50 lines. Held (53 lines; `dZ` 1294 for 1293). Differences left:

- (B) 0x5e6 / 0x5ea, 0xa5e / 0xa66, 0x10d8 / 0x10da: `sl`/`r8`;
- the `wb` exit 0xd62 to 0xd7e: ours copies `cZ` (sp+44 to sp+28) first and then stores `id` to sp+44; retail stores `id` to sp+16 first. `id` shares the slot of `cZ` because its copy stands behind that of `cZ`; so also 0xa78 and 0x1026 (sp+44 for retail's sp+16). These are one cause: `cZ < id`;
- 0xd8a to 0xd90 (`finish` loaded a second time), the slots 20 / 36 at 0xe66, 0xeaa, 0xfc0, 0xfca and 52 / 20 at 0x1182 / 0x1192 (C), 0x1012 / 0x1018, 0x1200 to 0x1222, a `nop` at 0x10b2, the clone name at 0x12d4 (stand-in).

### The chain, corrected

The chain `cZ < ic < cX < id < dX < cY < dZ` of rounds 62 and 65 was read from the `wa`/`wc` exit and from an assumed order of the `wb` exit. Three places of retail fix the names of the join inside the loop (T1), each seen right in a compiled form:

- latch 0xb76 (143, 149): the PHIs of the latch block rise `ic < cZ < cY`;
- `wa`/`wc` exit 0xa52 (147, 149): copies `dZ, dY, cY, dX, id`, so `id < dX < cY < dZ` and `dY < dZ`;
- `wb` exit 0xd62 (143: `ic 729 < cZ 1096 < id 1215 < cX 1221`): copies `cX, id, cZ, ic`, so `ic < cZ < id < cX`. The pre-sched2 RTL (`195r.split4`) of 143 and 147 shows that the stores follow the tree order; retail's order of the stores (sp+24, sp+16, sp+8, sp+28, sp+4) is 143's.

Together: **`ic < cZ < id < dX < cY < dZ`, `id < cX`, `dY < dZ`**, with the ten corner conditions as before. 143 fails `id < dX` only, 147 fails `ic < cZ` only, 149 fails `cZ < id` only. The chain needs `cZ < dX`; with the creation order `d, b, c` the pool of 143 / 146 gives `dX` (1056 / 1066) below `cZ` (1096 / 1107), so no place of `id` can help there.

Searches (`build/r67/srchc.py`, `srch2c.py poolfile H1 nt lim [free]`, `gen2.py`; fixed: `ic` before `b` before `c`, `b` and `c` as Z, Y, X; free: places of `ib`, `id`, `d`, direction of `d`, 3 or 4 names for `d` and `id`, extra scalars with 1 to 6 names, start of the pool moved by -3 to 3):

- real pools of 143 and 146, start not moved: no solution with 0, 1 or 2 extra scalars, also with every order free and one extra scalar.
- pool of 146 with the start two names earlier (the three scalars of `merged` take 11 names, not 13): `ic, t(2), id, d, b, ib, c` and with two extras `ic, t(6), d, b, ib, c, t(3..6), id` and others. Nothing compiled gives that start.
- generated pools (`gen.py`: `h(5) + S-left(s) + 19 dead PHIs + run + run + 4 + run + run + tail`, fits 143 and 146 exactly; s 0 to 15, 1 to 3 and 0 to 5 dead aggregates): only `ib, ic, id, b, d, c` with `d` as X, Y, Z, s = 0 and two inner aggregates, which breaks the fixed order of `d`.
- solid links only (latch and `wa`/`wc`): `ib, ic, d, b, c, t(1), id` on the pool of 146; this is attempt 149.

So retail's pool differs from that of 143 / 146 / 149 in more than the quad's scalars: either `merged` has two PHI names fewer in front of the quad, or `d` is created behind `b`, or the dead runs differ. The member `rd` only moves `id` and is not evidence for retail's struct.

### Inferred statements

Those of `-form143.patch`. New in `-form149.patch`, marked there: the member `rd` with its preset and the store `quad.rd = quad.id - firstVertex;` (steering, no evidence), `STriangle` and the array `edges` (no effect on the listing, not needed).

### Next steps

1. The start of the pool. Find what gives `merged$_M_start`, `_M_finish`, `_M_end_of_storage` 11 names for 13 in 073t (143: 5, 4, 4): one PHI block fewer for `start` and one for `finish` or `end`, for example a list that is not grown on one way, or the unmap / free of `merged` at another place. Calculate with `srch2c.py` before compiling; `ic, t(2), id, d, b, ib, c` then needs one extra scalar with two names in front of `id` and `ib` created behind `b`.
2. Or `cZ < dX` by another way: `d` created behind `c` (first access of `d` before that of `c` and `b`), with the corner conditions recalculated.
3. (B) and (C) are unchanged by 146 to 149.

### Tools of this round

`build/r67` holds `f143.cpp`, `f146.cpp` to `f149.cpp`, `f149s.cpp` (149 with the marking comments, same listing), `f149lf.cpp` (the same with LF, source of the patch), `notes.txt`, the scripts of round 65 (`bash run.sh f149`), and new: `srch.py` / `srchc.py` (model of the names of 073t for a creation order on a pool), `srch2c.py`, `gen.py` / `gen2.py` (pool generator and search over generated pools), `lt.py dir pass` (PHIs of the joins), `pool143.py`, `pool146.py` (the real pools and the names of the thresholds).

## Round 68 (2026-12-26, r68-w3): attempts 150 and 151, 151 in total, parked

Attempt 143 was rebuilt unchanged first in `build/r68/f143` (4840 bytes, 61 / 13 lines, raw 1741 / 606; no attempt). Two of six attempts were used; the other four were left, because no further form had a calculated prediction. All forms use `-finline-limit=186`. The unit in `src` and `config` are unchanged and no linked run was made. Every prediction was written to `build/r68/notes.txt` before its compile. Subject of the visit: `merged` and the joins around it, because round 67 found solutions only when the pool of the quad starts two names earlier.

### Step 1: the 13 PHIs of `merged` in 073t of attempt 143 (`mp.py f143 073t.sra`)

The late scalar replacement creates `_M_end_of_storage`, `_M_finish`, `_M_start`, in this order, each in block order.

| block | what it joins | end_of_storage | finish | start | why |
|---|---|---|---|---|---|
| 79 | the two ends of `merged.push_back`: in place (78) and grown (87) | 1240 | 1 | 1365 | the grown way changes all three |
| 110 | the quad way behind `isThinQuad` (146) and the triangle way (109); the block of `quad.ia -= firstVertex` | 1226 | 1228 | 1366 | one way has pushed, the other not |
| 124 | every `continue`, the thin quad and the two ends of the list push; test `count > i` | 1074 | 426 | 1367 | |
| 125 | loop header as copied by 070t: latch (124) and entry (3) | 768 | 4 | 1361 | |
| 127 | exit: latch (124) and the zero-trip edge of the entry (3) | | | 3 | only `start` is live behind the loop (the free) |

### What the top of the free list is (`nd2.py f143 069t.tailr2 070t.ch`, `wn2.py`)

The 13 names are not names of `merged`: they are the top of the list of released names, which the header copy pass (070t.ch) leaves behind. That pass releases the header PHIs of the three loops it copies (outer loop: `MPT` 1240, `lengths` 1226, `quad` 1074, `merged` 768, `i` 1; search loop: `MPT` 1228, `quad` 426, `j` 4; loop over `merged`: `k` 3) and four names that it took from the list and gave back (1365, 1366, 1367 with the outer loop, 1361 with the loop over `merged`; before that they were names of dead side stores). The list, top first: outer 5, search 3, the 4 names given back, `k_3`, then S (718, 1089, 1091, 1233, 729: single-argument PHIs of the two loops of `isThinQuad`, then the falling run of dead-store names 1305 ...).

So "two names earlier" has two readings: `merged` takes 11 names, or two more names lie above `k_3` and `merged` still takes 13. In both the quad starts with [1361 (high), 3 (the old `k_3`, very low)]. `ed.py` and `fr.py` (pool edits without an extra scalar, classes of names) show what the solutions have in common: `ic` is created first and takes [high, low, x], so the join inside the loop of `ic` gets a name below that of Z of `c` (263 / 275), and `id` follows. On the pool of 143 a solution also needs one more name at place 31 or 32 and the order `ic id ib d b c`; on the pool of 146 two names fewer at places 2 to 5 (the single-argument PHIs 1099 and 1101 of the constructor loop of `sides[4]`), or the extra scalar `t(2)` of round 67. With `merged` at another place of the creation order (`mo.py`, 10 to 14 names) there is no solution.

### Step 2: candidates around `merged` (PHI count calculated on the CFG of 143; the listing is retail's)

| candidate | PHIs | what the listing shows |
|---|---|---|
| search in front as flag and `continue`, bool function, `goto`, `k` tested behind the loop | 13 (reads only) | index `k` in r3, count in r7, byte size at sp+52, header copied with two found targets (0xbe to 0xb2a, 0xcc to 0xab8): an index loop. `std::find` or iterators would walk a pointer |
| flag declared in front of the loop over `i` | 13 | a flag that is live at the header would need a test behind the first loop; retail has none (0xd4) |
| thin test in front of the push | 13 | the push (0xd80) stands in front of the lengths of `isThinQuad` |
| one common `if (skip) continue;` | 13 (vrp1 threads the flag, same joins) | no test of a flag |
| the four triangle tests joined or nested | 13 (all go to block 124) | |
| the two arms of `normal.Z` | 13 (both end in block 124) | |
| `vector<int>`, `reserve()`, `clear()` | | 121 and 145 refuted `int`; the entry (0x66 to 0x90) holds only zero stores, no call |
| destructor at the end of the function | 13 | retail frees `merged` in front of both unmaps (0xa62) |
| quad test of the tail threaded before 073t (needs a flag PHI in block 110) | 10 | the tail is copied either way (0x262e, 0x281c); a plain `const bool` is threaded by dom1 only, as now |
| `TriangleVector merged; if (count > 0) for (...)` (G1) | 13 | 0x92 `cmp r0, #0; bgt; b 0xa6e` |
| `if (count > 0) { TriangleVector merged; for (...) }` (G2) | 12 | the same; the zero stores of `merged` stand behind the branch (0x9a, 0xa4, 0xa6) |

No candidate gives 11. G1 and G2 have the habit of the matched reader `CreateCollisions(void*)` of this file for them (`if (size > 0)` in front of its `for`) and the guard `if (i < count - 1)` of this function. G2 was compiled.

### Attempts

| attempt | bytes | raw | outside relocations | lines (all / masked) | insn lines in `146r.gcse1` | saved | form |
|---|---|---|---|---|---|---|---|
| 150 | 4856 | 3397 | 2144 | 460 / 423 | 1873 | no | 143 with `if (count > 0) {` in place of the bare block around `merged` |
| 151 | 4812 | 3939 | 2606 | 532 / 187 | 1876 | no | 143 with `int j;` declared at the top of the function (beside `normal`) and the else arm `quad.id = 0xffff;` in place of `j = 0;` |

**150.** Predicted: the outer header holds only its test, so vrp1 threads the entry edge through it and the loop is bottom-tested from 064t on; the header copy pass copies only the search loop and the loop over `merged`; `merged` has 12 PHIs (no exit PHI); the pool is another one; the frequencies of the loop fall against the entry block. All held. Refuted twice. (1) Block order: the entry block has frequency 119 for 87 (estimate 73 percent of `count > 0` in place of the 91 percent of the copied header test), the two cold blocks of the unmaps 9 and 10 for 6 and 7, and the second one stands in line at 0x560 where retail has it at 0x10a6. The first 0x52c bytes are retail's. G1 has the same frequencies, so it was not compiled. (2) Pool: the header copy pass takes far fewer names, so the quad gets the falling run 1366 ... 1297; no creation order fails fewer than three conditions on it (`s150.py`). `sl`/`r8` and 52 / 20 at 0x1182 are unchanged.

**151.** From the list above: one more header PHI of the outer loop puts more names above `k_3`. `j` is the candidate with a natural spelling: declared at the top like `normal` (which retail keeps from the entry on, zero stores at 0x8c to 0x90), without a value, and not set on the way without a search. Predicted: six outer header PHIs, 10 released header names and 5 names given back, the quad starts with [given back, `k`]; the PHI of `j` in the join behind the loop keeps the predecessor order; the listing gets worse because every name moves. Half right: six header PHIs and 10 released names, but still 4 names given back, so the quad starts with [`k` (7)] only: one name earlier. S also gets one more name (720) at place 1. Refuted by the listing: `j` lives across the outer loop and is copied at the latch (0x438 `adds r7, r5, #0`, 0x446 `adds r5, r7, #0`), `i + 1` and the offset move to `fp` and r9, and the `continue` blocks at 0x438 lose their order as in 117, 126, 128 and 134. The first 0x438 bytes are retail's. On its pool no creation order meets the condition (best: one failure, `s151.py`).

### What is settled

- The 13 PHIs of `merged` follow from joins that the listing fixes (push in front of the thin test, one tail for quads and triangles at 073t, a top-tested `for`). `merged` with 11 PHIs has no natural form; 12 needs a guard in front of the loop, which the block order of the function's end refutes (150).
- No explicit `if (count > 0)`: retail's entry test is the copied header test (91 percent).
- No scalar besides `i` is carried round the outer loop in retail: it would be copied at the latch (151). More names above `k_3` can then only come from virtual header PHIs (aggregates with their own virtual operand, like `lengths`: not address-taken by a call or a pointer, written in parts and read with a variable index), which cost no code, or from the names the header copy pass gives back.
- The rule for the names given back (3 with the outer loop, 1 with the loop over `merged`) is not "one per header PHI that is dead behind its loop": `j` in 151 is dead behind the loop and got none.

### Open rows of 143, unchanged

`sl`/`r8` at 0x5e6 (lines of `insn`, `jump_insn` and `call_insn` in `146r.gcse1`: 1873 in 143, 1873 in 150, 1876 in 151; the earlier sections give 1885 for 143 by another count, so only the differences compare; 151 has three more, but its code differs there), slots 20 / 36 at 0xe66 and 52 / 20 at 0x1182, the exit copies (`id < dX` fails).

### Inferred statements

Those of `-form143.patch`; nothing new is saved. The else arm `quad.id = 0xffff;` and `int j;` at the top (151) and the guard `if (count > 0)` (150) are refuted and in no saved form.

### Next steps

1. Find the rule for the four names that the header copy pass takes and gives back (read `tree-ssa-loop-ch.c` and the SSA update against `nd2.py` on 143 and 151: 143 has 1365 to 1367 and 1361, 151 has 1366 to 1368 and 1362). Two more of them, with no new header PHI, give the start [high, `k_3`] without any change of code.
2. Or one more aggregate with its own virtual operand that is live at the outer header (two would be needed if none is given back for it): look at which locals of `isThinQuad` and of the triangle arm can be such arrays. `sides[4]` is not one because its constructor loop writes through a pointer.
3. The start alone is not enough on the pools of 143 and 146: `ic` must also be created first (as it is without the preset `ic(0xffff)`, attempt 125) with `id` next, and the two single-argument PHIs of the constructor loop of `sides[4]` (places 1 and 2 of S) must go or the list must hold one name more at place 31. Read the pool of every new form with `qp.py` and search with `s151.py` before judging it by its listing.

### Tools of this round

`build/r68` holds the scripts of round 67, `f143.cpp`, `f150.cpp`, `f151.cpp`, `notes.txt`, and new: `mp.py dir pass` (PHIs of `merged` per block), `qp.py dir` (PHIs of `merged` and the quad per scalar, and the pool in creation order), `nd2.py dir passA passB` (names released and new between two dumps), `wn2.py dir name...` (last definition of a name in front of 073t), `hp.py` (all PHIs of given blocks), `uf.py` (frequencies of the end blocks), `ed.py pool` (pool edits that admit a solution), `fr.py pool nt` (front names by class), `mo.py pool` (`merged` at another place of the creation order), `pool150.py`, `pool151.py`, `s150.py`, `s151.py`. The dump directories were deleted.

## Round 69 (2026-12-27, r69-w1): attempts 152 and 153, 153 in total, parked

Attempt 143 was rebuilt unchanged first in `build/r69/f143` (4840 bytes, 61 / 13 lines, raw 1741 / 606; no attempt). Two of six attempts were used; the other four were left, because no further form had a calculated prediction. All forms use `-finline-limit=186`. The unit in `src` and `config` are unchanged and no linked run was made. Every prediction was written to `build/r69/notes.txt` before its compile. Subject of the visit: the coordinator's idea that local aggregates declared in front of the outer loop add header PHIs of virtual operands and so put two more names on top of the free list.

### Step 1: the rule for the top of the free list (`070t.ch` with `-details`, "SSA replacement table"; no compile)

The header copy pass copies loop 1 (outer), then 3 (search), then 2 (loop over `merged`). For a header H with n PHIs it takes n names for the PHI copies in H' (the copy in front of the loop), one name for each new PHI at the entry of the body, and one more at the exit join for a value that is live behind the loop (outer loop: `merged` and `MPT`). The cleanup behind the pass merges H' into the preheader and H into the latch and releases their single-argument PHIs, in rising index of the block that absorbs them and inside one block in PHI order. In 143:

| released, in this order | absorbing block | names |
|---|---|---|
| outer H' copies | 3 | 729 (i'), 1233 (merged'), 1091 (quad'), 1089 (lengths'), 718 (MPT') |
| header of the loop over `merged` | 5 | 3 (`k_3`) |
| its H' copy | 6 | 1361 |
| search H' copies | 16 | 1367 (j'), 1366 (quad'), 1365 (MPT') |
| search header | 76 | 4 (`j_4`), 426 (quad), 1228 (MPT) |
| outer header | 126 | 1 (`i_1`), 768 (merged), 1074 (quad), 1226 (lengths), 1240 (MPT) |

Read from the bottom this is the pool of 073t: 1240, 1226, 1074, 768, 1, 1228, 426, 4, 1365, 1366, 1367, 1361, 3, 718, 1089, 1091, 1233, 729, then the names that dce1 (065t) released (1305 down to 1297 are the zero stores of the constructors of `p`, `q`, `r`). This corrects round 68 in two places: the "four names given back" are the H' copies of the search loop (3) and of the loop over `merged` (1), not names of the outer loop; and the first five names of S are the H' copies of the outer loop. Consequences:

- one more PHI at the outer header: one name more on top and one more in the head of S (attempt 151 shows exactly this: one name earlier and 720 at place 1);
- one more PHI at the search header: two names more on top, S unchanged in front, two names fewer in the run behind its head (the pass takes two more);
- one more statement with a result in a copied header (the size of `merged` in the header of the first loop gives 11): one name fewer in that run.

### Step 2: which aggregates have a header PHI at 069t (dumps of 143: 033t, 058t.alias, 061t, 065t)

| local | 033t.esra | 058t.alias | 069t | why |
|---|---|---|---|---|
| `merged`, `quad` | address taken (`_M_insert_overflow`, `transformVect` are still calls) | own operand | own operand, PHI at the outer header (`quad` also at the search header) | members with different stores on joined ways; FRE cannot forward those loads |
| `lengths` | variable index | own operand | own operand, PHI at the outer header | variable index |
| `ab`, `ac`, `bc`, `center`, `other`, temporaries of the operators | split (address not taken) | none | none | scalars from 033t on |
| `p`, `q`, `r`, `sideAB` to `sideDA` | address taken (`transformVect`, `isThinQuad` are inlined late) | own operand, PHIs at the search and outer header (`p_1073`, `p_1207`) | gone | FRE forwards every load (it walks stores that do not alias and PHIs with one reaching definition), dce1 deletes the stores and the PHIs at 065t: these names lie far below those of the header copy pass |
| `normal`, `sides`, `abSquare`, `acSquare`, `bcSquare`, temporaries of `normalize` and of the two pushes | | addressable (`normalize` is a call; the constructor loop of `sides[4]` walks a pointer; `std::min` takes references) | in `MPT.1265` | one partition for everything addressable |

The virtual PHI at a header comes from a partial store in the loop, not from the scope of the declaration: `quad`, declared in the loop, has one, and `p`, declared in the search loop, had one at both headers until 065t. So the number of header PHIs added at 069t by declaring a local in front of the outer loop is 0 for every candidate (`quad`, `ab`, `ac`, `bc`, `center`, `p`, `q`, `r`, the sides, plain locals). `vector3df()` writes three zeros; in front of the loop these stores are dead for every candidate, which agrees with retail's entry block (0x8c to 0x90: only the zeros of `normal`; 0x9a to 0xa6: the start values of `merged`, `i` and the offset). A new operand at 069t needs all three: address taken at 033t or a variable index, not addressable at 058t, and a load that FRE cannot forward (a member stored differently on joined ways, a variable index, a copy of the whole aggregate). No local of this function besides `quad` and `lengths` is such, and no natural one was found (`sides` must stay addressable: with it in the partition 143 reloads the elements behind every `sqrt`, and that code is retail's but for the slots 20 / 36).

### Step 3: the order of the late scalar replacement (new)

073t instantiates the aggregates in the order of their declarations (`merged`, `quad`, `lengths`: DECL_UID) and the SSA update creates the PHIs in that order; inside one aggregate the order is the reverse of the first references in the function (this is what the member order and the preset `ic(0xffff)` steer). So a quad declared in front of `merged` is served first and takes the top of the pool, which holds the three lowest names (`i_1` at place 4, `j_4` at place 7, `k_3` at place 12).

### Step 4: calculated pools (no compile)

`fam.py`, `fam2.py`, `srch3.py`, `srch4.py`, `srch5.py` put creation orders on pools edited by the rule of step 1: one or two more PHIs at the search header, one or two at the outer header with any class of name, 12 names more to 9 names fewer in the run (statements in the copied header of the first loop), the quad served first with 0 to 2 more PHIs per scalar, and the quad starting at every place 0 to 19 of the whole pool. No creation order meets the whole condition (`ic < cZ < id < dX < cY < dZ`, `id < cX`, `dY < dZ`, ten corner conditions) on any of them, with or without one extra scalar; the single hit of `fam.py` needs `c` created in front of `b`, which the registers at 0xa40 and 0xffa exclude.

### Attempts

| attempt | bytes | raw | outside relocations | lines (all / masked) | saved | form |
|---|---|---|---|---|---|---|
| 152 | 4832 | 2755 | 1554 | 89 / 20 | no | 143 with `SCollisionQuad quad;` behind `normal`, in front of the block of `merged`, and `quad = SCollisionQuad();` at its old place |
| 153 | 4844 | 4303 | 2948 | 1605 / 1269 | no | 152 with `quad.id = 0xffff;` in place of `quad = SCollisionQuad();` |

**152.** Predicted: no new header PHI (outer 5, search 3); the quad instantiated first, its PHIs on the top of the pool; creation order `ib, ic, d, b, c, id` with `a` last; no code for the constructor in the entry block; one more PHI per scalar. All held but the last (3 and 4 PHIs per scalar as in 143). The block order and the entry block are those of 143. The quad takes the top exactly as step 1 lists it: `ib` 1259, 1245, 1093 (outer header: MPT, lengths, merged), `ic` 443, 1, 1247 (outer header: quad, `i_1`; search header: MPT), `dZ` 580, 4, 1401, 1402, `dY` 1403, 1397, 3, 735, and so on (`pool152.py`). Names of the join inside the loop: `ic` 1, `cZ` 1106, `id` 756, `dX` 1252, `cY` 1113, `dZ` 1401, `cX` 1114, `dY` 3. `ic` is the lowest without any steering, but `cZ < id` and `dX < cY` fail, and X of `b` gets a high name, so the comparisons at 0xaea, 0xbea, 0xbf6 and 0xc26 are wrong again. No creation order meets the condition on this pool, at any start and with 0, 1 or 2 extra scalars (`srch3.py`, `srch5.py`, `srch6.py`, `fam3.py`). `sl`/`r8` at 0x5e6 and the slots 20 / 36 / 52 are unchanged.

**153.** Predicted: the block behind the test of `isMerged` holds the store, the index reads and the first call of `transformVect` with no constructor label in front, so the edge gets the call estimate and the block order is lost (rows of 111, 122, 124); `d` is live at the outer header until the sink pass and gets more PHIs. Held: the listing differs from 0x10 on (slots) and at the index reads (0xb8); `d` has 6 PHIs per scalar. So the reset of a quad that lives across the loop cannot be a plain statement, and the question whether dom1 still threads the `wb` arm does not arise for that spelling. With the temporary (152) dom1 threads it as in 143 and the store on the break path is still needed (its block does not depend on the scope of the quad).

### What is settled

- The idea of this round is refuted by calculation: the place of a declaration adds no header PHI. Two names more on top need one more PHI at the search header (or two at the outer header, which also change the head of S), and each needs an aggregate with joined partial stores in that loop, or a scalar that is carried round it (151: costs a copy at the latch).
- The quad is declared in the loop, behind `merged`: served first (152) its X of `b` is wrong and no order fits; reset by a statement (153) the block order is lost.
- The pools of 143 and 152 admit no solution under any edit that the rule of step 1 allows. Retail's pool therefore differs in the names that dce1 releases (the part of S behind its first five names), that is in the statements that are dead at 065t, not in the header PHIs.

### Open rows of 143, unchanged

`sl`/`r8` at 0x5e6, the slots 20 / 36 at 0xe66 and 52 / 20 at 0x1182, the exit copies (`id < dX` fails).

### Inferred statements

Those of `-form143.patch`; nothing new is saved. `SCollisionQuad quad;` in front of the loop with `quad = SCollisionQuad();` or `quad.id = 0xffff;` in the loop (152, 153) is refuted and in no saved form.

### Next steps

1. The part of S behind the outer H' copies is the list of dce1 (065t), newest first. Replay it from `065t.dce1` with `-details` (the "Deleting" lines in order give the released names) and from the names the header copy pass takes, so that S can be calculated for a form without a compile; then search for the dead statements (zero stores of constructors, forwarded loads) that retail's pool needs. `fam2.py` shows that shifting this list by -12 to +9 names is not enough on its own, so the order inside it must differ.
2. One more PHI at the search header gives the start [`k'`, `k_3`] with the head of S unchanged; calculate first whether any natural aggregate of the search loop can have joined partial stores (the quad is the only one today).
3. Use the order of declarations as a tool: every aggregate that 073t splits and that is declared in front of `merged` is served before it.

### Tools of this round

`build/r69` holds the scripts of round 68, `f143.cpp`, `f152.cpp`, `f153.cpp`, `notes.txt`, and new: `lh.py dir pass` (all PHIs of the loop headers), `vn.py dir pass` (names of the virtual operands), `fx2.py dir pass` (the function's part of an early dump, where it is not the last function), `pool152.py`, `srch3.py pool nt lim` (free creation orders on an exact pool), `srch5.py` (the same at every start), `srch6.py` (two extra scalars), `srch4.py` (quad first on the pool of 143), `fam.py`, `fam2.py`, `fam3.py` (pools edited by the rule). The dump directories were deleted.

## Round 70 (2026-12-27, r70-w2): attempts 154 to 157, 157 in total, parked

Base: attempt 143, rebuilt unchanged with dumps in `build/r70` (4840 bytes, 61 / 13 lines, raw 1741, outside relocations 606; no attempt). 129 was rebuilt unchanged for one dump question (4844 bytes, 72 / 17; no attempt). Four of six attempts used. All are scratch compiles with the limit 186; no linked run was made, `src` and `config` are unchanged.

### Read from the dumps of 143 before the first compile

**The replay of the pool (step 1 of the task), checked by hand on 143 only.** No script that replays the list for a changed source was finished, and 149 and 152 were not replayed. What the dumps of 143 show:

- dce1 (065t) deletes all dead PHIs first, in the order of the block chain, then the dead statements in block order; a store releases the name of its virtual definition. The statement deletions of 143 are 9 zero stores of `p`, `q`, `r` (1297 to 1305), 9 value stores (1306 to 1314), 12 stores of the sides (1358 to 1369), then 1445, 1446, 1055. The cfg cleanup behind it releases eight single-argument PHIs of vrp1 (258 on top, then 718, 719, 729, 1084, 1089, 1091, 1233).
- The header copy pass (070t) takes 32 names: 1 for the PHI of `k` in the new preheader of the `k` loop, 12 for the outer loop (5 copies, 5 PHIs at the body entry, 2 exit PHIs), 6 for the search loop, 13 for the `k` loop. So it eats the eight cleanup names and the last 24 names of the dce list, and releases 18 (the 13 that `merged` takes in 073t and the five that start S). With the loop structure unchanged the 32 is constant.
- The reversed deletion list of dce1 is S from 1305 on, exactly.

**The middle of S (the names of `b`, `c` and X of `d`) are the names of vrp1's ASSERT_EXPRs.** vrp1 inserts 50 asserts; their names are popped from the stack that copyprop2 left (after LCSSA took 1194, 1180, 746, 747, 745). The asserts are removed in block order (pushed), and the SSA update of the jump threading pops them from the last assert back: `isMerged` 1101; four live PHIs for the values of the `k` loop's header that are used behind the search loop (`finish` 1100, `start` 709, the byte size 1099, the size 1098); then the dead result PHIs of the corner comparisons (1097, 1057, 1096, 1103; 1107, 301, 739, 1080, 1106; 1095, 1081, 1105, 1094, 1093; 1056), `index` 1087, the quad 1067 and MPT 1108 (live), and 1083. The dead ones are released again by dce1 and are the part of S that the quad takes. So `b` and `c` get the names of the asserts of the function's end (the two pushes to `ext->vertexIndices`, the latch test, the two unmaps), and each live thread PHI in front of the first comparison shifts all of them by one.

**Search on edits of that list** (`e1.py`, `e2.py`, output `e2.out`):

- Edits of the dead-store part alone (0 to 21 zero stores, the header copy pass eating 0 to 7 names further, virtual PHIs of the sides present or not): no full solution of `ic < cZ < id < dX < cY < dZ`, `id < cX`, `dY < dZ` and the ten corner conditions; best one failure.
- With the number of live thread PHIs free: 196 solutions, all with three live PHIs in front of the first comparison in place of four, `id` created first with three names, `d` as Z, Y, X, and the creation order `id, ic, ib, d, b, c` (9 or 12 zero-store names) or `id, ic, d, b, c, ib` (6 or 9). The first is the order of a struct `a, c, b, d, ia, ib, ic, id` without presets and `quad.id = 0xffff` behind the three index reads (attempt 130 had that order).
- Not found: a spelling in which the load of `merged`'s `finish` for the `push_back` does not reuse the `k` loop header's value while the three others do. The four attempts below followed 0xd8a for that reason, and none of them is a form with three live PHIs on the structure of 143.

**0xd8a is decided by the block chain at reload, not by SSA names.** Reload inherits the register of `finish` for the store only when no label stands between the compare `finish != end` and the store. In 143 (178r) the chain is: compare block, jump to the growth code, latch, three more blocks, then the store block behind a label. The two are neighbours until 115t; vrp2 threads the found block X through the join J ("72 --> 75 to 158"), the copy of J and the compare block are merged into X in front of the latch, and the store block stays behind the loop. In 129 (no X) the compare block ends at the chain end. Retail has compare and store as neighbours in the chain. This corrects the cause given in round 50 (operand order from SSA versions).

**The frequency of the triangle branch.** The entry block has frequency 87; the block reordering pass starts the traces of its third round at 5 percent of that (4.35). With 4 the triangle branch is laid out in the last round, at the end of the function as in retail; with 8 or 12 it is laid out in line at 0x520.

### Attempts

| attempt | bytes | raw | outside relocations | lines (all / masked) | frame | saved | form |
|---|---|---|---|---|---|---|---|
| 154 | 4944 | 4327 | 2976 | 1992 / 858 | 396 | no | 143 with `merged.push_back(j); break;` in the search loop, `j` declared in the `for`, no else arm, no member `other`, and the four sides as arguments of `isThinQuad` inside `if (quad.id != 0xffff)` |
| 155 | 4904 | 4274 | 2922 | 1200 / 597 | 388 | no | 143 with `merged.push_back(j); break;` in place of the steering store and no `push_back` behind the loop; `int j;`, the else arm and the sides in front of the test unchanged |
| 156 | 4836 | 3661 | 2348 | 245 / 154 | 380 | no | 129 with `merged` a list of `int` (so `j` is passed by reference) and no else arm |
| 157 | 4904 | 4272 | 2920 | 1200 / 597 | 388 | no | 155 with `const bool isQuad = quad.id != 0xffff;` as the first statement behind the else arm and `if (isQuad)` |

**154.** Predicted: one load of `finish`, dom1 threads the `wb` arm into the compare block, size 4836 to 4844, block order open. Result: the frame grows by 16 and the listing differs from the first instruction. Two changes in one compile, against the rule of one change; they were separated in 155.

**155.** Predicted: 0xd80 to 0xd8e with one load of `finish`; `j` dead behind the loop, so J has no PHI and the predecessor order becomes `[else, natural end, x]`, block order lost in part; not expected to be better than 143. Result: the `push_back` is as predicted (`ldr r1, [sp, #88]; cmp r0, r1; bne; ldr r2, [sp, #120]; stmia r1!, {r2}; str r1, [sp, #88]`), so the chain model of 0xd8a holds. Not predicted: the frame is 8 bytes larger (see 157 for the cause).

**156.** Predicted: `j` in memory until 032t and no else arm give J the order `[x, guard, natural end]`; the found class keeps the original J in vrp2, so compare and store stay neighbours behind the loop; frame 380; 0xac right; risk: the triangle branch is the copy and gets the sum of the guard edge and the natural end. All held, the risk included: vrp2 has "65 --> 74 to 74" and "71 --> 74 to 74" and the copy 157 for the three not-found edges; the `push_back` is `ldr r3, [sp, #88]; ldr r4, [sp, #172]; cmp r3, r4; bne; ldr r0, [sp, #120]; stmia r3!, {r0}; str r3, [sp, #88]` (retail has r2, r3, r4 there); the triangle branch has frequency 12 and the compare block 0 (143: 4 and 4), and the block order is lost from 0x520 on, as in 120 and 121.

**157.** Predicted: the statement gives J a head that is not empty when the early inliner splits it, so `[natural end, else, x]` is kept, vrp2 keeps J for the not-found class with frequency 4, and the frame returns to 380. Result: the listing of 155 within two raw bytes. vrp2 does not thread J at all in this form: its dump has only the nine threads of the block 70, although the ranges are known (`quad$id_70: ~[65535, +INF]`). The test of `quad.id` behind the loop stays in the code with 51 / 49 percent, the quad part and the triangle branch have frequency 8 each, and two more values are spilled (the 8 bytes of frame). The reason why vrp2 leaves J alone when two of its predecessors are the ends of the `push_back` (store block and growth block) was not found.

### What is settled

- The names of `b`, `c` and X of `d` in 073t are assert names of vrp1; the number of live thread PHIs in front of the first corner comparison decides them. Three in place of four is the only edit found that meets the whole name condition.
- 0xd8a needs the store block of `push_back` directly behind its compare block in the chain at reload. Two structures give that: the found class keeps the original J (156), or the `push_back` stands in the search loop (155, 157).
- The triangle branch needs a frequency below 4.35. On the structure of 143 that is the stale 4 of the block that the not-found class keeps.
- These two stand against each other in every form compiled: 143 (not-found class kept, found copy merged into X in front of the latch, store behind the loop), 129 (found copy at the chain end), 156 (found class kept, triangle 12), 155 and 157 (`push_back` in the loop, J not threaded, test left in the code).
- Refuted on this base: the `push_back` in the search loop (154, 155, 157: larger frame, J not threaded); a list of `int` without the else arm (156: triangle branch in line).

### Inferred statements

Those of `-form143.patch`; nothing new is saved. `const bool isQuad` in front of the sides (157) is refuted and in no saved form.

### Next steps

1. Find why vrp2 does not thread J in 155 / 157 (read `thread_across_edge` and `thread_block` of GCC 4.4.0 against the 116t dump with `-details`: the block 81 of 115t has only PHIs and the test). If one edge property blocks it, a `push_back` in the loop with J threaded for the not-found class meets both conditions (compare and store neighbours in the loop, triangle branch 4), and it removes the steering store, the member `other` and the PHI of `j`.
2. Otherwise look for a structure in which the guard edge does not reach the triangle branch through J with frequency 8: the found class may then keep J (as 156) with a triangle copy of 4. Not found by reading: the guard `i < count - 1` is explicit in retail (0x544) and gets 50 percent.
3. Finish the replay script for the 073t pool (deletion list of 065t, the 32 takes of 070t, the assert list of 064t with the live thread PHIs) and check it on 143, 149 and 152; then calculate the pool of each candidate of step 1 or 2 before its compile. The solutions of `e2.py` ask for `id` created first with three names and three live thread PHIs.
4. Unchanged open rows of 143: `sl` / `r8` at 0x5e6, the slots 20 / 36 at 0xe66 and 52 / 20 at 0x1182, the exit copies at 0xa52 and 0xd62.

### Tools of this round

`build/r70` holds the scripts of round 69, the sources `f143.cpp`, `f129.cpp`, `f154.cpp` to `f157.cpp`, `notes.txt` with the predictions as written before each compile, and new: `e1.py` (pools from edits of the dead-store list), `e2.py` (the same with the assert names and the number of live thread PHIs free; output `e2.out`), `chain.py dir` (chain positions of the compare and store blocks of `push_back`, pass by pass), `fq3.py dir pass...` (frequency and predecessors of the latch, the compare block, the quad part and the triangle branch). The dump directories were deleted.

## Round 71 (2026-12-27, r71-w2): attempts 158 and 159, 159 in total, parked

Attempts 143 and 155 were rebuilt unchanged with dumps (`build/r71/f143`: 4840 bytes, 61 / 13; `build/r71/f155`: 4904 bytes, 1200 / 597; both reproduce the note, so they are no attempts). Two of the six attempts of this visit were used; the other four were left unused, because no further form had a calculated prediction. All are scratch compiles with the limit 186 in `build/r71` (`go.sh` and `run.sh` of round 70). No linked run was made, because no form is exact; `src` and `config` are unchanged and the body in `src` stays the open extra of 4840 bytes. No new form is saved; `-form143.patch` stays the base.

Three files of the public GCC 4.4.0 source were read for this round (`tree-ssa-threadedge.c`, `tree-ssa-threadupdate.c`, `tree-vrp.c`, with `params.def` for the limit). What is quoted from them below was read there, not recalled.

### Why vrp2 does not thread J in 155 and 157

It is the statement limit, and no property of an edge. `thread_across_edge` counts every PHI of the block whose result is a real register (`record_temporary_equivalences_from_phis`) and every statement, the final test included, and gives up above `max-jump-thread-duplication-stmts`, which is 15.

| form | real PHIs of J in 115t | test | count | threaded |
|---|---|---|---|---|
| 143 | 13: `ib`, `ic`, `id`, three each of `b`, `c`, `d`, and `j` | 1 | 14 | yes |
| 155, 157 | 15: the 12 of the quad and `start`, `finish`, `end_of_storage` of `merged` | 1 | 16 | no |

`acSquare`, `bcSquare` and the memory tag also have PHIs in J, but they are virtual and are not counted. With the `push_back` in the search loop the three scalars of `merged` differ on the ways into J (growth or not), and the 12 scalars of the quad are fixed by the three arms, so the count cannot fall below 16 as long as J is threaded after the late scalar replacement (073t). The same reason holds for attempt 154. The two ends of the `push_back` as predecessors, the loop exit and the walk order are not involved.

So a `push_back` in the loop needs J threaded by vrp1, while the quad and `merged` are still in memory and J holds one real PHI.

### What vrp1 can thread there

- A test of two names is not enough. Attempt 158 tests `j < count` with `else { j = count; }`: vrp1 threads only the else edge (equal operands). The natural end carries the assert `j >= count` and the two ends of the `push_back` the assert `j < count`, but ranges with a name as bound are not compared, so these three edges stay.
- A PHI of constants is threaded on every edge. Attempt 159 uses a flag (`isQuad = false` in front of the loop and in the else arm, `isQuad = true` at the `push_back`): vrp1 has "122 --> 125 to 209", "113 --> 125 to 209", "190 --> 125 to 125" and "124 --> 125 to 125". The original J stays for the not-found class with the frequency of its first edge, the natural end (4), as `thread_block` sets it (`bb->frequency = EDGE_FREQUENCY (e)` for the class of the first predecessor; a copy gets the sum of its edges).

### The frame of 388 comes with the `push_back` in the loop

Round 70 gave the test left in the code as the cause of the 8 bytes. Attempt 159 has no test left, J threaded for both classes, the triangle branch at frequency 4 and the `wb` arm threaded into the compare block by dom1, and its frame is still 388 (238 allocnos in memory against 229 in 143). With every slot moved down by 8 its listing still differs in 644 masked lines. So 154, 155, 157 and 159 share the larger frame, and the only thing they share against 143 is the `push_back` in the loop. Which two values are spilled in addition was not found.

One more fact against the reading of round 32: in 143 the statement `j = i + 1` stays in the guard-true arm in every tree dump from 064t to 115t; its place in front of the guard arises in RTL. So that J must survive until the sink pass is not what puts it there.

### The four live thread PHIs, and the asserts of the tail

The four names are the values of the `k` loop's header that are used behind the loop: `finish` (compare, store and increment of the `push_back`), `start` (source of the `memmove`, argument of `CustomFree`), the byte size (length of the `memmove`) and the size (`oldSize`, the test for 0 and the new length). The block that vrp1 copies for the `isMerged` test (156) gets five fresh names for them and for `isMerged`. Retail uses all four header values in its growth code too (0x1298: `r7`, `sp+52`, `r5`, `sp+88`), so dropping a use is no way to three.

The model's "three in place of four" is the same as one more name freed behind the assert of the block 178. `remove_range_assertions` walks the blocks in chain order and frees the names in that order, and the copies take them last freed first. The last asserts of 143 stand in the function's tail:

| block | assert | from |
|---|---|---|
| 174 | `D.10189_1107` | `merged`'s start `!= 0` in front of `CustomFree` |
| 176 | `positions_1103`, `D.5728_1096` | loads through `positions` and through the position buffer |
| 177 | `count_1057` | `count > 1` |
| 178, 179 | `D.5728_1097`, `D.5728_1098` | loads of `flags` and of the vtable |
| 182 | `D.5397_1099` | load of `mapState` through the index buffer |
| 183 | `count_709` | `count > 1` |
| 184, 185 | `D.5397_1100`, `D.5397_1101` | loads of `flags` and of the vtable |

The rule for these pointer asserts, from `find_assert_locations_1` and `register_new_assert_for`: every statement that loads or stores through a name with more than one use registers `name != 0` in its block; there is no liveness test for them. The blocks are visited from the end of the reverse postorder. A new location is dropped when a location already registered dominates it, and when it dominates registered locations it replaces only the first of them in the list. Worked through for the index buffer with the order 183, 186, 185, 184, 182 this gives the three asserts in 182, 184 and 185 that the dump has (the order itself was derived, not read from a dump). It is also why `primitives` has no assert in the block 182: its location there is the first registered and the entry block takes it over.

One more assert behind the block 178 therefore needs one of: a pointer with more than one use that is loaded through in the index part and whose first registered location is elsewhere, or a comparison there whose operand is used behind it. Read and ruled out:
- `info.primitives->indexBuffer->unmap()`: the reloaded pointer has one use, so no assert; and retail's tail loads the saved `primitives` (0x476: `ldr r2, [sp, #112]`).
- `merged` declared at function scope (its `CustomFree` behind the two `unmap`): retail frees at 0x446, in front of them.
- A load through `primitives` in the loop, so that the tail's location is not the first: `firstVertex` is read once at the top in retail (0x4c).
No natural spelling with one more assert there was found. The model also asks for a second change at the same time (creation order `id, ic, ib, d, b, c`), so a single compile cannot show it.

### Attempts

| attempt | bytes | raw | outside relocations | lines (all / masked) | frame | saved | form |
|---|---|---|---|---|---|---|---|
| 158 | 4896 | 4324 | 2981 | 2074 / 850 | 396 | no | 155 with `else { j = count; }`, the test `if (j < count)` behind the loop and the four named sides inside that arm |
| 159 | 4832 | 4418 | 3064 | 1254 / 589 | 388 | no | 155 with a flag: `bool isQuad;`, `isQuad = false;` in front of the loop and in the else arm, `isQuad = true;` behind the `push_back`, `if (isQuad)` behind the loop with the sides inside the arm, `j` declared in the `for` |

**158.** Predicted: vrp1 threads all edges of J, J kept for the not-found class at frequency 4, dom1 threads the `wb` arm, frame 380, size 4836 to 4844. Result: only the else edge is threaded (see above); the test stays in the code with 29 / 71 at the profile and J has 16 real PHIs at vrp2. Refuted at the first step.

**159.** Predicted: vrp1 threads all four edges, the original J stays with the natural end first (frequency 4), dom1 threads the `wb` arm into the compare block, no test left, frame 380, size 4830 to 4844. Held: the threads, the frequency 4 of the triangle branch, the dom1 thread ("68 --> 73 to 150"), no test left. Not held: the frame (388), and the quad part has frequency 4 where 143 has 11.5; the store of the `push_back` is `stmia r2!, {r5}` at 0xd56. The else arm with `isQuad = false` is a model form for the order of the predecessors, not a claim about retail.

### What is settled

- vrp2 cannot thread J when the `push_back` stands in the loop: 16 counted statements against the limit of 15.
- vrp1 threads J only on a PHI of constants; a comparison of two names is threaded only for equal operands.
- The `push_back` in the search loop costs 8 bytes of frame in every form compiled (154, 155, 157, 159), with or without J threaded. Refuted on this base.
- The `sl` / `r8` at 0x5e6 and the slots 20 / 36 / 52 were not calculated for 158 and 159: neither form reaches the frame of 143, so no row is comparable.

### Inferred statements

Those of `-form143.patch`; nothing new is saved.

### Next steps

1. Stay on the structure of 143 (steering store, `push_back` behind J). The steering store cannot be replaced by the `push_back` itself.
2. Replay script for the 073t pool: the assert list of 064t can now be built from the rule above (pointer asserts by block and visit order, comparison asserts by liveness) and the free order from the block chain. Check it on 143, 149 and 152 before any candidate.
3. Look for the one name behind the block 178 in the comparison asserts of the tail (`find_conditional_asserts` was not read this round), together with the creation order `id, ic, ib, d, b, c`.
4. Unchanged open rows of 143: `sl` / `r8` at 0x5e6, the slots 20 / 36 at 0xe66 and 52 / 20 at 0x1182, the exit copies at 0xa52 and 0xd62.

### Tools of this round

`build/r71` holds the scripts of round 70, the sources `f143.cpp`, `f155.cpp`, `f157.cpp`, `f158.cpp`, `f159.cpp` and `notes.txt` with the predictions as written before each compile. The dump directories were deleted.

## Round 72 (2026-12-27, r72-w2): attempts 160 and 161, 161 in total, parked

Attempts 143, 149 and 152 were rebuilt unchanged with dumps in `build/r72` (4840 bytes, 61 / 13; 4840 bytes, 53 / 16; 4832 bytes, 89 / 20; all three reproduce the note, so they are no attempts). Two of the six attempts of this visit were used; four were left unused, because no further form had a calculated prediction. Both are scratch compiles with the limit 186. No linked run was made, because no form is exact; `src` and `config` are unchanged and the body in `src` stays the open extra of 4840 bytes. `-form143.patch` stays the base. `-form161.patch` is saved beside it as the same function in the engine's spelling (see below); it is 8 lines further away.

`tree-vrp.c` of the public GCC 4.4.0 source was read again for this round (`find_assert_locations_1`, `find_conditional_asserts`, `register_edge_assert_for`, `register_edge_assert_for_1`, `register_new_assert_for`, `process_assert_insertions`, `remove_range_assertions`). It was fetched by a plain GET from the public mirror, with no project details in the request.

### The idea of this round: a scoped object for the two mapped buffers

The question was whether retail maps the two buffers through an object whose destructor tests the data pointer, and whether that test, or the object's stores, change the names that vrp1 frees.

What retail shows:

- The tail of the function (0x446 to 0x48e): `CustomFree` of `merged`'s start at 0x446, then a test of the mapped vertex pointer (`sp+56`), the buffer read again through the streams (`sp+116`, offset 20) and the inline `unmap`; then a test of the mapped index pointer (`sp+76`), the buffer read through the primitives (`sp+112`, offset 0) and the inline `unmap`. Both data tests are in the code, so there is no removed test of a data pointer to look for. The order is positions first, indices second: the reverse of the mapping, as destructors of two objects declared `indices`, `positions` would run, with `merged` freed in front of them.
- The engine has such classes, in other units of retail: `CPrimitiveStream::SMapBuffer<const unsigned short>::reset(const CPrimitiveStream&, E_BUFFER_READ_MAP_ACCESS)` (clone at 0x3e1b1c) and `SVertexStream::SMapBuffer<const void>::reset()` (0x42ada0). The layout is `{ Stream* +0, Data* +4 }`. `reset()` is `if (Data) { Stream->buffer->unmap(); Stream = 0; Data = 0; }`, and `reset(stream, access)` is `reset(); Stream = &stream; Data = map(access) + offset`. The test of the data pointer and the buffer read through the saved stream pointer are exactly the tail above. That these two classes are used in this function is inferred; no symbol of this unit shows them.
- In this repository the matched functions use local guards (`SMapBufferBase` with an intrusive pointer in the bullet trace manager and the sprite, `SMapBuffer` in the vehicle, the factory and the sky box, `SMapPositions` in `updateBillboards` of this unit) or raw pointers with an `if` (`CreateCollisions(void*)` of this unit, the mesh collision). The West Coast Hustle source has neither.

How GCC treats such an object (three unrelated snippets, `sn1` to `sn3`, a sum loop over two mapped buffers):

- With one user function the constructor, the destructor and `reset()` are all inlined early. The object is scalar from 033t on, and the tree at 063t is the tree of raw pointers with the two tests.
- With two or more user functions `reset()` is inlined by the main inliner. The object stays in memory until 063t, FRE forwards its loads, and dce1 (065t) deletes four entry stores and two tail stores for each object. Those names go on the free list in front of the late scalar replacement.

### The replay of the free list, front part (new)

`replay.py` adds the missing front part to `names.py` (which holds dce1's list, the cleanup, the 32 takes of the header copy pass and the order of the late scalar replacement):

1. vrp1 creates the assert names while it rewrites the uses; the order is that of the lines "Updating SSA information for statement" and it is a walk of the dominator tree, not the block chain. In 143 the walk is: entry block (4 names), the tail blocks 174 to 185 (10), the loop's edge block 193 (2), then the loop body, and the search loop's blocks 4, 189 and 190 last.
2. `remove_range_assertions` frees the names in the order of the block chain.
3. The PHIs that the jump threading creates take names from the top of that stack. In 143, 149, 152, 160 and 161 they take exactly the top 36 and none below (`replay.py check`).

With `names.py` behind it the whole list in front of 073t is reproduced on 143, 149 and 152 ("073 list equal: True 53").

This corrects the model of rounds 69 to 71. Its solution "three live thread PHIs in place of four" was read as "one more name freed behind the block 178". An extra assert does more than that: it is also one more pop in the dominator walk, so every assert created behind it has another name. With the real renaming, on the list of 143:

- `replay.py edit`: no single extra assert that is created in the tail's part of the walk meets the name condition, for any place in the chain and 9 names fewer to 12 names more on dce1's list (105 cases with one failure, the base among them: `ib ic d b c id` fails only `id < dX`).
- `replay3.py`: removing any subset of the tail's pointer asserts, with 3 pops fewer to 3 more in the entry block and 9 names fewer to 15 more: none; the best with four removed has two failures.
- `replay4.py`, every single insertion (51 walk places by 51 chain places) and every single deletion: 153 solutions. All of them are an assert that is created late in the walk (place 29 or later, that is behind the block 44 of the loop body; most from place 33) and freed in the tail's part of the chain (place 43 to 50, behind the asserts of the block 176), with dce1's list 3 shorter, equal or 3 longer and the creation order `id ic ib d b c` or `id ic d b c ib`. No deletion is a solution.
- `replay5.py`: the tail's group, or the group of the block 193, walked at any other place: none.

A block that stands in the tail of the chain but is walked from inside the loop body does not exist in any form compiled so far, and no source construct for it is known (a block that the main inliner or an edge split adds is placed behind its source block, or in front of its destination when the block before the destination does not fall into it; neither puts a block of the loop into the tail). So the name condition has no known single-step solution through the asserts.

### Attempts

| attempt | bytes | raw | outside relocations | lines (all / masked) | frame | saved | form |
|---|---|---|---|---|---|---|---|
| 160 | 4828 | 2757 | 1557 | 117 / 39 | 380 | no | 143 with the two engine-shaped classes (`const CPrimitiveStream::SMapBuffer<const unsigned short> indices(*info.primitives);`, `const SVertexStream::SMapBuffer<const vector3df> positions(*info.vertexStreams->getPositionStream());`, reads through `operator[]`, no explicit `unmap`) and a scratch-only second user function, so that `reset()` is inlined late |
| 161 | 4840 | 1751 | 616 | 69 / 15 | 380 | `-form161.patch` | 160 without the second user (everything inlined early) and without the inner block around `merged` |

The predictions were written to `build/r72/notes.txt` before each compile.

**160.** The second user stands in for `CreateCollisions(void*)`, which the research file does not hold; it is not a claim about retail. Predicted: objects in memory at 063t with the stores `Stream = 0; Data = 0` in the tail; one pointer assert for each `unmap` in place of three, as in the snippets (6 tail asserts in place of 10); dce1's list 12 names longer; both data tests with the same percentage; every SSA number moved, exit copies still not retail's; block order of 143, frame 380, 4832 to 4848 bytes. Held: the objects in memory and the store blocks, the 12 names (21 left in place of 9), the moved names, the block order, the frame. Not held: the tail keeps three pointer asserts for each `unmap` (50 asserts in all, as 143; the entry block has two in place of four), the two tests keep 69.8 and 78.3 percent, and the size is 4 bytes below the range. The exit copies are further from retail than in 143 (0xa40 to 0xa7e, 0xd62 to 0xd8a, and corner comparisons at 0xb7x, 0xbex, 0xc1x to 0xc5x, 0xffx). On its real free list (`ps.py f160`; thresholds 1002 / 1080, 1015 / 1093, 1028 / 1106) no creation order comes within one failure of the name condition, with or without one extra scalar, and none when the run of dead-store names is shortened at either end (`ps2.py`). So the guard with the member order as second change was not compiled.

**161.** Predicted: the tree of 143 at 063t (50 asserts, no store blocks), dce1's list as 143, other SSA numbers for the mapped pointers and with them another free list, corner comparisons at risk; block order, frame 380, 4836 to 4848 bytes. Held, all of it: 4840 bytes, and every difference of 143 is still there. New are four corner comparisons with exchanged operands (0xb02, 0xc0e, 0xc3e, 0xcfa; the slot 92 is the second operand where retail has it first). `ps.py f161`: no creation order within one failure (143 has four with one failure).

For both forms: `sl` / `r8` at 0x5e6 and 0x5ea are as in 143 (still exchanged; 1873 insn lines in the gcse1 dump in 143, 149, 152, 160 and 161), and so are the slots 20 / 36 at 0xe66 and 0xeaa and 52 / 20 at 0x1182.

### What is settled

- No test of a data pointer is missing from retail's tail; both are in the code.
- The engine's `SMapBuffer` classes have the tail's shape, and with one user function they compile to the tree of the raw pointers. The spelling cannot be decided by the listing of the tail alone; in the full function it costs four operand orders through the SSA numbers of the mapped pointers (161).
- Late inlining of `reset()` (two users) keeps the objects in memory and adds 12 dead-store names. It does not change the number of asserts in the tail, and it does not bring the exit copies (160).
- The free list in front of 073t can be replayed from the dumps of a form in three steps (walk order, chain order, top 36), and edits of the assert list must be made in both orders.
- On the list of 143 no single added or removed assert of the tail meets the name condition. The steering parts of 143 (the store to `other` on the break path, the preset of `ic`) are therefore still needed in every form compiled; the guard does not replace them.

### Inferred statements

Those of `-form143.patch`. In `-form161.patch`: the two classes are shaped after the two retail functions named above (confirmed layout and `reset()`; their use in this function, the constructor with a default access and `operator[]` are inferred). The form drops three inferred constructs of 143: the inner block around `merged`, the two explicit `unmap` with their tests, and the use of the free function `indexAt`. The steering store and the preset of `ic` are unchanged and still without evidence.

### Next steps

1. The name condition needs another source of names than the tail's asserts. Not yet enumerated with the replay: asserts of the loop body (walk place 29 and later) together with a block order that frees them late, and edits of dce1's list by other amounts than those of the mapping objects.
2. `ps.py DIR` gives the creation orders that fit the real free list of any compiled form. Run it on a form before spending a compile on a member order.
3. Decide the spelling of the mapping between 143 and 161 only after the names are solved: 161 differs from 143 by SSA numbers alone.
4. Unchanged open rows: `sl` / `r8` at 0x5e6, the slots 20 / 36 at 0xe66 and 52 / 20 at 0x1182, the exit copies at 0xa52 and 0xd62.

### Tools of this round

`build/r72` holds the scripts of round 71 and the new ones: `as1.py` (asserts of a form with block, chain place and walk place), `replay.py` (`check DIR...`, `edit`), `replay3.py`, `replay4.py`, `replay5.py` (edits on the list of 143), `thr.py` (the six threshold names of a form), `ps.py` and `ps2.py` (creation orders on a form's real free list), the sources `f143.cpp`, `f149.cpp`, `f152.cpp`, `f160.cpp`, `f161.cpp`, the snippets `sn1.cpp` to `sn3.cpp`, and `notes.txt` with the predictions as written before each compile. The dump directories were deleted.

## Round 73 (2026-12-27, r73-w3): no new attempt, 161 in total, parked

Attempts 143, 149, 152 and 161 were rebuilt unchanged with dumps in `build/r73` (4840 bytes, 61 / 13; 4840, 53 / 16; 4832, 89 / 20; 4840, 69 / 15), and so were the saved forms 129, 132, 125, 116, 106 and 105 (4844, 72 / 17; 4836, 60 / 19; 4844, 83 / 25; 4840, 83 / 35; 4844, 82 / 28; 4840, 105 / 29). All ten reproduce the note, so none is an attempt. `replay.py check` and `names.py` hold on all ten ("36 consumed from the top, none below", "073 list equal: True"). No changed form was compiled: none of the six attempts was used, because the enumeration below gives no solution that a natural construct produces. One snippet that is unrelated to the function was compiled (`sn4.cpp`). `src` and `config` are unchanged, no linked run was made, and the body in `src` stays the open extra of 4840 bytes. `-form143.patch` stays the base.

Read from the public GCC 4.4.0 source for this round (plain GET, no project details in the request): `tree-cfg.c` (`split_edge_bb_loc`, `gimple_split_edge`), `gimple-iterator.c` (`gimple_find_edge_insert_loc`), `tree-vrp.c` (`process_assert_insertions_for`, `find_assert_locations_1`), `domwalk.c` (`walk_dominator_tree`), `et-forest.c` (`et_set_father`), `cfghooks.c` (`split_edge`).

### (1) An assert on a critical edge that leaves the outer loop: excluded

What the source says:

- An assert of a conditional is put on its edge (`gsi_insert_on_edge`). At the commit, `gimple_find_edge_insert_loc` puts it at the start of the destination when the destination has one predecessor and no PHI, at the end of the source when the source has one successor, and splits the edge otherwise.
- `split_edge_bb_loc`: the new block stands behind the source when the block in front of the destination has an edge into the destination, and directly in front of the destination otherwise.
- `split_edge` makes the new block the newest dominator son of the source, and `walk_dominator_tree` pushes the sons newest first and pops the last pushed, so a split block is walked behind all older sons of its source. The dumps agree: 193 behind 173, 191 behind 18 and 115, 190 behind 7 and 4.

So a split block of an edge from the loop body to the tail is walked late, as the single-edit solutions ask. Its chain place is what fails:

| exit | what retail shows | operand with a range that is used behind it | chain place of the block |
|---|---|---|---|
| `break`, `goto` or early way out of the body to the block of the free (0x446) or behind it | none: 0x446 has one way in (the latch test at 0x442), 0x452 has the entry guard (0x7a), the null test of the free (0x448) and the fall through, 0x470 and 0x48e have only the tests and the two `state = 0` blocks of the unmaps | would have to be the start of `merged`, a mapped pointer, `streams` or `primitives`; `i` and `count` are dead behind the loop | in 143 the block in front of the exit block 173 is block 6, which has no edge into 173, so the block would stand in front of 173: place 40. A destination of place 43 or later is a block inside the inlined `unmap` (177 to 186) or the return block |
| the exit of a loop with the test at the end (`do ... while (++i < count)` behind a guard) | fits the listing (guard at 0x76, test at 0x440) | none: the edge is critical, but `i` and `count` are not live on it, so no assert is registered and the edge is not split | none |
| `return` inside the body | none: one copy of the tail, no further way into 0x48e | | would stand in front of the return block (place 50), but the listing excludes it |

`sn4.cpp` (a sum loop over two mapped buffers, unrelated to the function) shows both rules: with `if (m == y) break;` the edge is split and the block holds two asserts (`y == m`, `m == y`) directly behind its source, because the header falls into the exit block there; with the `do ... while` form the exit edge carries no assert and is not split. So this kind is excluded by three things: the listing (no second way into the tail), the place (40, not 43 to 50) and the liveness rule of `find_conditional_asserts`.

### The four live thread PHIs are loop-closed PHIs

vrp1 rewrites into loop-closed SSA first. The five names that are popped in front of the asserts (143: 1194, 1180, 746, 747, 745) are: one PHI for `j` in the block of the steering store, and four PHIs in the join behind the search in `merged` (block 7) for the values of the header of the `k` loop that are used behind the loop (`finish`, `start`, the byte size, the size; 063t still has the copies `D.12016 = D.9549` and the like behind the loop). The thread "190 --> 7" copies block 7 with all its PHIs; these copies are consumers 0 to 4. 129, 132 and 125 have no block on the break path and four names.

So "three live PHIs in place of four" means three such PHIs in block 7 with the number of pops unchanged. One value fewer that leaves the `k` loop also takes one name fewer, and that sum is no solution (below). The four values are one expression each in the header and in the growth code (STLport's `size()` and `__copy_trivial`), so FRE joins them at 061t; no spelling of the search that keeps retail's index loop changes that.

### (2) Pairs and triples (`build/r73/pairs.c`, a C version of `replay.py` + `names.py` + `srchc.py`)

`expbase.py DIR` writes the walk order, the chain order, the pool behind `merged` with the consumed names as symbols, the zero-store run and the thresholds of a compiled form. `pairs.exe` builds the pool for a set of edits and searches all creation orders. It reproduces round 72 on 143 (the base fails one condition; every single insertion: chain place 43 to 50 only, zero-store run 3 shorter, equal or 3 longer).

Edits: `I(c,p)` one more assert, freed in front of chain place c and popped in front of walk place p; `D(x)` the assert at chain place x removed; `X(q)` thread PHI q removed; `L(q)` / `Z(q)` one more live / dead thread PHI in front of q; `P(m)` m loop-closed PHIs fewer (their names go to the first asserts) or more; the zero-store run -9 to +12; the name of a pop beyond the list high or low. Insertions are limited to natural places: next to the chain neighbour in the walk (101 places).

| base | singles | pairs | what the solutions are |
|---|---|---|---|
| 143 | 12 | 966 | `X(1..4)` alone; `D` of an assert of the entry block with `I` in the position unmap (chain 44 to 46, walk 7 to 9), or `P(1)` with that `I`; `D` of an assert of the loop body with `I` in the index unmap (chain 47 / 48, walk 13 / 14); `D` of an assert of the `k` loop (chain 4 to 7, 12) with `X(1..4)`; `I(47,13)` or `I(48,14)` with `L(20..25)` |
| 161 | 8 | 1280 | `X(1..4)` alone (creation order `id ic ib b d c`); `D` of a body assert with `I` in the edge block of the loop head (chain 38 to 40, walk 14 to 16) or in the index unmap; two `I` (body 31 to 38 and edge block); `I` in the tail with `Z(0)` |
| 149 (one extra scalar) | 0 | 68 | only with `P(4)` (no loop-closed PHI of the `k` loop) together with one assert of the entry block or the tail removed, one of the thread PHIs 1 to 4 removed, or `P(1)` |
| 152 | 0 | 0 | none |
| 129, 132 | 0 | 72 each | only `I(47,13)` or `I(48,14)` with `L(20..25)` |

Triples on 143: 23.5 million pools, 63888 hits, all with one of the two creation orders of round 72 (`id ic ib d b c`, or `id ic d b c ib` with the run 3 shorter) and the run 3 shorter, equal or 3 longer. No hit has an insertion in both unmap parts, so a change of `IBuffer::unmap` itself (it is inlined twice) is no solution. Every solution on every base needs `id` created first.

Constructs, with the effect on the lists:

| construct | effect (m = measured from a saved form or snippet, c = calculated from the rules) | in the model |
|---|---|---|
| vector constructors with or without zero stores (`p`, `q`, `r`) | c: 3 names of the run per vector; 143 has 9 | the run alone: one failure at best |
| the four sides named, as an array, or as arguments | m (146 inside 149): the pool differs only in two runs of dead virtual PHIs; the listing is that of 143. c: no named sides (test in place) removes 12 names that the header copy pass eats, so the run is eaten too | none |
| corner comparisons through `operator==` or written out | c: the 12 result PHIs are consumers 5 to 20; written out the pool loses most of its middle | not a pair; written-out comparisons are not natural |
| the thin quad test as a function or in place | c: the asserts of its two loops (chain 28 to 30) exist either way | none |
| `positions` and `indices` read once or through the guard object | m (161): 50 asserts, the same classes of edits, other names; four corner comparisons worse | `X` alone again |
| `merged` tested by a flag, a function, `goto`, or `k` tested behind the loop | c: flag and early-inlined function are one tree; `goto` has no thread and no copies (`X(0..4)`); a hoisted size has no loop-closed PHI (`X(1..4)`, `P(4)`) | none of the three, alone or with one more edit |
| one value of the `k` loop not used behind it | c: `X(q)` with `P(1)` | none alone; a solution only with one more assert in the entry block, which no construct gives |
| no block on the break path (129) | m: one name fewer, `P(1)` | only `I` + `L` |
| `other` as a local in place of `quad.d` in the arms | c: three more live PHIs at the join of the arms, `d` with three names | one failure at best |
| the transformation by reference or copy, `normal` by assignment or result, vertex count and start index as locals, the result list by reference | c: no assert, thread PHI or dead store changes (a copy of the matrix would leave code); only the SSA numbers move | cannot be calculated without a compile |

No pair or triple of constructs of this list is a solution. The solutions that exist are edits for which no construct is known: one thread PHI fewer in block 7 with the pops unchanged, or one assert moved from the entry block or the loop body into one unmap part of the tail.

### (3) The row `sl` / `r8` at 0x5e6

All ten rebuilt forms have 471 buckets in gcse1 (132 has two insns more than the others). The table size is the insn count divided by 4 with the lowest bit set, so 473 needs 1888 insns, three more than 1885. No construct of the list above is marked: none of them adds an insn in front of gcse1 that leaves no code. What can do it without touching the lists is a conversion that lives until expand and is merged later (a monotone renumbering keeps every name comparison), but no natural place for three of them was found; `int index` (131) gave four and broke the threads. The slots 20 / 36 at 0xe66 and 52 / 20 at 0x1182 are unchanged in all rebuilt forms.

### What is settled

- An assert on an edge out of the loop body cannot be the late-walked tail assert of round 72: place 40 at best, and retail has no such edge.
- The "live thread PHIs" are the loop-closed PHIs of block 7; their number follows from the values of the `k` loop's header that the growth code uses, and STLport fixes it at four.
- The replay holds on ten forms. With it, singles, pairs and triples of edits on 143, 149, 152, 161, 129 and 132 give no solution that belongs to a natural construct. The steering store and the preset of `ic` are still needed in every form compiled.

### Inferred statements

Those of `-form143.patch`; nothing new is saved.

### Next steps

1. The model is exhausted for edits of one, two or three list entries with a known construct. A further visit should not enumerate again on these bases.
2. Not yet covered: forms in which the quad is not one aggregate that the late scalar replacement splits (then the names of its PHIs do not come from this pool at all). No calculated form exists yet. A `k` loop whose values are joined only behind vrp1 (by dom1 or PRE, once `merged` is scalar) would have fewer loop-closed PHIs with the same final code, but it needs a load of `merged` behind the loop that FRE cannot forward at 061t; `merged` has its own virtual operand and does not escape (retail's growth code uses the saved start and byte size behind the call of `CustomAlloc`), so no such load exists.
3. `pairs.exe BASE eval "X 4" "P 1" ...` gives the result of any set of edits on a rebuilt base in a second; use it before a compile.
4. Unchanged open rows: `sl` / `r8` at 0x5e6, the slots 20 / 36 at 0xe66 and 52 / 20 at 0x1182, the exit copies at 0xa52 and 0xd62.

### Tools of this round

`build/r73` holds the scripts of round 72 and new: `pairs.c` (build with the host `gcc -O2`; `pairs BASE depth nt part nparts [lim]`, `pairs BASE eval EDIT...`, environment `LC` = the loop-closed names, `FIX` = edits added to every set, `ALLINS`, `NZALL`), `expbase.py`, `runp.sh` (16 parts in parallel), `summ.py` (classes of a result file), `sn4.cpp`, the `.base` and `.lc` files of the ten forms and the result files `p1_*.out`, `p2_*.out`, `p3_143.out`. The dump directories were deleted.

## Round 74 (2026-12-27, r74-w2): attempt 162, 162 in total, parked

Subject: the coordinator's lead that plain locals in place of the quad struct were given up too early (attempt 126 has 473 buckets in gcse1, the row `sl` / `r8` at 0x5e6 that no struct form has). Attempts 126 (from `build/r60/f126.cpp`) and 143 were rebuilt unchanged with dumps in `build/r74` (4864 bytes, 475 / 173 lines, frame 380; 4840 bytes, 61 / 13; both reproduce the note, so they are no attempts). One of the six attempts of this visit was used; the other five were left, because the dumps of 162 close the direction (below) and no further form had a calculated prediction. All are scratch compiles with the limit 186. No linked run was made, `src` and `config` are unchanged, and the body in `src` stays the open extra of 4840 bytes. `-form143.patch` stays the base; `-form162.patch` is saved beside it as the best form with plain locals. The prediction was written to `build/r74/notes.txt` before the compile.

### (1) Attempt 126 against 143, block by block (no compile)

| | 126 | 143 |
|---|---|---|
| `wb` arm through the test T in the loop | vrp1 (064t), "103 --> 108 to 210": the index of `d` is a scalar from 033t on | dom1 (075t), "68 --> 73 to 152", into the block X of the steering store |
| predecessors of J in 063t | `[natural end, else, T]`, with the PHIs `j`, `d` (3), `ids` (3) | `[natural end, else, X]`, PHI of `j` only (the quad is in memory) |
| J at vrp2 | 13 real PHIs and the test; found class "71 --> 74 to 157", "65 --> 74 to 157", the other class keeps J | 13 real PHIs and the test; "72 --> 75 to 158", the other class keeps J |
| found join | the copy of J (block 138), two predecessors (the block that crited put on the edge from T, and the `wb` arm), PHIs in J's order: `j`, `d` Z Y X, `ids` 3 2 1, `b`, `c` | X, PHIs from the SSA update of dom1 in rising order of T's names |
| final blocks | 149 (two more) | 147 |

**The cause of the lost block order behind 0x438 is the start of `merged`, not the join.** In 126 out-of-SSA cannot put the PHI of `merged$_M_start` at the outer header into the partition of the others (129t: "Fail due to conflict"), so the start has two variables and two copy blocks appear: `start = start.1456` on every `continue` way (final block 120) and `start.1456 = start` in the latch (block 122). These are the "early `continue` blocks" and the "two blocks more" of rounds 60, 61, 62 and 68. The rule: the sorted coalesce list holds, all at cost 1, the pairs (g, t), (g, n) and (h, t), where g is the PHI of the start at the join of the two ends of `merged.push_back`, t the PHI at the join in front of the index subtraction, h the PHI at the outer header and n the new start in the growth code; equal costs go by the two versions. When (g, n) comes in front of (h, t), n joins the partition and h conflicts with it (the old start is still read by the `memmove` and the free). 126 has g 434, t 781, h 771, n 1089: (434, 781), (434, 1089), (771, 781). 143 has t 75 (the join is renamed by a thread of dom1), g 1365, h 1361, n 1054: (75, 1361), (75, 1365) first, and only n stays apart, inside the growth code. So the condition is **min(h, t) below g**.

**Where these names come from.** By the rule of round 69 the 13 names of `merged` in 073t are the top of the pool: the PHIs of the outer header in reverse order, then those of the search header in reverse order. 126 has six at the outer header (`i`, `merged`, `b`, `c`, `lengths`, MPT) and ten at the search header (`j`; `d` Z Y X and `ids` 3 2 1 from 033t; `b`, `c`, MPT from 058t). The start takes the places 8 to 12: g = `b` (434), t = `ids$1` (781), the latch `ids$2`, h = `ids$3` (771), the exit `d$X`.

**The 473 buckets of 126 are these copies.** 126 has four copy statements between the two variables of the start in 132t, 143 and 162 have one; 126 has 1876 insn lines in the gcse1 dump and 149 blocks, 143 and 162 have 1873 and 147. The three insns more are the three copies more. So retail's order of `sl` / `r8` in 126 was a side effect of the fault, and plain locals as such do not give it (162: 471 buckets, 0x5e6 wrong as in 143).

### Attempt 162, prediction written before the compile

One change to 126: `unsigned short ia`, `ib`, `ic` and `id = 0xffff` as four plain locals behind the vectors, in place of the array.

Predicted: the three indices are PHIs of 025t at the search header, in front of `d`; the start of `merged` then takes g = `b`, t = `d$X`, h = `d$Z`, and with the 033t names of 126 for `d` the header and the join coalesce first: one variable for the start, two blocks fewer than 126, retail's order of the `continue` blocks, `i + 1` and the offset in r8 and `sl`; the block order of 125 with the found code at the end of the chain, 4844 bytes within 8; 1885 to 1888 insns; exit copies not retail's, because the found join keeps J's PHI order.

Result: 4800 bytes, frame 380, 158 / 65 lines, raw 2735 / 1531 outside relocations, 1873 insn lines, 147 blocks, 471 buckets. Held: g 430, t 54, h 260, one variable for the start, the block order, the exit copies. Not held: the size (the two ends of `push_back` to `ext->vertexIndices` are merged, 40 bytes, as in 111 and 123), and the found code does not stand at the end of the chain: it stands in front of the latch, behind the exit copies of `wb`, at 0xd80 as in retail and in 143. vrp1 leaves the `wb` arm as a block of the loop when it threads it, so no steering store is needed for that place. Saved as `-form162.patch`.

| row | 162 |
|---|---|
| size, lines | 4800, 158 / 65 |
| buckets, `sl` / `r8` | 471; 0x5e6, 0x5ea, 0x10d8, 0x10da exchanged as in 143 |
| slot 36 | right (0xfca; 143 has 20 / 36 wrong at 0xe66, 0xeaa, 0xfc0, 0xfca) |
| slots 20 / 52 | exchanged in the whole function (0xd9a, 0xe64, 0xe66, 0xea8, 0xeec, 0xf2e, 0xf7a, 0xfb8, 0xfc0, 0x1182, 0x1192); 143 has only 0x1182 and 0x1192 |
| `wb` exit (0xd62) | three stores, `cX` (sp+20 to sp+8), `id` (`fp` to sp+28), `ic` (sp+84 to sp+4); retail has five (sp+24, sp+16, sp+8, sp+28, sp+4) |
| `wa` / `wc` exit (0xa52) | 20 lines differ; `id` in sp+28 for retail's sp+16 |
| corner comparisons | 8 exchanged: X of `b` (0xaea, 0xbea, 0xbf6, 0xc26) and Z of `b` (0xb02, 0xc0e, 0xc3e, 0xcfa) |
| tail | the two ends of `push_back` merged (0x1232 to 0x1256 missing), `strh` order at 0x106c and 0x122e, `ib` / `ic` / `id` at 0x1024 |

Names of 162 in 073t (header, T, J): `b$Z` 14, 11, 8; `b$Y` 1346 to 1348; `b$X` 1349 to 1351; `c$Z` 1352, 1353, 1425; `c$Y` 1426, 1314, 6; `c$X` 1098, 1245, 739. The pool behind `merged` starts with the released header PHIs of the three plain indices (`id_14`, `ic_11`, `ib_8`), and `b` is created Z, Y, X, so Z of `b` is low and X high: the reverse of what the comparisons need. The low triple cannot reach X of `b`: it would have to lie six places further down, and `merged` always takes 13.

### (2), (3) What the plain forms can and cannot have (from the dumps of 126 and 162)

**Retail's exit copies need a late `id`.** Out-of-SSA emits the copies of an edge in the reverse order of the PHIs of its destination. Retail's `wb` exit (`cX`, `id`, `cZ`, `ic`) needs the PHI order `ic`, `cZ`, `id`, `cX`, and its `wa` / `wc` exit (`dZ`, `dY`, `cY`, `dX`, `id`) needs `id`, `dX`, `cY`, `dZ`. In both the parts of `c` are not neighbours, so the order is not an order of creation (the scalar replacements of one vector are created together, in 033t and in 073t alike); it is the rising order of names of an SSA update or of the loop-closed PHIs, made when `ic`, `id`, `c` and `d` were all scalars. `c` is scalar from 073t on (`transformVect` takes its address and is inlined late). With `id` a scalar before 073t, in every variant:

| variant | when `id` is scalar | what happens to the `wb` arm | found join |
|---|---|---|---|
| index array behind the vectors (126) | 033t | vrp1 threads it through T | copy of J; PHIs `j`, `d`, `ids`, then `b`, `c` of 073t |
| four plain indices (162; 111 with the reads in front) | 025t | the same | copy of J; PHIs `ib`, `ic`, `id`, `j`, `d`, then `b`, `c` |
| only `d` and `id` apart, the triangle in a struct | 025t / 033t | the same | copy of J; `id`, `d` first, the struct's scalars behind |
| any of them with a statement on the break path | | vrp1 threads into that block; its PHIs for `ic`, `id`, `d` are made then, in name order | `c` is appended at 073t, behind `id` |

vrp1 cannot be kept from the thread: the PHI argument of `id` on the `wb` edge is the asserted `index` (range [0, 65534]), and T holds 6 real PHIs and the test, far below the limit of 15. So the steering store and the preset of `ic` fall away with plain locals (162 has neither, and no member order), but `cZ` can never stand in front of `id` there. `id` must stay in memory until 073t, and for that it must share an aggregate with a member whose address is taken (`a`, `b` or `c`): a corner or index struct of its own is split in 033t, because nothing takes its address. The partition "`d` early, `id` late" fails by the names (calculated, not compiled): it needs `ic < cZ < id` below the 033t names of `d` (40 to 250 in 126 and 162) and `cY` between X and Z of `d`.

**Declaration order and index reads.** The order of the PHIs at the search header is 025t (plain scalars in declaration order), 033t (`d`, array elements), 058t (`b`, `c`, MPT), and the pool is its reverse behind the outer header's. The index reads must stay behind the constructors of the vectors (the cause of 111, round 60). With the array declared behind `d` the start of `merged` gets g = `b`, t = `ids$1`, h = `ids$3` and splits (126); with plain indices it gets t = `d$X` and does not (162).

### The count of T (new, from the rule of round 71)

`thread_across_edge` gives up above 15 real PHIs and statements. T in 143 has 12 real PHIs (`ib`, `ic`, `id`, three each of `b`, `c`, `d`) and two statements at dom1 (the copy `quad$id_253 = quad$id_1215` that 073t leaves of the load, and the test): 14, so dom1 threads the `wb` arm, and the steering store is needed to give it a block to thread into. At vrp2 the copy is gone: 13. So "dom1 blind, vrp2 sees", the structure of attempt 132 (vrp2 threads `wb` into the block that crited makes on the break edge, whose loop-closed PHIs rise by T's names), comes without any conversion when T counts 16 at dom1 and at most 15 at vrp2: two more loads of changed quad members in T (they are copies at dom1 and are propagated away), or two more real PHIs in T with a J that still counts at most 15 (J has 13 and the test in 143, so one more PHI there, or two with no PHI of `j`). Not compiled: no natural statement that reads two changed members at the end of the loop body was found (a value that T defines and the found part uses needs a PHI in J; `neighbour = j` in the arms gives 15, one short; `&&` with a second index leaves a compare).

### What is settled

- 126's block order was lost by the start of `merged` (min(h, t) below g at out-of-SSA), and its 473 buckets were the three copies of that split. Plain locals do not give retail's `sl` / `r8`.
- Four plain vectors and four plain indices, the reads behind the vectors, have retail's block order, frame and found code at 0xd80 with no steering statement, no member order and no preset (162). This is the best natural form by structure; by lines it is 97 behind 143.
- No form in which `id` is scalar before 073t can have retail's exit copies. The quad's `id` and `c` are in memory together at vrp1 in retail.
- The steering store of 143 stands in for a count: T at 16 in dom1.

### Inferred statements

Those of `-form143.patch`; unchanged. In `-form162.patch`: `indexAt`, `else { j = 0; }`, the element type `unsigned int` of `merged` with the cast, the four sides in front of the test of `id`, the five-argument constructor of `SCollisionVertexIndex`, `d = q` in the arms with `other = d`, the counter in both arms, `d(0.0f, 0.0f, 0.0f)`. It has no quad struct, no steering store and no preset.

### Next steps

1. Stay on 143. Look for retail's reason for T to count 16 at dom1: two reads of changed quad members between the arms and `if (quad.id != 0xffff) break;` that leave no code, or two more scalars that the arms change. Count T and J in `074t` and `115t` of a candidate before judging its listing (`build/r74/tcount.py dir pass...`).
2. A form with `id` in memory until 073t but outside the struct of `c` does not exist without an address taken; do not try index arrays or plain indices again.
3. 162 has the slot 36 right and one clean exchange 20 / 52 where 143 has 20 / 36 and 52 / 20: compare the weights of the three spilled values in the ira dumps of 162 and 143 for the cause of row (C).
4. Unchanged open rows of 143: `sl` / `r8` at 0x5e6 (three insns in front of gcse1 that leave no code; 126 shows that three copies between two variables of one value do it), the slots 20 / 36 and 52 / 20, the exit copies at 0xa52 and 0xd62.

### Tools of this round

`build/r74` holds the scripts of round 73, the sources `f126.cpp`, `f143.cpp`, `f162.cpp`, `notes.txt` and new: `phb.py dir pass regex` (real PHIs of the blocks whose PHIs match), `tcount.py dir pass...` (real PHIs and statements of the test block T in the loop). The dump directories were deleted.

## Round 75 (2026-12-27, r75-w2): attempt 163, 163 in total, parked

Subject: the count of the test block T of the search loop (`if (quad.id != 0xffff)` behind the arms). Round 74 found that T counts 14 for jump threading in dom1 and that a T of 16 in dom1 and at most 15 in vrp2 would give the structure of attempt 132 without its conversion. Attempts 143, 132 and 129 were rebuilt unchanged with dumps in `build/r75` (no attempts): 143 has 4840 bytes and 61 / 13 lines, 132 has 4836 bytes and 60 / 19 lines, 129 has 4844 bytes and 72 / 17 lines, all as recorded. One changed form was compiled (attempt 163); three unrelated snippets were used.

### The limit, measured

Three snippets (`build/r75/sn/sn5_12.c`, `sn5_13.c`, `sn5_14.c`: joins that count 14, 15 and 16) show the limit of `thread_across_edge` in this compiler: a block of 14 and of 15 (real PHIs plus statements, the test included) is threaded, a block of 16 is not. So "above 15" is exact.

A second point from reading the passes and the dumps: the threader of vrp2 evaluates only the final condition with ranges. dom1 looks conditions and comparison assignments up in its table and follows copies, but it does not look through a type conversion. That is why 132 (corner index as `int`, converted to `unsigned short` in the arms) is left alone by dom1 although its T counts 14: dom1 cannot decide `corner != 0xffff`, vrp2 can.

### The coordinator's ideas, counted

T of 143: 2 in 064t (the quad is in memory), 12 real PHIs + 2 statements = 14 in 073t and 075t (dom1), 13 in 115t (vrp2). T of 132: 14 and 13. The join J behind the loop in 143 at vrp2: 13 PHIs + test = 14.

| idea | allowed by the listing | T in dom1 | result |
| --- | --- | --- | --- |
| (a) `for (...; j < count && quad.id == 0xffff; ++j)` | no: retail's latch at 0xb76 to 0xb9c is load, add, store, compare of `j` and nothing else, and the push at 0xd8a stores the `j` of the turn that found the quad | the test of `id` stands alone behind the test of `j`, with one predecessor | not threadable; the test stays in the latch |
| (a) reversed, `quad.id == 0xffff && j < count` | no | one TRUTH_AND of two comparisons: 18 in dom1, 17 in vrp2 | never threaded |
| (a) `do ... while (quad.id == 0xffff && ++j < count)` | the latch fits | 14 | structure of 129 |
| (b) the quad copied whole by value | no: 68 bytes stay a block copy (real code) | - | - |
| (b) a corner (`vector3df`) by value, member functions, integer promotion, `bool` conversion of the test | yes | 14 (esra dissolves the vector; the front end folds the promotion and `(int)(a != b)`) | no change |
| (c) local flag `found = quad.id != 0xffff; if (found) break;` | yes | 15 | threaded by dom1 as 143 without its store |
| (c) flag or neighbour index set in the accepting arms and tested in T | yes | 13 PHIs + 2 = 15 | threaded by dom1 |
| (c) constant flag set at the break and tested at J | yes | 14 | J is threaded in vrp1: block structure of attempt 159, frame 388 expected; not compiled |
| (c) `index` declared in front of the loop | yes | 14 (its PHI in T is dead unless it is used behind T) | no change |
| (d) one more load or store of a quad member in T | yes | 15 each; two are needed | none found that the function uses; `quad.other = j` in front of the test gives 15 |
| (d) the sides computed on the break path | no: retail zeroes `sides[4]` at 0xd9e and computes the twelve differences behind the push at 0xd80 | - | - |
| member flag `quad.isQuad = quad.id != 0xffff; if (quad.isQuad) break;` | yes (the flag leaves no code) | 16 | attempt 163 |

Also refuted by the listing: index members wider than 16 bits (retail has the shift pairs of `unsigned short` at 0x1018 to 0x103c and 0x1206 to 0x1220).

Every spelling that reads as natural counts 14 or 15. The only construct found that counts 16 in dom1 and at most 15 in vrp2 is a stored member: the store adds the copy that late scalar replacement leaves (16 = 12 PHIs, copy of `id`, comparison, copy of the store, test), and forwprop3 behind dom1 folds the flag into the test, so that vrp2 sees `if (quad$id != 65535)` with 13.

### 132 against 143, by rows

143 differs at 05e6 05ea, 0a56 to 0a68, 0a76 0a78, 0d64 to 0d7e, 0d8a to 0d8e, 0e66 0eaa 0fc0 0fca, 1012 1018 10b2 10d8 10da, 1182 1192, 1200 to 1218, 1222, 12d4. 132 has the four slot rows 0e66, 0eaa, 0fc0, 0fca right (slots 20 and 36) and loses the rows of the index register and of `corner` (0900 0906 090e 0916 0bba 0bc0 0ce6 0ce8, and 0d76). The exit copies in 132t are the same in both (`wb`: cX, id, cZ, ic; `wa` / `wc`: dZ, dY, id, cY, dX), and the names of T in 132 fail the name condition at the same single place as 143 (`id < dX`). So the structure of 132 without the conversion was expected to be 143 minus the four slot rows.

### Names

`ps.py` on the rebuilt dumps of 129, 132 and 163: no member order meets the name condition (`ic < cZ < id < dX < cY < dZ`, `id < cX`, `dY < dZ`, with the thresholds of `merged`), also without the preset of `ic` as a fixed point, and none with one extra scalar of one to six names at any place (`ps.py f163 0 1`). With one failure allowed the same five orders as in rounds 67 to 73 come out (`ib ic d b c id` failing `id < dX` is the present one). The structure does not change the pool: the loads in T take no pool names.

### Attempt 163

One change to 143: the member `int other` and the store `quad.other = j;` on the break path are gone; in their place the member `bool isQuad` (same place, last member) and `quad.isQuad = quad.id != 0xffff; if (quad.isQuad) break;`.

Prediction (written to `build/r75/notes.txt` before the compile): T counts 16 or 17 in dom1, dom1 threads nothing through T, forwprop folds the flag, T counts 13 in vrp2 and vrp2 threads the `wb` arm into the block on the break edge; frame 380; slots 20 / 36 right at 0xe66, 0xeaa, 0xfc0, 0xfca; none of the index rows of 132; about 48 lines; exit copies still wrong. Open risk named: the arms with unchanged `id` are threaded later than in 143.

Result: 4840 bytes, 57 / 13 lines, raw 1741 / 606 outside relocations, 471 buckets (as 143). T counts 16 in dom1 (074t: 12 real PHIs, `quad$id_253 = quad$id_1217`, the comparison, `quad$isQuad_1060 = quad$isQuad_254`, the test); dom1 threads four jumps, none through T; forwprop3 replaces `quad$isQuad_254 != 0` with `quad$id_1217 != 65535`; T counts 13 in 115t; vrp2 threads nine arms of T to one copy and the `wb` arm (block 64) to its own; dom2 threads nothing. The differing rows are exactly those of 143 without 0e66, 0eaa, 0fc0, 0fca: the prediction of the structure and of the slots held, the index rows of 132 did not appear, and nothing else moved. The estimate "about 48 lines" was wrong by the measure (it took 132's count less its index rows; the right base was 143's 61 less 4). Exit copies in 132t unchanged (`wb`: cX, id, cZ, ic).

| row | 143 | 163 | retail |
| --- | --- | --- | --- |
| size, lines all / masked | 4840, 61 / 13 | 4840, 57 / 13 | 4840 |
| buckets in gcse1 | 471 | 471 | 473 (from the order at 0x5e6) |
| 0x5e6 / 0x5ea | `sl` / `r8` | `sl` / `r8` | `r8` / `sl` |
| slots at 0xe66, 0xeaa, 0xfc0, 0xfca | 36, 20, 36, 20 | 20, 36, 20, 36 | 20, 36, 20, 36 |
| slot at 0x1182 / 0x1192 | 20 | 20 | 52 |
| exit copies at 0xa52 | differ (0a56 to 0a68) | same rows differ | - |
| exit copies at 0xd62 | differ (0d64 to 0d7e) | same rows differ | - |
| 0xd8a to 0xd8e | differ | same rows differ | - |
| corner comparisons 0x900 to 0xce8 | right | right | - |

`-form163.patch` is saved as the new base: 4 lines better than 143, with one steering part replaced by another of the same weight (no fewer steering parts).

### New compiler findings

- The limit of 15 is exact (14 and 15 threaded, 16 not), and it counts the copy that late scalar replacement leaves of a member store.
- A member flag stored and tested costs 4 statements in dom1 and 1 in vrp2 (forwprop3 folds it), a local flag 3 and 1, a member function 2 and 1.
- vrp2 threads only what its ranges decide at the final condition; dom1 fails at a conversion. These are the two ways to make dom1 blind and vrp2 see: a conversion on the value (132, costs the index rows) or a count of 16 (163, costs nothing in the listing).
- The slots 20 / 36 follow from which pass threads the `wb` arm, as round 74 supposed: they are right whenever vrp2 does it.
- Retail's store of the old `cX` to sp+24 on the `wb` exit is an RTL copy that is not in the tree; the order of the exit stores in the listing differs between 132 and 143 for the same tree order (sched2 mixes them with the restores of `sl` / `r8`), so a part of the rows at 0xd62 may follow from the row at 0x5e6.

### What is settled

- T counts 16 in dom1 in retail's structure, or dom1 is blind for another reason. No spelling without a stored flag reaches 16.
- With that, the open rows are three: `sl` / `r8` at 0x5e6 with its followers (10d8, 10da and probably part of 0d64 to 0d7e), the exit copies at 0xa52 and 0xd62 (name condition, no solution by member order or one extra scalar), and the slot 52 / 20 at 0x1182 and 0x1192.

### Inferred statements

Those of `-form143.patch` without the member `other` and its store. New in `-form163.patch`, marked there: the member `bool isQuad` and the test through it (steering; retail's spelling is not known, the flag leaves no code).

### Next steps

1. Work from 163. Look for what in retail's source makes four statements of the test in dom1: a stored flag is one answer; a struct that really carries such a member (for example a count of corners, 3 or 4, set in the arms and tested) would be a natural one, but a count set in the arms makes a 13th PHI and 15, so it must be stored in T itself.
2. Row 0x1182 / 0x1192: compare the weights of the three spilled values in the ira dumps of 163 and 162 (162 has one clean exchange 20 / 52).
3. Row 0x5e6: three insns in front of gcse1 that leave no code (unchanged since round 74).
4. Exit copies: no member order solves the names; the remaining freedom is in what creates names between `merged` and the quad in 073t.
5. Do not try again: the test in the loop condition, flags set in the arms, a flag tested at J, wide index members, sides on the break path.

### Tools of this round

`build/r75` holds the scripts of round 74, the sources `f129.cpp`, `f132.cpp`, `f143.cpp`, `f163.cpp`, the snippets in `sn`, `notes.txt` and new: `rl.py lo hi ...` (retail listing by offset from `build/r36/ret_ccl.dis`). `tcount.py` finds T only when the final condition tests `id`; for 163 it works from forwprop3 on, the count in dom1 was read from 074t. The dump directories were deleted.

## Round 76 (attempts 164 to 167)

Base: attempt 163 (`-form163.patch`, 4840 bytes, 57 / 13 lines, 1885 insns in front of gcse1, 471 buckets). Four attempts were compiled this visit, 167 in total. No match. The body in `src` is unchanged.

### Rebuilds for dumps (unchanged forms, not attempts)

| form | size | lines all / masked | raw bytes differ / outside relocations | insns, buckets |
|---|---|---|---|---|
| 163 | 4840 | 57 / 13 | 1741 / 606 | 1885, 471 |
| 129 | 4844 | 72 / 17 | 2694 / 1486 | 1885, 471 |
| 131 | 4832 | 102 / 29 | 2194 / 1049 | 1889, 473 |
| 132 | 4836 | 60 / 19 | 2988 / 1734 | 1887, 471 |
| 106 | 4844 | 82 / 28 | 2691 / 1483 | 1885, 471 |
| 107 | 4836 | 142 / 39 | 2797 / 1573 | 1889, 473 |
| 127 | 4844 | 76 / 19 | 2698 / 1490 | 1885, 471 |
| 128 | 4876 | 638 / 232 | 3942 / 2618 | 1890 (142 blocks), 473 |

All reproduce the figures of the earlier sections.

### (1) Where the extra insns stand and what becomes of them

Counted in `145r.fwprop1`, the last dump in front of gcse1 (`idf.py pass formA formB` lists the difference by source line and pattern).

- 131 against 129, +4: three pairs `ashift 16` / `lshiftrt 16`, one in each convexity arm (the stores `quad.ic = index`, `quad.id = index`, `quad.ib = index`), and two copies fewer. combine removes all three pairs: every set of `index` is a zero-extending load or the constant, so the low 16 bits are known. Nothing of them is in the listing.
- 132 against 129, +2: one pair at the head of the guarded block (`corner`). combine turns it into a copy `corner = index`; the copy stays (`mov fp, r3` at 0x928) because `index` gets a low register and `corner` gets `fp`.
- 107 against 106, +4: three SF copies in the block of the ways that keep the corner (the position of the own `other` copied to `d`) and one SI copy `i.35 = (unsigned int) i` in front of the loop over `merged` (107 has `merged[k] == i` without the cast). None leaves code.
- 128 against 127, +5: not of this kind. The locals for the relative indices duplicate the subtractions into two blocks, `++countcol` gets copies, and the function has 142 blocks; the difference is real code.

| construct | how known | insns added in front of gcse1 | dom1 (count of T, `wb` arm) | vrp2 | exit copies |
|---|---|---|---|---|---|
| `int index`, conversion in the three assignments | 131 | +4 (three shift pairs, all deleted by combine) | 14, blind at the conversion, 4 threads | threads `wb`, 14 threads | the conversion is a statement of the `wb` arm, its exit edge costs 1 and is tried first: the join takes the partition of the loop header, `wb` exit has no copy, `wa`/`wc` exit has 8 |
| `int index`, one conversion local behind the test | 132 | +2 (one pair; a copy stays as code) | 14, blind, 4 threads | threads `wb`, 14 | trees of 163; the pool of 073t is shifted evenly |
| `int index`, the conversion in front of the test, test on the converted value | 166 (with the flag) | +2 (one pair in the guard block; the copy stays, `mov fp, r3` in each search arm) | 16 by the flag; without the flag dom1 knows `id` and threads `wb` | 14 | the pool is mixed: the guard block is copied by the threads of vrp1 with the conversion in it |
| conversion written in the comparison, `(unsigned short)index != 0xffff` | calculated | +2 | FRE gives the arms the conversion that the test dominates: the tree of 166 | as 166 | as 166 |
| inline setter of the corner with an `unsigned short` parameter | calculated | +2 | the argument conversion stands where the call stands: 132 with the call behind the test, 166 with the test inside | | |
| `int` parameter or result of `indexAt` | calculated (163 has the `int` parameter) | 0: the conversion of a load folds in the tree | none | none | none |
| `i` through `unsigned int`: `i == merged[k]` | 164 | +1 (copy in front of the loop, propagated by gcse1) | unchanged (16 by the flag) | unchanged | trees of 163, but the pool is mixed and four corner comparisons turn; 0xac has the operands exchanged |
| `j` through `unsigned int` | in every form | 1, present: `D = (unsigned int) j` at the join, no code | | | |
| index buffer as byte pointer, cast at the use | 165 | +1 (`indices.32 = (const short unsigned int *) indices`, propagated by gcse1) | unchanged | unchanged | unchanged, pool shifted evenly, the object differs from 163 in no byte of the function |
| own `other` with position and index (107) | 107 | +3 SF copies, +1 for the missing cast | 14, dom1 threads `wb` (5 threads) | | `d` is not written in the search arms, which the stack slots of retail contradict |
| position and index of the neighbour's corner in a small struct copied whole | calculated | the late scalar replacement splits it; the tree of 107 | as 107 | | |
| `vertexAt` of 128 | 128 | +5, real code | 14, 3 threads; vrp1 49 | 14 | block structure lost |
| conversions of `positions->stride` | calculated | 0: the zero-extending load is one insn in every spelling | none | none | none |

The count of T in dom1 is 14 in all forms without the flag (12 PHIs, the comparison, the test) and 16 with it (read from 074t in round 75; `tcount.py` does not find T behind the flag).

### (2) Combinations with 1888 to 1919 insns and retail's threading

The limits were recalculated from the hash values of 163 and 131: `k + 1` hashes to 8264 + reg(k), `i + 1` to 8264 + reg(i), `ivtmp + 6` to 8269 + reg(ivtmp), the three frame addresses to 8140, 8188 and 8240. In 163 reg(ivtmp) is 215 and reg(i) is 356. Retail's order (`i + 1` in front of `ivtmp + 6`) needs (8269 + 215) mod n >= n - 136. That holds for n = 473, 475 and 477 (1888 to 1911 insns) and fails for 471 and for 479 (1912 to 1919). With 471 buckets it would need 7 or more temporaries fewer below `ivtmp` (163 has 25, and retail's exits hold the same stores as ours, so the same temporaries).

Result: one form reaches it without the flag, attempt 167 (132 with the byte pointer of 165): 1888 insns, 473 buckets, dom1 blind at the conversion, vrp2 threads the `wb` arm, exit trees of 163. It pays with the index rows of 132 (two registers for the index). No form reaches it with the flag and one register:

- every `int index` form puts the conversion either into the `wb` arm (131, the exit edge then costs 1 and the join takes the other partition), behind the test (132, two registers), or in front of the test (166, two registers and a mixed pool). FRE, PRE and the sink pass move none of these.
- natural statements that add an insn and no code, found this visit: one, the cast of the index buffer (165). 165 has 1886 insns. Two more of this kind were looked for and not found: every other pointer of the function is typed where it is defined (`positions`, `primitives`, `streams`, `transform`) or its cast has one use in the same extended block, which cse1 removes before the count; the only sign conversions with several uses are those of `j` (present) and `i` (164, mixes the pool).

So the row 0x5e6 with the flag and one index register needs two more insns of the kind of 165, and no natural source for them is known.

### (3) Names

`ps.py` on 131, 132, 165 and 167 gives the pool of 163 shifted evenly (thresholds 163 (936, 1014) (949, 1027) (962, 1040); 131 +4; 132 +2; 165 +9; 167 +11) and the same five member orders with one failure: `ib d ic b c id` (`dX < cY`), `ib ic d b c id` (`id < dX`, the order in use), `id d ic b ib c` (latch of Y of `c`). No order meets all conditions with `int index`. 164 and 166 have a mixed pool; 164 has no order with one failure, 166 has five others (`dX < cY` or `cZ < id`).

Which rows follow from the row 0x5e6 alone, read from 167 (0x5e6 right, exit trees of 163):

- 0x5ea, 0x10d8, 0x10da: follow.
- 0xa52 to 0xa78 (`wa` / `wc` exit): the restores follow (`r8` from sp+212, `sl` from sp+216). What is left is one exchange: ours stores `id` (sp+4) and loads sp+212 in front of the store of X of `d` (sp+28) and the load of sp+216, retail the other way round, and r0 / r1 are exchanged in the six rows behind it. This is the name condition `id < dX` and nothing else.
- 0xd62 to 0xd7e (`wb` exit): the restores follow. The order of the other stores cannot be read from 167, because its index is in two registers and the copy of the index comes last there. In 163 the order is retail's (`id` first, sp+84 in front of sp+44) and only the reload registers differ; whether they follow needs a form with 473 buckets and one index register.
- 0xd8a, 0x1012 / 0x1018, 0x1182 / 0x1192, 0x1200 to 0x1222: do not follow (unchanged in 131, 166 and 167).

### (4) The slot at 0x1182 / 0x1192

The spilled numerator of the first angle test (pseudo 852, frequency 2) joins the first slot group, in falling order of frequency, that it does not overlap. In all forms the group of Y of `c` (frequency 182) stands in front of the group of the byte size of `merged` (179), so it lands in sp+20; retail has it in sp+52, so retail has the byte size in front. With equal sums the lower pseudo number wins, so retail needs Y of `c` at 178 or less, or the byte size at 183 or more. The frame order of the two groups does not change with that (it goes by the sum of a group, 367 against 189).

Composition, block frequencies at ira time solved from the costs of pseudos that live in one block:

- byte size: two references in the header of the outer loop (frequency 880, 88 each) and three in the growth code of `merged` (1 each): 179. Retail has the same insns, and the growth code is too cold to give more.
- Y of `c`: three references in the first block of the body (frequency 440, 44 each: the store behind `transformVect` and the two reads for `ac` and `bc`) = 132; three reads in the block of the convexity numerators behind `if (index != 0xffff)` (frequency 62, 6 each) = 18; four corner comparisons (4, 3, 1, 1); the two latch copies between Y of `c` and its second partition (18 together); five on the exits.

Since the code is the same, only block frequencies can differ, and they are fixed by the profile pass (040t): the body has 440 of 880 because `if (isMerged) continue;` is predicted 50% by the continue heuristic; the numerator block has 62 of 87 because `index != 0xffff` is predicted 72% by the opcode heuristic; the search loop runs 11 times for two exits at 4.5% each. The body frequency cannot be the cause: a small function with the same loop (seven snippets in `build/r76/sn`) gives 450 of 880 for the flag, for an inline bool function and for `if (!isMerged) {`, and 255 for `k` tested behind the loop; 255 would scale every pseudo of the body against those of the header and the loop over `merged` and reorder the frame, which matches retail now. So the deciding references are the ones inside the search loop: retail's profile has the numerator block at 49 or less (prediction of the guard at 56% or less), or the search loop as a whole about a tenth less frequent than ours. No spelling of the guard with another prediction and the same code was found (`index == 0xffff` with `continue` gives the same 72%; a test `<` on an `unsigned short` is folded to `!=` by the front end). This row is therefore a second trace, besides the count in dom1, that retail's search loop is not spelled as ours at the time of the profile pass.

### (5) Attempts, each with the prediction written before the compile (`build/r76/notes.txt`)

| attempt | change | size | lines all / masked | insns, buckets | `sl` / `r8` at 0x5e6 | slots 20 / 36 / 52 | exit copies | corner comparisons | saved |
|---|---|---|---|---|---|---|---|---|---|
| 164 | 163 with `if (i == merged[k])` | 4840 | 66 / 15 | 1886, 471 | exchanged | right / right / wrong | as 163 | four exchanged (Z of `b`: 0xb02, 0xc0e, 0xc3e, 0xcfa) | no |
| 165 | 163 with the index buffer as byte pointer, cast in `indexAt` | 4840 | 57 / 13 | 1886, 471 | exchanged | right / right / wrong | as 163 | right | no (same bytes as 163) |
| 166 | 165 with `int index` and `const unsigned short corner = index; if (corner != 0xffff)` | 4828 | 117 / 40 | 1888, 473 | right | right / right / wrong | six stores on the `wa`/`wc` exit, which jumps into the `wb` exit | X and Z of `b` exchanged | no |
| 167 | 132 with the byte pointer of 165 (no flag) | 4836 | 62 / 19 | 1888, 473 | right | right / right / wrong | trees of 163; listing see (3) | right | `-form167.patch` |

**164.** Predicted: one copy in front of the loop, 1886 insns, no code, `cmp r4, r2` at 0x9e and 0xac. Found: the count and the copy as predicted. Wrong: in the loop the load has SSA version 43 and the hoisted conversion 1312, so the tree puts the load first and 0xac is `cmp r2, r4` as in 107. Not predicted: the name of the conversion is made by the header copy and PRE, so the pool of 073t is mixed. The cast `static_cast<int>(merged[k]) == i` stays.

**165.** Predicted: one statement `indices.N = (const short unsigned int *) indices` in the outer body as `vertices.36` now, one copy insn, propagated by gcse1, no code; open whether the pool shifts evenly. Found: all as predicted, and the pool shifts evenly. The function differs from 163 in no byte.

**166.** Model question: which rows follow from 0x5e6. Predicted: 1888 insns, 473 buckets, 0x5e6 right, threads 47 / 4 / 14, exit trees of 163; `index` in `fp` or in r3, not decidable (the cost of `fp` for the loads is about the gain of the copy). Found: count, buckets, 0x5e6 and threads as predicted; `index` in r3. Refuted: the exit trees. The conversion stands in the guard block, which vrp1 copies for the ways without a corner, and the pool is mixed. Not usable for the question.

**167.** The same question on 132, whose exit trees are those of 163. Predicted: 1888 insns, 473 buckets, 0x5e6 / 0x5ea / 0x10d8 / 0x10da right, dom1 blind, vrp2 threads `wb`, the index rows of 132 stay. Found: all as predicted; the reading is in (3). Saved as `-form167.patch`: the only saved form with retail's bucket count and retail's threading. It is 5 lines worse than 163 and has no fewer steering parts (the preset of `ic`, `int index` with `corner` in place of the flag), so 163 stays the base.

### New compiler findings

- A statement that only casts a pointer or changes the signedness is a copy insn at expand. cse1 removes it when all uses are in the same extended block; otherwise it is counted in front of gcse1, and gcse1's copy propagation removes it with no code. Operand and result must both have more than one use, or the statement is merged into its neighbour (a load, an addition).
- What such a statement does to the pool of 073t depends on where it is made. Made at gimplification in straight-line code (165; the three temporaries of 131) it shifts every name evenly. Made in a loop header that the header copy duplicates (164) or in a block that a jump thread copies (166) it mixes the pool.
- The shift pair of an `int` to `unsigned short` conversion is two insns in front of gcse1; combine deletes it when every set of the source is known to have 16 bits, and leaves a copy when source and result are two pseudos.
- gcse1's bucket order for this function is given by the six hash values above; 473, 475 and 477 buckets give retail's order with the pseudo numbers of 163, 479 does not.
- The profile of the loop over `merged` is 50% into the body for the flag with `continue`, for an inline bool function and for the inverted `if`; `k` tested behind the loop gives 29%. The frame layout confirms the 50%.

### What is settled

- `int index` cannot be retail's spelling in any of its three places for the conversion (131, 132, 166), and it does not help the names (the pool is the same, shifted).
- The row 0x5e6 carries 0x5ea, 0x10d8, 0x10da and the restores of `sl` / `r8` on both exits, not more. On the `wa`/`wc` exit the rest is exactly the name condition `id < dX`.
- The row 0x1182 is decided inside the search loop (profile of the guard or of the loop), not by the body or the growth code.

### Inferred statements

Those of `-form163.patch`, unchanged. In `-form167.patch`, marked there: `int index` and `corner` (refuted as retail's spelling), the preset `ic(0xffff)`, and the byte pointer for the index buffer with the cast in `indexAt` (no evidence in the listing; it leaves no code).

### Next steps

1. Row 0x5e6: 165 is one insn nearer with no byte changed; two more statements of that kind are needed (a cast or sign change whose operand and result both have uses in other extended blocks, made in straight-line code). None is known. Do not look for them in `int index` or in the loop over `merged`.
2. Row 0x1182 and the count of 16 in dom1 point at the same place, the spelling of the search loop at the time of the profile pass. A spelling in which the guard is predicted at 56% or less, or the loop runs fewer times, with the same code, would decide both; calculate the predictors of a candidate in the 040t dump before a compile (`tp.py` prints them).
3. Exit copies: unchanged, no member order solves the names.
4. Do not try again: `i == merged[k]` without the cast, a conversion of the index in the guard block, `k` tested behind the loop.

### Tools of this round

`build/r76` holds the scripts of round 75, the sources `f106.cpp`, `f107.cpp`, `f127.cpp` to `f129.cpp`, `f131.cpp`, `f132.cpp`, `f143.cpp`, `f163.cpp` to `f167.cpp`, `notes.txt`, the snippets in `sn`, and new: `idf.py pass A B` (insn difference by source line and pattern), `cp.py dump` (copies between named pseudos), `cl.py dir` (the coalesce attempts of out-of-SSA for the names of `c`), `bf.py` / `rf2.py` (block frequencies at ira time and the references of a pseudo), `tp.py dir` (predictors of the search loop at 040t), `bfq.py dir` (frequency of the body block through the tree passes). The dump directories were deleted.

## Round 77 (2026-12-27, r77-w3): attempts 168 to 170, 170 in total, parked

Subject: the coordinator's lead that a test folded after the profile pass, or an empty inline call, lowers the numerator block behind `if (index != 0xffff)` from 62 to 40 to 49 and so puts the numerator of the first angle test into sp+52 (row 0x1182 / 0x1192). Base: attempt 163 with the byte pointer of 165 (`build/r77/f165.cpp`, rebuilt unchanged with dumps and `-fira-verbose=5`: 4840 bytes, 57 / 13 lines, raw 1741 / 606; no attempt). Three of the six attempts of this visit were used; three were left, because no further form had a calculated prediction inside the window below. No snippets. All are scratch compiles with the limit 186. No linked run was made, `src` and `config` are unchanged, and the body in `src` stays the open extra of 4840 bytes. `-form163.patch` stays the base; nothing new is saved. Predictions and results as written before and after each compile are in `build/r77/notes.txt`.

### Models built and validated on 165 (no compile)

- `fm.py`: the frequencies of 040t solved from the dumped edge probabilities; 164 blocks, none off. Edits: a probability, or a folded guard in front of a block.
- `slotsim.py`: ira's `coalesce_spill_slots` replayed from the flattened live ranges (`-fira-verbose=5`) and the frequencies of the Slot lines: 61 sets, all equal to the dump. The pseudos are sorted by falling frequency, ties by number, and each joins the first set whose ranges it does not cross.
- `rq.py`, `scale.py`: references of a pseudo by block at 174r with the block frequencies of 157r.cse2 (mapped by insn uid; the block numbers change between the two dumps). The absolute sums are not exact (regional allocation), the differences between two forms are.
- `bsim.py`: `bbro_zero.py` on the form's dumps; it reproduces the order of 165, 168 and 170 (141 blocks), and takes scaled frequencies.

### (1) The calculation, checked

Y of `c` is r226 (182), the byte size of `merged` r343 (179), the numerator r853 (2). With the numerator block (asmcons bb 62, tree bb 101 / 102) at REG_FREQ 4, that is a block frequency of 40 to 49, r226 has 176 and r853 moves into the set of r343; the nine spilled pseudos with references in that block lowered together move nothing else. At REG_FREQ 5 (50 to 59) nothing moves: 179 ties and r226 wins by its number. At 3 (30 to 39) 49 pseudos change their set. So the window for the slot alone is 40 to 49, as the lead says, and an empty call as first statement of the guarded block gives 51.2 percent (opcode and call predictors joined), 44 of 86.5.

What the lead leaves out: X of `c` (r205) has the same three references in that block. Its allocno in the search loop (ira loop 3) has cost 352 and priority 7 in 165 and is the last one popped that still gets a high register (r9). It keeps priority 6 or more only with a cost of 300 or more, that is at most 6 units of 8 lost. The numerator block at REG_FREQ 4 costs 6, and the join of the ways without a corner (asmcons bb 149, 119) then falls to 106 and costs a seventh: 296, priority 5.

### Places for a folded test or an empty call (040t frequencies by `fm.py`, slots by `slotsim.py` / `scale.py`, order by `bsim.py`)

| place | construct | effect at 040t | slot row | registers of the search loop | block order | names |
|---|---|---|---|---|---|---|
| first statement behind `if (index != 0xffff)` | empty call | guard 51.2 percent; bb 101 / 102 62 to 44, arms x 0.71; T 87 and J 16 unchanged | r226 175 | X of `c` loses r9 (compiled, 168) | lost at 0xfb0 | pool of 073t identical to 165 |
| the same block | folded pointer test | 53 (x 0.85) | 179, tie, no move | not compiled | kept by calculation | two asserts in the loop; `pairs.exe`: one failure, as 165 |
| the same block | folded test whose block holds a call | 43.5 (x 0.698) | as the empty call | as 168 by calculation | | |
| the whole search loop (test in front of `for`) | folded pointer test | every block of the loop x 0.85; J 16, triangle branch 4 | r853 into the set of r343 (compiled, 170: sp+52) | X of `c` keeps r9 (compiled, 170) | simulator: changes at place 49 for a scale of 0.87 or less | mixed in 170 (the test adds a predecessor to J) |
| the body behind the three transforms | folded pointer test | blocks 25 to 113 x 0.85, T and the latch unchanged | as the row above by calculation | | changes at place 49 | not compiled |
| the body of the outer loop behind `if (isMerged) continue` | folded pointer test | body 440 to 374 and everything in it | Y of `c` 161: below nine other pseudos, the frame order changes | | | not compiled |
| quad branch or triangle branch behind the loop | either | 11 to 9.8, or 4 to 3.8; REG_FREQ stays 1 | none | none | | |
| T (`quad.id` behind the arms) | folded test | vrp1 (064t) removes it before the late scalar replacement (073t): T counts 16 at dom1 only by the flag, as before | | | | |

`vertices` and `indices` cannot be folded: they are sums of the mapped address and an offset, and retail's tail keeps both tests as code. `this` and `ext` are not read through before the loop. `positions`, `primitives`, `segment` and `info` are. A pointer that is tested inside the outer loop is live round the back edge, so vrp1 creates an assert on both edges of the test.

A uniform scale s of all blocks of the search loop (`scale.py`): for s from 0.70 to 0.923 only r853 changes its set (to that of r343); from 0.924 up Y of `c` keeps 179 or more (the corner comparisons of Y at 43.3 and 32.5 and the join at 119 keep their unit). `bsim.py`: the order of 165 is kept for s of 0.88 and more and changes at place 49 of the chain for 0.87 and less. So the three rows together allow 0.88 <= s < 0.923. The folded tests give 0.85, 0.933 (other side begins with a call) and 0.698; 0.933 x 0.933 is 0.870. None lies inside.

### (2) Steering jobs

- The flag `isQuad`: a folded test in T is gone before dom1 and adds nothing to the count. An empty call has no statement after the main inliner. Neither replaces the flag.
- The preset `ic(0xffff)`: the pool of 073t is unchanged by an empty call (168) and shifted or mixed by a folded test; no form gives another creation order.
- Row 0x5e6: 168, 169 and 170 all have 1886 insns and 471 buckets. A folded test and an empty call add no insn in front of gcse1.

### (3) Exit copies

`replay.py check` holds on 165 (50 asserts, 36 consumed from the top, none below). `pairs.exe` on the base of 165: 212 single edits, none meets the name condition; pairs with insertions at natural places: 72 hits, all `I(47,13)` or `I(48,14)` (one more assert in the block `count > 1` of the index buffer's unmap) together with one more live thread PHI in front of the consumers 20 to 25. Single asserts at the places of a folded test near the search loop (chain 9 to 15, walk 17 to 22, and the split block of the false edge) keep one failure with the order in use. So no folded test and no empty call meets `id < dX`. 168 has the pool of 165; 169 and 170 have mixed pools and no order without a failure (`ps.py`).

### (4) Attempts

| attempt | change to 165 | size | lines all / masked | insns, buckets | `sl` / `r8` at 0x5e6 | slots 20 / 36 / 52 | exit copies | corner comparisons | saved |
|---|---|---|---|---|---|---|---|---|---|
| 168 | empty inline call (`trace(BatchGridTrace<int>::event)`) as first statement behind `if (index != 0xffff)` | 4832 | 292 / 205 | 1886, 471 | exchanged | two of the four rows 20 / 36 wrong; 52 wrong | differ (X of `c` is in sp+20, not r9) | nine of fourteen rows differ by the slot of X of `c` | no |
| 169 | `if (i < count - 1 && positions)` | 4840 | 65 / 15 | 1886, 471 | exchanged | right / right / wrong | as 165 | Z of `b` exchanged in four (0xb02, 0xc0e, 0xc3e, 0xcfa) | no |
| 170 | `j = i + 1; if (positions) for (; j < count; ++j)` | 4848 | 250 / 170 | 1886, 471 | exchanged | right / right / right | differ (mixed pool) | six differ (0xaea, 0xb78, 0xbea, 0xbf6, 0xc26, 0x12ae) | no |

**168.** Predicted: guard 51.2 percent, numerator block 44, no insn, threads 47 / 4 / 14, pool unchanged, r226 176, 0x1182 at sp+52; open whether a hard register of the arms changes. Found: the profile, the insns, the threads and the pool as predicted. Refuted: r205 loses r9 in loop 3 (cost 296, priority 5; r277 and r279 at priority 6 take r9 and r11), is spilled everywhere with 180, stands in front of r343 and takes r853 into its own set; the stride moves to `fp`; the block order is lost at 0xfb0.

**169.** Predicted: the loop x 0.85. Found: the question was not put. `i < count - 1 && positions` is one condition at 040t (`(count - 1 > i) & (positions != 0)`, no short circuit), so there is no pointer predictor and every frequency is that of 165. The temporaries of the joined condition mix the pool.

**170.** Predicted: loop x 0.85, X of `c` keeps r9, the numerator in sp+52, the block order changed at place 49. Found: the profile (header 77, guard block 74, J 16), r9 and sp+52 as predicted. Not predicted: the test adds a predecessor to J until vrp1 folds it, the pool of 073t is mixed (a zero run of 12 names for 9), X of `c` gets two partitions, and a block of the second unmap stands in line at 0x55a; the block order could not be read apart from that.

### New compiler findings

- An empty inline call changes no SSA name of the pool of 073t; a folded pointer test does when it stands where its false edge reaches a join with PHIs.
- `A && P` with a comparison A without side effects and a pointer P is one condition at the profile pass: P gets no predictor.
- Seen in the dumps of 165 and 168 (not proved by a match): the priority of a potential spill in ira falls with its cost (352 gives 7, 296 gives 5 for the same allocno), and two REG_FREQ units on three references are enough to exchange the last high register of a loop.
- A scale of the whole loop kept that register in 170; a change in one block of the loop did not in 168.
- The block frequencies of 157r.cse2 are those that ira uses; the block numbers of 174r differ, the insn uids do not.

### What is settled

- The slot row 0x1182 is not caused by the probability of `index != 0xffff` alone: no value of it meets the slot and the register of X of `c` together.
- A search loop that is 8 to 12 percent less frequent as a whole (0.88 <= s < 0.923) fits the slot row, the registers and the block order by calculation; the slot and the register part is confirmed by 170 at 0.85.
- Folded tests and empty calls do not replace the flag, the preset or the two missing insns, and do not solve the exit copies.

### Inferred statements

Those of `-form163.patch`; unchanged. The forms of this visit are not saved; their additions (the empty call of 168, the folded tests of `positions` of 169 and 170) are steering and have no evidence in retail.

### Next steps

1. Look for what makes the search loop enter at 44 to 46 percent of its guard in place of 50 (or run 8 to 12 percent less in another way) at 040t, with no edge into the join behind the loop and no new name: the candidates must be checked with `fm.py` (frequencies), `scale.py` (slots) and `bsim.py` (order) before a compile. The known folded tests do not reach the window.
2. A folded test must not be joined to a comparison with `&&`, and must not stand where its false edge reaches J.
3. Unchanged open rows: `sl` / `r8` at 0x5e6 (two insns short), the exit copies (`id < dX`; `pairs.exe` on 165 names `I(47,13)` / `I(48,14)` with one more live thread PHI as the only pairs).
4. Do not try again: an empty call or a single folded test in the block behind `index != 0xffff`.

### Tools of this round

`build/r77` holds the sources `f163.cpp`, `f165.cpp`, `f168.cpp` to `f170.cpp`, `notes.txt`, `go.sh` (with `-fira-verbose=5`), and new: `fm.py`, `slotsim.py`, `rq.py`, `scale.py` (environment `EX` = frequencies left unscaled), `bsim.py`, `bl.py` (block list of a tree dump), `reg2.py`, the base `f165.base` and the pair result `p2_f165.out`. `pairs.exe` is built from `build/r76/pairs.c` with the host gcc. The dump directories were deleted.

## Round 78 (2026-12-27, r78-w1): attempts 171 to 175, 175 in total, parked

Subject: a natural or at least smaller reason for a factor of 0.88 to 0.923 on the search loop (round 77), whose false edge does not reach the join J behind the loop. Base: attempt 163 with the byte pointer of 165 (`build/r78/f165.cpp`, rebuilt unchanged with dumps: 4840 bytes, 57 / 13 lines, raw 1741 / 606; no attempt). Five of the six attempts were used and one unrelated snippet. All are scratch compiles with the limit 186. No linked run was made, `src` and `config` are unchanged, and the body in `src` stays the open extra of 4840 bytes. `-form163.patch` stays the base; nothing new is saved, because no form has fewer lines or fewer steering parts. Predictions and results as written before and after each compile are in `build/r78/notes.txt`.

### Attempts

All have 1886 insns, 471 buckets, `sl` / `r8` at 0x5e6 exchanged, and one failure of the name condition with the member order in use (`id < dX`), so the exit copies are not solved in any of them. Threads are 47 / 4 / 14 (vrp1, dom1, vrp2) except for 174, which has 48 in vrp1.

| attempt | change to 165 | size | lines all / masked | search loop | triangle branch at the end | block order | slots 20 / 36 / 52 | corner comparisons |
|---|---|---|---|---|---|---|---|---|
| 171 | `if (count <= 0) continue;` in front of `normal.normalize()` | 4832 | 285 / 144 | all x 0.905 | 3 | changed | right / 40 for 36 / right | operands right, slots of the frame moved |
| 172 | first in the arm of the search: `if (!segment) { if (count > 1) continue; }` | 4832 | 193 / 143 | all x 0.8905 | 3 | changed | right / right / right | right |
| 173 | the body behind the three transforms in `do { if (!segment) { if (count > 1) break; } ... } while (0);` | 4840 | 69 / 38 | body x 0.8905, T and latch unchanged | 4 | as 165 | right / right / right | right |
| 174 | `if (segment) {` round the chain of the three side tests | 4840 | 57 / 13 | comparisons x 0.85, numerators unchanged | 4 | as 165 | right / right / wrong | right |
| 175 | 174 with `index = 0xffff;` inside the guard | 4840 | 57 / 13 | as 174 | 4 | as 165 | right / right / wrong | right |

**171.** Predicted: the area test loses its call predictor (its guarded block holds no call any more, 29 to 50 percent), the new test has the predictors positive and call (52.48 percent), together 0.905; J 14.4. Found: the profile and the slot row (sp+52). Refuted: the block order. The second unmap block stands in line at 0x560.

**172.** Predicted: the false edge goes to the latch of the triangle loop, so J keeps the 8 of the other arm and stays at 15. Found: profile, registers of the slots and names as predicted. Refuted: the block order, as in 171.

**173.** Predicted: slot row and block order. Found: both (`cmpg.py`: the same order of all blocks), and the names. Not predicted: seven values of the numerator block and the convexity tests change registers (0x98a, 0x9d0 to 0xa24, 0xd38, 0xd46, 0xfde, 0xfec).

**174.** Predicted: numerators at 62, the join of the ways without a corner at 108. Found: all but the join, which is 122: vrp1 threads the false edge of the folded test as well, because its `index` is the constant 0xffff, and adds its 13 to the join. Y of `c` has 181 against 179.

**175.** Predicted: the false edge is not threaded, join 108, Y of `c` 178. Found: join 109, and Y of `c` 179. It ties with the byte size of `merged`, and the lower pseudo number wins. The prediction counted two references in the join; only one counts for the slot weight.

### The conditions, corrected

1. **The window 0.88 to 0.923 for the whole loop is empty.** Behind vrp2 the triangle branch has the rounded frequency of the edge that leaves the loop by `j < count`: latch 83 x 4.5 percent = 3.7, so 4 in 165; latch 70 to 75 gives 3 in 170, 171 and 172. With 3 the block order changes (`cmpg.py` reproduces it from the dumps). 4 needs a latch of 78 or more, a uniform factor of at least 0.938. The slot row needs the join of the ways without a corner below 110, a factor below about 0.93. `bsim.py` of round 77 scaled only the blocks of the loop and left the triangle branch at 4. The unmap block in line at 0x55a in attempt 170 has this cause, not the mixed pool.
2. **The numerator block must have 60 or more** (62 in 163). r700 and r708 live only in that block. With REG_FREQ 5 in place of 6 their cost falls (112 to 96, 96 to 80), r708 gets priority 5 and is pushed in front of r277 and r205 as a potential spill, and the registers of 173 follow. 171 and 172 show the same change.
3. **Y of `c` must weigh 178 or less** (182 in 163). With the numerators fixed the other references in the loop can give: the comparisons one unit (43 to below 40), the join one unit for every 10. So the join must fall below 100.
4. **The first comparisons must keep a factor of 0.82 or more** (`part.py`), or the block order changes at place 49.
5. With one factor on the comparisons, 3 and 4 exclude each other: the ways without a corner must give 49 or less to the join (69 in 163, 59 at 0.85), which needs about 0.72.

### Natural reasons looked at (factor on the search loop, by `fm.py` or by the loop formula)

| spelling | factor | verdict |
|---|---|---|
| search loop as `do ... while (++j < count)` behind the guard | 1.047 | wrong direction |
| one exit in place of two (9 percent) | 0.931 | the slot row fails |
| three exits in a row (3 percent each) | 1.02 | wrong direction |
| five exits in a row (2 percent each) | 0.94 | not in the listing |
| both exits at 5 percent | 0.898, latch 74, exit 3.7 = 4 | meets conditions 1, 3 and 4 but gives numerators of 56; no predictor gives 5 percent for two exits |
| `if (index == 0xffff) continue;` in front of the numerators | 1.16 | the ways without a corner would not run the copies of the join, which retail's listing has |
| `count - i > 1` in place of `i < count - 1` | 1.46 | too far |
| `normalize()` not first behind the area test | 1.72 | too far |
| another order of the `continue` tests | 1 | the last test in front of the call takes the call predictor, the product is the same |
| convexity test as an early inlined bool function, `==` for `!=` | 1 for the loop | only the arms change |
| early return of the size check | 1 | `merged` is destroyed on the way out, so the early return predictor does not apply |
| `if (j != i)` in the search loop | 0.72 on what it guards | snippet: vrp1 does not fold it, so it would leave code |

None fits. The values of single folded tests are 0.85 (pointer), 0.72 and 0.73 (integer), 0.698 (pointer, call behind it), 0.933 (pointer, call on the other side), 0.5248 (positive, call behind it) and 0.8905 (two nested, pointer and integer).

### Two more insns in front of gcse1

`vertices` is a byte pointer in 163 already; its cast at the use is one of the counted copies (`vertices.36`). `positions` against its base: the cast in `getPositionStream()` has one use at the start, so cse1 removes it. The elements of `merged` through another type: the conversion has one use in the loop, or it is the form of 164 that mixes the pool. `firstVertex` as `unsigned short` or `int`: the conversion joins the load. None adds an insn; no form was compiled for this.

### New compiler findings

- After vrp2 has threaded all ways into a join, the copy that is left takes the frequency of one incoming edge, rounded from the source block. The frequencies of 040t do not show it.
- vrp1 threads the false edge of a test that it folds in the same pass when the value that decides the next test is a constant on that edge. The frequency of the dead edge is added to the thread's target. An undefined value on the edge prevents that.
- Nested ifs keep two folded conditions apart at the profile pass, where `||` of two simple comparisons is joined.
- A folded test whose false edge goes to the latch of the outer loop or to T leaves the names of 073t usable (171, 172, 173).
- vrp1 does not fold `j != i` in a loop that starts with `j = i + 1`.

### What is settled

- No single factor, on the whole loop, on its body or on its comparisons, meets the slot row, the block order and the registers of the numerator block together. The lead of the factor 0.892 is closed in all three places.
- The slot row costs two lines. A solution needs the numerators at 60 or more and the join of the ways without a corner below 100, so it lies in how the ways without a corner reach T.

### Inferred statements

Those of `-form163.patch`; unchanged. The folded tests of 171 to 175 are steering, have no evidence in retail and are not saved.

### Next steps

1. Look at the ways without a corner: fewer or colder edges into the join (now 69 of 119) with the same code. The three side tests give 20 of it and the failed chain 37 (edge sums behind vrp2).
2. Unchanged open rows: 0x5e6 (two insns short on 165) and the exit copies (`id < dX`).
3. Do not try again: a factor on the whole search loop, a factor on the body behind the transforms, one folded test round the side tests.

### Tools of this round

`build/r78` holds the sources `f163.cpp`, `f165.cpp`, `f171.cpp` to `f175.cpp`, `notes.txt`, `sn/s1.cpp`, and new: `go2.sh name base` (retry on Cygwin fork errors and all comparisons), `cmpg.py A B` (frequencies and simulated order of two forms with the same blocks), `part.py s f61 f147` (order with a factor on the comparisons only), `jn2.py dir...` (edges into T and the join at 115t). The dump directories were deleted.

## Round 79 (2026-12-27, r79-w1): attempts 176 to 178, 178 in total, parked

Subject: frequencies from a function of its own (a helper that the late inliner copies keeps the profile of its own body), and the byte size of `merged` as the other side of the tie at 0x1182. Base: attempt 163 with the byte pointer of 165 (`build/r79/f165.cpp`, rebuilt unchanged with dumps: 4840 bytes, 57 / 13 lines, raw 1741 / 606; no attempt). Three of the six attempts were used; the other three were left, because no further form had a prediction that meets the conditions. One unrelated snippet. All are scratch compiles with the limit 186. No linked run was made, `src` and `config` are unchanged, and the body in `src` stays the open extra of 4840 bytes. `-form163.patch` stays the base; nothing new is saved. Predictions and results as written before and after each compile are in `build/r79/notes.txt`.

### Attempts

All have 1886 insns, 471 buckets and `sl` / `r8` at 0x5e6 exchanged. T has 87 and J 16 at 040t in 165, 176 and 178; the threading of T is that of 165 in all (4 threads in dom1, 14 in vrp2).

| attempt | change to 165 | size | lines all / masked | threads vrp1 / dom1 / vrp2 | ways without a corner behind vrp2 | Y of `c` against 179 | slot 52 at 0x1182 | block order | exit copies, names |
|---|---|---|---|---|---|---|---|---|---|
| 176 | `isCoplanar(q - center, normal)` in the three arms, inlined late | 4840 | 110 / 21 | 50 / 4 / 14 | 69 | 180 | wrong (20) | as 165 | mixed pool, no member order with fewer than two failures |
| 177 | 176 with the result in a `bool` and `isCoplanar(vector3df(q.X - center.X, ...), normal)` | 4868 | 483 / 328 | 50 / 4 / 14 | 73 | 181 | wrong (20) | lost | as 176 |
| 178 | 165 with `extern template` for `vector3df::operator==` | 4840 | 57 / 13 | 47 / 4 / 14 | 69 | 182 | wrong (20) | as 165 | as 165 |

The helper of 176:

```cpp
static inline bool isCoplanar(glitch::core::vector3df direction, const glitch::core::vector3df& normal)
{
    const float side = direction.normalize().dotProduct(normal);
    return side > -0.05f && side < 0.05f;
}
```

**176.** Predicted: refused by the early inliner (three callers); arms entered at 29 percent, half of them with a corner in place of a quarter, join behind the search 119 to about 105; no code change. Found: inlined late, no insn more or less, the block order of 165. Refuted: the second comparison leaves at 61 percent, because the early return predictor (39 percent) applies in the helper, so the ways without a corner stay at 69 and the join at 119. Not predicted: 39 assert names are consumed by thread PHIs in place of 36, which mixes the pool. For that reason twelve comparisons between 0x84c and 0xd16 have their operands exchanged, the copies at 0xa40 to 0xa78, 0xb76 to 0xba0 and 0xd64 to 0xd7e differ, and the slots 20 / 36 / 52 are taken in turn as 36 / 52 / 20 (0xe64 to 0xfca). A helper for the plane test is therefore compatible with retail's code and block order, but nothing in the listing asks for it.

**177.** Predicted: the label of the direct constructor hides `normalize` and the helper from the call predictor, arms entered at 50 percent; with a `bool` result ways without a corner 49 at 040t, join about 95, Y of `c` 178, slot right. Found: 50 percent and the arms 43 / 22 / 11 at 040t. Refuted: the `bool` local is folded back before the profile of the helper, so the early return predictor still applies; the ways without a corner rise to 73 and Y of `c` to 181. The hotter arms move in line and the block order is lost.

**178.** Predicted: calls on both ways of the first comparison, second pair of the first condition at about 56 in place of 65, Y of `c` one unit less. Found: the question was not put. The early inliner takes the comparison as before (no call left at 040t), and every line is that of 165.

### Lead (1), the other helpers (calculated, not compiled)

| helper | verdict |
|---|---|
| returns the corner's index or 0xffff | 0xffff is a constant other than 0 and 1, so the constant return predictor makes the ways without a corner more likely: wrong direction |
| convexity test inlined late | its call stands behind `index != 0xffff`, the guard falls to 51 percent as in 168 and the numerators to 44; they need 60 |
| `if (quad.join(...)) break;`, member inlined late | the ways that go straight to the return get the early return predictor: the guard rises to about 80 percent, the numerators to 70, and Y of `c` gains 3. The result counts as a local flag, 15 at dom1, so dom1 threads it; 16 is needed |
| two triangles share a side, inlined late | attempt 71: block order lost |
| the search in `merged` as a `bool` function | one caller, so the early inliner takes it (snippet `sn/a1.cpp`); profile of the flag |

### Lead (2), the byte size of `merged`

Its references are three in the block of the search's start (frequency 880) and three in the growth code (1); for the slot two of the first group count, 2 x 88 + 3. The listing fixes them: `subs`, `asrs` and the store at 0x90 to 0x94. The growth code runs at less than 1, where every reference counts 1. A search that tests the element before the bound would give the body 430 of 880, but the listing tests the bound first. No spelling with one more reference of 30 or more and the same code was found.

### Lead (3), names

`replay.py check` holds on 176 (50 asserts, 39 consumed from the top, none below). `pairs.exe` on its base: no single edit meets the name condition. All 48 hits of the pairs remove one of the four asserts of the entry block (`info`, `primitives`, `positions`, `segment`; each is read twice in retail, so none can go) and add one in the unmap of the vertices (`I(44,7)`, `I(45,8)` or `I(46,9)`). The triples (20.9 million pools, 4224 hits) need the same, or an extra assert in the last blocks of the loop body together with a changed thread PHI. The triples on 165 (7386 hits) are the pairs of round 77 with a neutral third edit, or one loop-closed PHI fewer with one more live thread PHI. No source is known for any of them.

### New compiler findings

- A function that is inlined late keeps the early return predictor of its own body: `return a && b;` leaves its last test at 61 percent for the failing side, also through a `bool` local.
- A constructor written directly in the caller ends the block in front of a call and removes the call predictor of the branch (29 to 50 percent).
- `extern template` does not delay a member that the early inliner takes by its size.
- The weight of Y of `c` depends on the names as well (180 in 176 with the same frequencies): its exit copies can lie in another partition.

### What is settled

- The arms of the search are entered at about 29 percent in retail, so the call in the arm is seen by the predictor.
- No late helper for the plane test lowers the join; the slot row does not come from a helper in one of the places above.

### Inferred statements

Those of `-form163.patch`; unchanged. The helper of 176 and the `extern template` of 178 are not saved.

### Next steps

1. Solve the names first: 176 shows that the partition of Y of `c` changes its weight, so the slot row may follow from the exit copies. Compute the weight for the wanted partitions before looking for frequencies again.
2. The pool can be moved without a change of code by a late helper. Look for one whose thread PHIs give the edits of the triples on 165 (one loop-closed PHI fewer with one more live thread PHI).
3. Do not try again: a `bool` result or a direct constructor for the plane test, `extern template` for `operator==`.

### Tools of this round

`build/r79` holds the sources `f165.cpp`, `f176.cpp` to `f178.cpp`, `notes.txt`, `sn/a1.cpp`, `pairs.c`, and new: `blk.py dir pass lo hi` (frequency, successors, test and calls per block), `asl.py dir` (the asserts of vrp1 by chain and walk place), `mk.py` with `e176.py` to `e178.py` (the edits). The dump directories were deleted.

## Round 80 (2026-12-27, r80-w1): attempts 179 to 182, 182 in total, parked

Subject: which source expressions feed the pool of names, and a search over edits that a source change can really make. Base: attempt 163 with the byte pointer of 165 (`build/r80/f165.cpp`). 143, 149, 152, 161 and 165 were rebuilt unchanged with dumps (no attempts) and gave the numbers of this note again. Four of the six attempts were used; no snippets.

### The corrected model

1. 061t.fre leaves `x = y` for every expression that was computed before. 062t.copyprop2 removes these statements ("Removing dead stmt") and frees their names. 064t.vrp1 first takes a few names for loop-closed PHIs (4 or 5) and then one per ASSERT_EXPR. The names it takes are the removed list read backwards. So each redundant expression of the source is one entry of the pool.
2. The asserts are created in rising SSA version of the tested name. Rounds 72 to 79 assumed the order of the dominator walk. Every search of those rounds that inserts or moves an assert (`I(c,p)` in `pairs.c`) used wrong places for the pops; its hits and its "no solution" results must not be used.
3. Versions follow this order: PHIs, the function's own statements in dominator order, callees of the early inliner in statement order, callees of the late inliner in block order (`transformVect`, which holds the thresholds, then the growth of `merged`, `isThinQuad`, `IBuffer::unmap`), virtual definitions.

`eb.py` checks points 1 and 2 on a dump directory. They hold without exception on all nine forms (143, 149, 152, 161, 165 and 179 to 182), the last four being forms the model had not seen.

### Where the removed copies of 165 come from

Place 0 is popped first.

| places | source |
|---|---|
| 0, 1 | second read of `mapState` in the two copies of `unmap` |
| 2, 3 | second `getPositionStream()` at the end |
| 4 | start of `merged`, read twice in the destructor |
| 5 to 8, 10 to 13 | the two `push_back` calls on `ext->vertexIndices` |
| 9 | second read of `normal.Z` |
| 14 | second read of `quad.id` |
| 15 to 17 | conversions of `firstVertex` |
| 18 to 21 | `bcSquare` and `abSquare` read again in the triangle branch |
| 22 to 24 | `std::min` and `std::max` |
| 25, 26 | result of `isThinQuad` |
| 27 to 41 | components of the sides, read again in `isThinQuad` |
| 42 to 49 | the four lengths, two each |
| 51 to 60 | growth of `merged` |

### Attempts

All have 143 blocks, 1885 insns in front of gcse1 (165: 1886; 1888 or more are wanted), 471 buckets, threads 47 / 4 / 14 in vrp1 / dom1 / vrp2, and `sl` / `r8` at 0x5e6 exchanged. The slot at 0x1182 is 20 in all (retail: 52). None has a member order with fewer than two failed name conditions.

| attempt | change | size | lines all / masked | block order |
|---|---|---|---|---|
| 179 | 165 with `MappedIndices` and `MappedPositions`, the guard classes of the unit | 4840 | 116 / 27 | as 165 |
| 180 | 179 with the engine's `reset()` shape, `unmap` always inline, `push_back` in a member of `SSegmentExt` | 4836 | 106 / 32 | two tail blocks behind the others, first `unmapImpl` call in line |
| 181 | 179 with one guard class for both buffers | 4840 | 116 / 27, same counts as 179 | as 165 |
| 182 | 181 with the `reset()` shape, `push_back` in a static helper that takes the quad | 4808 | 154 / 54 | lost |

**179.** Predicted: size within 8 bytes; the asserts of both buffers behind those of the own statements. Both found. Predicted also: at most two more edits give a full solution. Refuted: three, one of which gives the assert of `k` in `isThinQuad` a rank between 17 and 37, which no spelling found does.

**180.** Predicted: the asserts of `ext` and of both buffers behind that of `k`. Found for the buffers, refuted for `ext`. The tail loses retail's block order, which speaks against an `unmap` inlined early.

**181.** Predicted: constructor and destructor too large for the early inliner. Refuted, both are still inlined early.

**182.** Predicted: as 180 with the block order kept. The buffers are late, `ext` is not. `reset()` inside the constructor leaves four more asserts (54), and part of the two `push_back` tails is shared, which retail does not do.

### Search

The replay takes edits that a source change can make: copies more or fewer at the places above, and groups of asserts moved to another rank. Up to four catalogue entries were combined on 165, 161 and 179, and grids of copy counts were run on 179 and 181.

- On 179 and 181 the grids find nothing as long as only copy counts change.
- With both buffers and `ext` behind `k`, one or two edits are enough. That way is closed: the tested name of `ext` is the parameter itself (`ext_270(D)`), so its rank stays among the own statements whatever helper wraps the `push_back`.
- With `ext` in its place, the smallest solutions on 181 need several changes at once: seven to nine copies fewer in front of the result of `isThinQuad`, more copies in the lengths, and moved asserts of the buffers. No set of natural statements that does this was found.
- Nearly all solutions on 179 and 181 have the creation order `id, ic, ib, d, b, c` or `id, ic, d, b, c, ib`; some have `b` in front of `d`. The order of 165 (`ib` first, `id` last) is in none.

### The task's other points

- Insns in front of gcse1: none of the four changes adds one, all lose the one that 165 gained. No statement for the two missing insns was found.
- `isQuad`: not removed in any attempt, so whether T can stay at 16 in dom1 without it is still open. The changes of this round do not touch the test block of T.

### New compiler findings

- The pool of vrp1 is the list of dead copies of copyprop2 read backwards, and the asserts follow the version of the tested name (see above).
- A class that calls its own `reset()` in the constructor leaves the test of the null pointer in place until vrp1 when the constructor is inlined late.
- The assert of a pointer parameter keeps the rank of the parameter's default definition; inline helpers do not move it.

### Inferred statements

Those of `-form163.patch`, unchanged. The classes and helpers of 180 to 182 are not saved.

### Next steps

1. Use only the corrected model. Repeat the earlier searches with inserted asserts before their results are cited again.
2. Compile the creation order `id, ic, ib, d, b, c` only together with a pool for which `lin.exe` reports no failure.
3. Look for a natural form with seven to nine redundant expressions fewer between the end of the function and `isThinQuad` (places 0 to 24).
4. Do not try again: `unmap` always inline, a helper around `push_back`, `reset()` in the constructor.

### Tools of this round

`build/r80` (ignored by git) holds the sources `f165.cpp` and `f179.cpp` to `f182.cpp`, `notes.txt` with the predictions, and new: `eb.py DIR` (removed list, pops and asserts; writes `DIR.b2` and `DIR.info`), `cat.c` (combinations of a catalogue of named edits), `lin.c` (one edit set per line, for large grids), `c179.py` and `gen4.py` to `gen16.py` (catalogues), `sm.py` (summary of hits). The dump directories were deleted.

## Round 81 (2026-12-27, r81-w1): attempts 183 to 188, 188 in total, parked

Subject: a set of source choices that gives the pool of names retail needs, calculated with the model of round 80. Base: attempt 163 with the byte pointer of 165. 130, 147, 160, 165, 180 and 182 were rebuilt unchanged with dumps (no attempts) and gave the numbers of this note again. All six attempts of the visit were used. Ten compiles of unrelated snippets were used for the early inliner.

Result: attempt 188 is the new best form (`-form188.patch`, applies to the saved source): 4840 bytes, 48 / 13 lines (163: 57 / 13), and the first good form that meets every name condition. It no longer needs the preset `ic(0xffff)`. It still needs the flag `isQuad`, and it needs two scratch functions that stand in for further users of two helpers, so it is not free of steering. The unit's other 30 functions are byte for byte those of form 165 outside relocations. No linked run was made. `src` is unchanged.

### Attempts

All have 1886 insns in front of gcse1 and 471 buckets (1888 to 1911 and 473 are wanted), and threads 47 / 4 / 14. So `sl` / `r8` at 0x5e6 is exchanged in all, and the slot at 0x1182 / 0x1192 is 20 (retail: 52) in all.

| attempt | change | size | lines all / masked | name conditions | block order |
|---|---|---|---|---|---|
| 183 | 165 with members `a, c, b, d, ia, ib, ic, id`, no presets (`quad.id = 0xffff` behind the index reads), `firstVertex` converted once, vertex release in a member of `SVertexStream` | 4844 | 100 / 22 | fail | as 165 |
| 184 | 183 with `getPlaneOffset(corner, center, normal)`, `quad.id = 0xffff` also at the top of the search loop, `next = k + 1` with `next % 4` written twice, one more user of the release helper | 4836 | 101 / 24 | two fail | as 165 |
| 185 | 184 with 20 users of the release helper in a stand-in, so that it is inlined late | 4844 | 78 / 36 | one fails | block of the first `unmapImpl` call leaves 0x55a |
| 186 | 185 with `firstVertex` converted at each use, `quad.id` and `normal.Z` read once into locals | 4848 | 65 / 24 | all met | as 185 |
| 187 | 186 with one helper `unmapGeometry` for both buffers, `getLength()` through `squareroot(T)`, both inlined late, `firstVertex` converted once, `(k + 1) % 4` written twice, two squares read into locals | 4836 | 82 / 24 | two fail | as 165 |
| 188 | 187 with `quad.id` and `normal.Z` read twice as in 165, and `next = k + 1` | 4840 | 48 / 13 | all met | as 165 |

**183.** Predicted: own part of the pool three entries shorter, the asserts of the vertex buffer in the late class. The own part is four shorter. The second point is refuted: with two users the helper is still inlined early.

**184.** Predicted and found: three names for `id`, `S left` 12, one entry more in the angle loop. Refuted: the helper is still inlined early with three users.

**185.** Predicted and found: the vertex buffer asserts behind that of `k`. Refuted: one more own entry. Not predicted: the moved block, see the findings.

**186.** Predicted: the pool, with all conditions met. Found exactly. The exit copies at 0xa52 become retail's except for the exchange of `sl` and `r8`. The prediction that 0xd62 follows from the names is refuted.

**187.** Predicted: all conditions met. Refuted: the two locals for the squares give no entry. The rest of the pool, the estimates of the tail and the block at 0x55a are as predicted.

**188.** Predicted: about 50 / 14 lines, 4840 bytes, all conditions met. Found: 48 / 13. The slots 20 and 36 were predicted wrong and are right.

### Rows that 188 still has wrong

| rows | state |
|---|---|
| 0x5e6, 0x5ea, 0xa5e, 0xa66, 0x10d8, 0x10da | one exchange of `sl` and `r8`; needs 473 buckets (two or more insns in front of gcse1) |
| 0xd62 to 0xd7e | not decided by the names: the rows are those of 165 although all name conditions are now met. Round 76 saw retail's order of the stores here with other reload registers; whether they follow from `sl` / `r8` is open |
| 0x1182, 0x1192 | slot 20 for 52 |
| 0xd8a to 0xd90, 0x1012, 0x1018, 0x10b2, 0x1200 to 0x1222 | unchanged from 165, not moved by any pool |
| 0x12d4 | name of the clone's stand-in |

The rows 0xa52 to 0xa58, 0xa62, 0xa68 and 0xa74 to 0xa78 of 165 are gone. That confirms that they were the name condition.

### Which redundant expressions a natural source can drop or add

Places as in round 80. "Entries" is the change in the list of removed copies. No change adds an insn in front of gcse1: 1886 in all six forms.

| places | source choice | entries | evidence |
|---|---|---|---|
| 0, 1 | `mapState` read once in `unmap` | -2 | calculated |
| 2, 3 | second stream access through a member function | -1 | 183 |
| 4 to 8, 10 to 13, 22 to 24, 50 to 61 | growth of the vectors, `std::min`, `std::max` | fixed by the library's source | read from the dumps |
| 9 | `normal.Z` in a local | -1 | 186 |
| 14 | `quad.id` in a local | -1 | 186 |
| 15 to 17 | `firstVertex` converted once | -3 | 183 |
| 18 to 21 | squares read into locals first | 0, not -1 to -4 | 187 |
| 27 to 38 | `next % 4` written twice | +1 | 184 |
| 42 to 49 | lengths through a root helper inlined late | +2 for each length | 187 |
| 39 to 41 | components read again through `dotProduct(*this)` | +3 for each length | 187 |

`nat.exe` searches products of these choices, also with every member order. From 184's pool no solution exists as long as the asserts of both buffers stay in the class of the own statements (up to six changes, all orders). With the vertex buffer or both buffers in the late class there are several; 186 and 188 are two of them. So the pool speaks for a release helper that is inlined late.

### New compiler findings

- GCC 4.4.0 inlines a helper early unless its growth over all users exceeds the size of its own body. A helper that only tests a pointer and calls `unmap` grows a caller by one or two insns and is inlined late from about nine or ten users; a guard destructor that also clears two members from five users; a helper that releases both buffers was late with five users.
- A test at the end of a helper's own body gets the early return heuristic and 78.3 percent instead of 69.8. Inlined late, it keeps that estimate, and the block behind it moves to the end of the function. Retail has the block of the vertex buffer in line at 0x55a. So retail's test of the vertices does not stand at the end of a function of its own; one function that tests vertices and then indices fits.
- A vector that lives in memory because a late helper takes it by reference leaves three more dead stores for the pool (`center`).

### Inferred statements

New in `-form188.patch`, marked there: `getPlaneOffset`, `squareroot`, `unmapGeometry`, the reset of `quad.id` per candidate, `base`, the locals `ab` and `bc` of the triangle branch (without any effect found, can go). No retail symbol shows the three helpers.

Steering in it: the flag `isQuad` (from 163), and the scratch functions `unmapStandIn` (4 calls) and `rootStandIn` (24 calls). The last two exist only to make the helpers inlined late. They are not evidence of users in retail and must not go into `src`; the linked unit has to give the users itself or the helpers need another reason to be late.

### Next steps

1. Test whether `isQuad` is still needed: 188 with `if (quad.id != 0xffff) break;`. The names came right with the last attempt of this visit, so this was not compiled.
2. Two to 25 insns more in front of gcse1 for 0x5e6 and its followers. None of the six forms adds one.
3. Look in the unit for real users of a release helper and of the root function. If there are none, the late class of the two needs another explanation.
4. The slot at 0x1182, and the reload rows 0x1012 and 0x1200 to 0x1222, do not depend on the pool. Do not search names for them again.
5. Do not try again: a release helper for one buffer (185, 186), locals for the squares (187).

### Tools of this round

`build/r81` (ignored by git) holds the sources `f183.cpp` to `f188.cpp` with their generators `mk183.py` to `mk188.py`, `notes.txt` with the predictions, and new: `nat.c` (product search of named source choices on a `.b2`; `natw` also prints the failing conditions), `reg6.py` (choices per length and for the two buffers), `ev.sh NAME` (compile, pool, conditions, insns, buckets, differing lines), `secs.py` (compares all functions of two objects). The dump directories were deleted.

## Round 82 (2026-12-27, r82-w1): attempts 189 to 194, 194 in total, parked

Subject: the reload rows that 188 has wrong, read from the insn chain, and the jump threading of the two joins behind the search loop. Base: attempt 188, rebuilt unchanged with dumps (no attempt), same numbers as in round 81. All six attempts of the visit were used. Two unrelated snippets were compiled.

Result: attempt 194 is the new best form (`-form194.patch`, applies to the saved source): 4840 bytes, 46 / 12 lines (188: 48 / 13), 573 bytes differ outside relocations (188: 591). The group 0x1200 to 0x1222 is exact. The gain is small, and the steering is that of 188: the flag `isQuad` and the two scratch functions. The other 32 functions of the compiled file are those of form 188 outside relocations. The patch, with its comments, was applied and compiled; the code is that of the attempt. No linked run was made. `src` is unchanged.

J is the join behind the search loop, K the block that subtracts the first vertex, T the test block of the search loop.

### Attempts

Bytes are raw / outside relocations. Threads are vrp1 / dom1 / vrp2.

| attempt | change | size | lines all / masked | bytes | insns / buckets | threads | names | block order |
|---|---|---|---|---|---|---|---|---|
| 189 | 188 with `CollisionVertexIndexVector& vertexIndices = ext->vertexIndices;` in front of `base` | 4884 | 469 / 168 | 3918 / 2609 | 1891 / 473 | 47 / 2 / 16 | met | lost |
| 190 | 189 with the three subtractions in an inline member behind `base` | 4884 | 469 / 168 | 3918 / 2609 | 1891 / 473 | 47 / 2 / 16 | met | as 189 |
| 191 | 188 with the member as the first statement of K, the reference behind it, `quad.id` read once; `merged.push_back(j); break;` in the loop, no else arm | 4920 | 1207 / 605 | 4235 / 2890 | 1910 / 477 | 47 / 4 / 10 | fail | lost |
| 192 | 188 with the changes to K of 191, and the loop bound tested in the body | 4896 | 550 / 283 | 3795 / 2519 | 1891 / 473 | 47 / 2 / 16 | met | lost |
| 193 | 192 without the local `positions` | 4852 | 168 / 135 | 3678 / 2377 | 1886 / 471 | 47 / 2 / 16 | met | 0x54a to 0x562 behind the loop |
| 194 | 193 with the plain `for (j = i + 1; j < count; ++j)` | 4840 | 46 / 12 | 1708 / 573 | 1886 / 471 | 47 / 2 / 16 | met | retail's |

At 0x5e6 all forms that keep the block order have `sl` and `r8` exchanged. The slot at 0x1182 / 0x1192 is 20 in all (retail: 52). In 193 and 194 the slots 20, 36 and 52 around the search loop and the exit copies at 0xa52 to 0xa78 are retail's, except for the exchange of `sl` and `r8`. In 189, 190 and 192 the exit copies are wrong. The frame is 380, in 191 it is 388.

**189.** Predicted: vrp2 threads K in place of dom1 (held) and the triangle way keeps the original K (refuted, the quad way does).

**190.** Predicted: the member call exchanges the predecessors of K. It did not, because the conversion to `base` still stood in front of the call.

**191.** Predicted: J and K threaded by vrp2. K held in part (the triangle way keeps it, but dom1 threads it). J is not threaded at all, because the `push_back` in the loop gives it the PHIs of `merged`.

**192.** Predicted and found: the found way keeps J, the triangle way keeps K. Refuted: 1888 insns and the block order; `merged._M_start` is two variables, as in 189.

**193.** Predicted and found: `merged._M_start` is one variable again, 143 blocks. Refuted: 1888 insns, the block order.

**194.** Predicted and found: block order, one start variable, 0x1200, fewer lines than 188. Refuted: 1888 insns, 0x5e6, 0x1012.

### Rows that 194 still has wrong

| rows | state |
|---|---|
| 0x5e6, 0x5ea, 0xa5e, 0xa66, 0x10d8, 0x10da | exchange of `sl` and `r8`; 471 buckets, 473 wanted. The guess that threading K in vrp2 brings the two missing insns is refuted: the surplus in 189 and 192 came from the split start variable |
| 0xd62 to 0xd7e | explained, not reproduced, see 1 below |
| 0xd8a to 0xd90 | explained in part, see 2 below |
| 0x1012 to 0x1036 | reload registers, see 3 below; `r9` is copied to `r6` too early |
| 0x10b2 | the `nop` aligns the literal pool at 0x10b4. Our code is two bytes longer in front of it (four insns for three at 0xd8a), so it needs none. It goes with 0xd8a |
| 0x1182, 0x1192 | slot 20 for 52; its weight was not calculated again |
| 0x12d4 | name of the clone's stand-in |

1. Retail's registers at 0xd62 fit the rotation of the reload registers only if the copy of `fp` to sp+16 is one of the moves that ira places at the loop border. Then `index` and `quad.id` are one pseudo in retail. In 188 copyrename3 refuses the pair, because both are user variables, and it tries `index` with `quad.ic` first. A natural way would be a corner search in an inline function whose result is stored in `quad.id` at once. This is an inference from the rotation and was not compiled.
2. In retail the store of `merged.push_back` follows its compare without a label. The found way keeping J (192, 193) is not sufficient: J is then merged into the dedicated exit block of the search loop, which stands behind T and in front of the latch, so the latch separates the compare from the store.
3. The rotation at 0x1012 needs the copy of K for the quad way at the end of the chain, behind a block whose last reload register is `r0`. The triangle head as a copy at the end of the chain would give that, but then its frequency is 12 in place of 4 (193). The loop form of 193 changed the order as well, so the effect of the frequency alone is not separated.

### New compiler findings

- A join whose first statement is a call that the early inliner takes, with nothing in front of it, not even a conversion of an argument, and without a PHI at that time, gets its first two predecessors exchanged. That decides which way keeps the original block when vrp2 threads it.
- vrp2 takes the names of its new PHIs from the list of released names, and the start pointer of `merged` behind K is the last one. In 189 and 192 the list is empty by then and the PHI gets a new, high version. Out of SSA then joins the pair with the new buffer first and splits the start into two variables, with three extra copies. Seven more released names cure it. Dropping the local `positions` gives seven copies that die in 062t, and by `natw` names released there do not touch the corner conditions.
- An inline function template under an `extern template` declaration is not inlined early and is inlined late, with two users, and the object holds no copy of it. The same holds for a static member of a class template with one user. Taking the address also makes a template late, but leaves a copy in the object. This was seen on a snippet only (limit 186). It could replace the two scratch functions. Whether the engine's headers had such declarations is not known.

### Inferred statements

New in `-form194.patch`: the member `moveTriangle`, the reference `vertexIndices`, the local `id`, and `streams->getPositionStream()` at each use. No retail symbol shows them. The reference is wanted for its place, it keeps K at 16 statements in dom1; it is a real use, both `push_back` go through it. The other inferred statements and the steering are those of `-form188.patch`.

### Not reached

- `isQuad` was not tested: a form without it would have been a seventh attempt.
- The late helpers were examined on the snippet only, not in the candidate. Real users in the unit were not looked for beyond a text search of `unmap`.
- The weight of the slot at 0x1182.

### Next steps

1. 194 with `extern template` declarations for `squareroot<float>` and a class template for the release helper, without `unmapStandIn` and `rootStandIn`. The code should not change.
2. 194 with `if (quad.id != 0xffff) break;` in place of the flag.
3. `index` and `quad.id` as one variable (point 1 above).
4. Two insns more in front of gcse1.
5. Do not try again: `push_back` inside the search loop with this K (191), the bound tested in the body (192, 193).

### Tools of this round

`build/r82` (ignored by git) holds `f189.cpp` to `f194.cpp`, the generators `mk189.py` to `mk193.py`, `notes.txt` with the predictions, the snippets in `sn`, and new: `ev2.sh NAME` (compile and all figures), `tb.py DIR PASS` (blocks with frequency and predecessors), `rlr.py` and `rl2.py` (reload registers in chain order), `uidmap.py` (uid to address), `nn.py DIR A B` (names new between two passes), `fl.py DIR` (names in use for each pass). The dump directories were deleted.

## Round 83 (2026-12-27, r83-w1): attempts 195 to 200, 200 in total, parked

Base cc9c51d9. Six attempts, no match, and none is better than 194 by lines. `-form194.patch` stays the best saved form (4840 bytes, 46 / 12 lines). The question was point 3 of the last list: a natural source in which `index` and `quad.id` are one pseudo. 194 was first rebuilt unchanged and gave the figures of the note.

| attempt | change | bytes | lines all / masked | insns / buckets | threads vrp1 / dom1 / vrp2 | names | block order |
|---|---|---|---|---|---|---|---|
| 195 | the arms store `quad.id` at once; behind the guard `index = quad.id; quad.id = 0xffff;` | 4840 | 127 / 62 | 1885 / 471 | 40 / 14 / 16 | 3 fail | retail's |
| 196 | a static helper returns the index, the arms as in 195; both late helpers with `extern template` | 4840 | 735 / 592 | 1885 / 471 | 47 / 2 / 16 | 3 fail | other |
| 197 | the helper returns nothing and stores `quad.id = index` as its last statement | 4840 | 620 / 537 | 1885 / 471 | 47 / 2 / 16 | 3 fail | other |
| 198 | the whole neighbour test in the helper, `quad.id = index` behind the guard, 0xffff in the four ways that reject; the vertex buffer passed as a pointer | 4836 | 130 / 46 | 1885 / 471 | 47 / 2 / 16 | 3 fail | retail's |
| 199 | `ab` and `ac` as four floats; both tests at the end in the function itself, only the release of the indices in a helper | 4848 | 119 / 27 | 1885 / 471 | 47 / 2 / 16 | 2 fail | retail's |
| 200 | that release written out in the helper | 4844 | 93 / 30 | 1885 / 471 | 47 / 2 / 16 | 1 fails | other |

The first compile of 198 stopped with a missing namespace and gave no object; it was corrected and compiled again as the same attempt. One unrelated snippet (`sn/s1.cpp`) was compiled.

`sl` and `r8` at 0x5e6 are exchanged in all six. The slot at 0x1182 is 20 in 198, 199 and 200 (retail: 52).

### What was learned

- `quad.id = index` at or directly behind the guard joins the two in copyrename3 when `index` belongs to an inlined function (196 to 200). Without a variable `index` in front of the guard the names cannot be met: vrp1 then makes three PHI names fewer and `quad.id` has four PHIs in place of three (195).
- Whether retail has one pseudo is still open. In 195 the copy from `fp` to sp+16 goes through `r3` as in retail, but later. In 199 and 200 the joined pseudo stands in sp+4 inside the search, where retail and 194 have `fp`. This may come from the names that still fail, or from the join itself; the two were not separated.
- With `index` in a late helper its assert gets rank 33 of the pool of 194. Then the conditions need one own entry more (`quad.id` read twice in the subtraction of the first vertex), the asserts on the vertex buffer as own names and those on the index buffer as late ones. By `naty` on the real pool of 199 this gives no failure when only the index asserts are moved to the late place. No form has reached this yet.
- The block order needs 69.8 % at the test of the vertices and 50 % in the plane tests. The estimate at the destructor of `merged` (69.8 or 78.3 %) has no influence on it, by simulation and in 198 and 199.

### New compiler findings

These come from dumps and simulation. No match proves them.

- A helper that returns a constant in some ways gets the constant return prediction in its arms, and the copy of its return value takes one recycled SSA name. All later PHI names move by one place (196 against 197).
- The early return prediction (61 %) also applies to jumps to a last block that holds other statements in front of the `return`. An arm of a helper must not end at that block if retail has 50 % there (197).
- A store in front of the guard in the joined block is copied by the jump threading and takes two thread names more (197).
- An aggregate passed by reference to a late helper keeps its member stores as virtual definitions until SRA. Their names (eight for `ab` and `ac`) stand in the free list in front of the thread names (198). Stores to `quad.id` in the rejecting ways cost nothing.
- The sink pass does not move a load behind the test (198).
- An `extern template` declaration alone does not make a helper late. The early inliner takes every helper that is no larger than its call; one load and one call are not enough, one test more is (199, `s1.cpp`). This corrects the finding of round 82.
- `IBuffer::unmap` is taken early as soon as it has one caller only (200).

### Inferred statements of these forms

The helper `joinTriangle` (196, 197: `findFreeCorner`), its parameters, the stores of 0xffff in the rejecting ways, the helper for the index buffer, and both `extern template` declarations. No retail symbol shows any of them. `isQuad` was kept as marked steering.

### Not reached

- `extern template` on 194 itself, without the two scratch functions. It worked for both helpers inside 196 and 197 (late, no copy needed), but 194 was not compiled that way, so the claim that its code stays the same is unproven.
- A form without `isQuad`.
- The slot at 0x1182 and the insns in front of gcse1: all forms have 1885, 1888 are wanted.

### Next steps

1. 199 with the release of the index buffer late and `IBuffer::unmap` late for the vertices too. The helper must be larger than its call, and `unmap` needs a second user. The calculation gives no failure for that pool and the simulation gives retail's order.
2. If the names are met there, compare 0x906, 0xa46 and 0xd62: `fp` in the search means one pseudo is possible, sp+4 means that it is not.
3. 194 with `extern template` in place of the scratch functions, and 194 without `isQuad`.
4. Do not try again: a helper that returns the index (196), the store as the last statement of the helper (197), aggregates by reference (198).

### Tools of this round

`build/r83` (ignored by git) holds `f195.cpp` to `f200.cpp`, the generators `mk195.py` to `mk200.py`, `notes.txt` with the predictions and results, and new: `naty.c` (names for a given number of PHIs of `quad.id`, run with `ANY=1 IDN=3 IDT=0`), `bt.py` (assert of `index` at another rank), `rk.py` (ranks with names), `cmpb.py A B` (two pools side by side), `mixsim.py`, `csim.py` and `csim2.py` (block order with single estimates changed). The dump directories were deleted.

## Round 84 (2026-12-27, r84-w1): attempts 201 to 206, 206 in total, parked

Base c160a381. Six attempts, no match. The new best form is attempt 205 (`-form205.patch`, applies to the saved source): 4840 bytes, 40 / 12 lines (194: 46 / 12), 567 bytes differ outside relocations (194: 573). 194, 199, 200, 187 and 128 were first rebuilt unchanged for their dumps; 194, 199 and 200 gave the figures of the note.

| attempt | change | bytes | lines all / masked | insns / buckets | threads vrp1 / dom1 / vrp2 | offset / `i` pseudo | names | block order |
|---|---|---|---|---|---|---|---|---|
| 201 | 194 with `extern template` for `squareroot<float>` and a template `unmapGeometry` in place of the two scratch functions, and without `isQuad` | 4836 | 82 / 18 | 1886 / 471 | 47 / 12 / 7 | 213 / 363 | met | lost |
| 202 | as 201 but with `isQuad`; relative indices as members of their own, set in `setRelative`; `bcSquare` and `acSquare` read into locals in front of `std::min`; `normal.Z` in a local | 4840 | 46 / 18 | 1886 / 471 | 47 / 2 / 16 | 207 / 364 | met | retail's |
| 203 | 202 without the locals of `bcSquare`, `acSquare` and `normal.Z` | 4840 | 46 / 12 | 1886 / 471 | 47 / 2 / 16 | 209 / 363 | met | retail's |
| 204 | 203 with `const float ac = acSquare;` and `middle = ac` | 4840 | 46 / 12 | 1886 / 471 | 47 / 2 / 16 | 209 / 363 | met | retail's |
| 205 | 203 with `const int first = j * 3;` for the index reads of the search loop | 4840 | 40 / 12 | 1886 / 471 | 47 / 2 / 16 | 208 / 363 | met | retail's |
| 206 | 205 with `index` and `quad.id` as one pseudo (`joinTriangle` of 199), vertices released in the function, indices in a late template | 4852 | 94 / 37 | 1885 / 471 | 47 / 2 / 16 | 209 / 361 | 1 fails | other |

In all six the slot at 0x1182 is 20 (retail: 52). In 205 the rows 0x5e6, 0x5ea, 0xa5e, 0xa66, 0x10d8 and 0x10da are right, and every row that was right in 194 still is.

### What was learned

- The order at 0x5e6 needs no more insns. With 471 buckets the pseudo of the offset must be 208 or lower. 194 has 213, so five temporaries of the out-of-SSA pass had to go. Three go with the relative indices as own variables for `ia`, `ib`, `ic`, one with the same for `id` (203: 209).
- The fifth is a temporary of PRE. `(int)(k + 1)` and its `& 3` in the angle loop share one variable, and out of SSA gives the variable to the lower version. The mask is substituted into its use and needs no pseudo; the cast does. ivopts writes the cast again and takes its name from the list of released names. Five copies of `j * 3` less in that list (205) give the cast a version below that of the mask (437 against 940), and the temporary is gone.
- `isQuad` stays necessary. The PHIs of `acSquare` and `bcSquare` in the test block of the search loop are virtual (both are in memory), so without the flag the block counts 14, and dom1 threads it (201).
- Values read in front of `std::min` get a lower version than `shortest`, and the comparisons 0x1266 to 0x1276 turn (202).
- For 0xd62 the spill registers of retail run `r1` (sp+24), `r3` (sp+16, from `fp`), `r0` (sp+212), `r1` (sp+216), `r2` (sp+44), `r3` (sp+84). So the copy from `fp` to sp+16 stands among the moves IRA makes at the border of the loop. In 205 it is a copy of a PHI and stands behind them. This fits one pseudo for `index` and `quad.id`, but it is read from the listing and not tested.
- 206 does not decide that question. The joined pseudo stands in sp+4 as in 199 and 200, but one name condition (`dX<cY`) still fails. The prediction was wrong by one pool entry: `relativeD = id; if (id != 0xffff) relativeD = id - base;` gives one entry, not two. By `naty` on the real pool of 206 one further entry gives no failure.
- The slot at 0x1182: the weight of Y of `c` is 182 in 194 and 205, 183 in 206. It must be 178 or lower against the 179 of the byte size of `merged`.
- 0x1012 to 0x1036 and 0xd8a to 0xd90 did not change with 0x5e6, so they do not follow from it.

### New compiler findings

These come from dumps and calculation. No match proves them.

- A copy between two user variables is deleted by the early passes and leaves no name behind. A copy of a user variable that FRE makes lives until vrp1 (204).
- Statements that FRE makes redundant can be removed in the source without a change of the name conditions, as long as their names lie more than about 70 places deep in the list that copyprop2 leaves. They still move the names that PRE, ivopts and vrp2 take.
- `extern template` for `squareroot<float>` and `unmapGeometry` gives the pool of the scratch functions (201). This answers the first open point of round 83.

### Steering and inferred statements of 205

Steering: the flag `isQuad`, and the stand-in for the clone of `insertVertexIndexOverflow` at 0x12d4. Inferred: `setRelative` and the four members `relativeA` to `relativeD`, the local `first`, both `extern template` declarations, and those of `-form194.patch` that are left. No retail symbol shows any of them. None was tested for removal, because the function is not exact.

### Next steps

1. 206 with `relativeD = id - firstVertex` (the conversion written again gives the missing entry). Calculated: no failure, order `id ic ib d b c`. If the joined pseudo then still stands in sp+4, one pseudo is refuted. The release of the vertices needs its place in front of the loop's cold blocks again (0x51e to 0x562): `unmapGeometry` of 205 has it, the test in the function has not.
2. The offset of that form: 209 in 206 (cast 735, mask 682). It needs the same shift of the list as 205.
3. The slot at 0x1182: four units less for Y of `c`.
4. Do not try again: `ac` as a further local (204), locals in front of `std::min` (202), the search loop without the flag (201).

### Tools of this round

`build/r84` (ignored by git) holds `f201.cpp` to `f206.cpp`, `mk201.py`, `mk202.py`, `mk203.py`, `mk206.py`, `notes.txt` with the predictions and results, and new: `pn.py` (pseudos of the offset and of `i`, buckets, temporaries), `nm.py` (names new and gone per pass from PRE on), `pc.py` (live names per pass), `bo.py` (blocks with estimates), `bbd.py` (insns of a block). No unrelated snippet was compiled. The dump directories were deleted.

## Round 85 (2026-12-27, r85-w1): attempts 207 to 212

Base: attempt 205. No match. Two new forms are saved. `-form207.patch` has the fewest different lines so far (38 / 10), but one more steering part than 205, and it loses the register order at 0x5e6 that 205 has. It is kept for the answer to point 2 below, not as a base. `-form210.patch` has more different lines (82 / 14) but reaches the slot at 0x1182 and `fp` for the free corner's index without steering. Six attempts, no unrelated snippets. Rebuilt unchanged, not counted: 193, 195, 205, 206, and the two patches of this round (same code as the attempts).

| attempt | change | bytes | lines all / masked | relocation sites raw / outside | insns / buckets | threads vrp1 / dom1 / vrp2 | pseudos of offset / i |
|---|---|---|---|---|---|---|---|
| 207 | 205 with `__builtin_expect(side < 0.05f, 1)` in the three plane tests | 4840 | 38 / 10 | 1706 / 571 | 1886 / 471 | 47 / 2 / 16 | 209 / 363 |
| 208 | 206 with `unmapGeometry` of 205, `joinTriangle` always inlined, and the expectation of 207 | 4848 | 43 / 10 | 2861 / 1647 | 1885 / 471 | 47 / 2 / 16 | 209 / 362 |
| 209 | 205 with the search arms of 195: the arms store `quad.id`, the guard reads it, it is taken out behind the guard | 4840 | 119 / 62 | 2351 / 1160 | 1885 / 471 | 40 / 14 / 16 | 208 / 362 |
| 210 | 209 without `quad.id = 0xffff;` at the head of the search loop | 4844 | 82 / 14 | 2187 / 1032 | 1885 / 471 | 40 / 2 / 27 | 209 / 362 |
| 211 | 210 with `ib` declared between `a` and `c` | 4844 | 82 / 14 | 2187 / 1032 | as 210 | as 210 | as 210 |
| 212 | 210 with the index reads in a constructor of the quad | 4776 | 711 / 240 | 4490 / 3116 | 1888 / 473 | 40 / 2 / 27 | 190 / 362 |

The name conditions are met in 207. One fails in 208 (`ic < cZ`), several in 209 to 212. 207 to 211 have the block order of 205; 212 does not. The object of 211 is that of 210 byte for byte. The first compile of 212 stopped with a declaration error (`indexAt` used in front of its declaration) and gave no object; the function was moved up and the form compiled again. It is counted once.

### What the dumps say

None of this is proven by a match.

1. **The question of one pseudo.** The requested combination, 206 with `relativeD = id - firstVertex` and `unmapGeometry` of 205, was not compiled: its calculated names have two failures (`cZ < id`, `TcZ < HcZ`), and no change of the number of entries from -6 to +6 cures them.
2. **0xd62.** Inside the search loop the free corner's index gets `fp` in the colouring of IRA only when its weight n satisfies 8n - 32 >= 4n, that is n >= 8. 205 and 206 have 6. There `fp` comes from the secondary allocation, which makes no move at the border of the loop. 207 raises the weight and confirms the rule, but its separate `index` goes to r4. The forms in which `index` and `quad.id` are one pseudo (195, 208, 209, 210) show retail's move from `fp` to `[sp, #16]` between those of slots 24 and 212. So retail very likely has one pseudo.
3. **Slot 52 at 0x1182 and 0x1192.** The Y of corner `c` weighs 171 plus the frequency of the common latch block of the rejecting ways. Retail's slot needs a frequency of 79 or less. It is 119 in 205 and 74 in 210, because without the store at the head of the search loop all guards are threaded in vrp2. 210 has slot 52 in both places.
4. **Consequence for the source.** Arms that store `quad.id`, a guard that reads it, and no store at the head of the search loop explain 0xd62 and 0x1182 together. This is inferred.
5. **0xd8a to 0xd90 (with the nop at 0x10b2).** Reload can inherit r2 only if no label stands between the compare block at 0xd80 and the store block in the reload chain. In 205 the exit block, with the latch and the blocks of the free corner, stands between them. No source change that moves it was found.
6. **0x1012 to 0x1036.** The reload register used before this point in the chain is r0 in retail and r5 in 205. Keeping `j` in the found block (193) does not change that. No source change was found.
7. **Products.** `wa`, `wb` and `wc` cannot come from an inlined helper: the inliner folds `D * scale` to `scale * D`, which 0x982, 0x9c8 and 0xa0e refute.
8. **Names in the structure of 210.** `id` has no copy on the `wb` exit any more, so the conditions `cZ < id` and `id < cX` are replaced by `cZ < cX`. 210 creates the members in the order `id ic ib d b c`, with six calculated failures. The search over the pool of 210, with up to four changes of the kinds in the component file, found no solution without a failure. Orders that begin with `id ic d b c ib` have two failures, both only in the order of the exit copies.
9. **Order of the members.** 211 confirms step 3 of round 72: the creation order is the reverse of the first references. The corners have constructors, so their declaration order counts; the indices have none, so theirs does not. 212 reached the calculated order `id ic d b c ib` with two failures as predicted, but index reads in a constructor lose the head of the outer loop, as in 111 and 122.

### Steering and inferred statements

- `-form207.patch`: those of 205, among them the flag `isQuad`, plus the three `__builtin_expect`. They have no evidence in retail and only answer point 2.
- `-form210.patch`: the flag `isQuad`, the member order, the four sides in front of the test of `quad.id`, and the other inferred statements of 205. The local `index` in the arms and the store at the head of the search loop are gone. Whether `isQuad` is still needed was not tested.

### Not reached, and next steps

The function stays open and nothing went into `src`. No linked run was made. Left in 207: `sl` and `r8` exchanged at 0x5e6 with the followers 0xa5e, 0xa66, 0x10d8 and 0x10da (right in 205), the rows from 0xd64 to 0xd90 with 0x10b2, 0x1012 to 0x1036, and the slot at 0x1182 and 0x1192. Left in 210: the names, one temporary too many for `sl` / `r8` at 0x5e6 (offset 209, at most 208 is wanted), 0xd8a and 0x1012. The call at 0x12d4 differs in every form, because it goes to the stand-in for the clone.

1. Work from 210. Look for a natural first reference of `ib` behind the constructors of `c`, `b` and `d` that keeps the head of the outer loop, or for another source of names in front of the quad.
2. 209 has offset 208 and 210 has 209. Compare the expand dumps of the two to find the additional temporary.
3. Compile 210 without `isQuad`.

## Round 86 (2026-12-27, r86-w1): attempts 213 to 218

Base: attempt 210 (`-form210.patch`). No match, parked. The task was to give the structure of 210 the right names. Attempt 216 does that, at the price of the block order. It is saved as `-form216.patch` to continue from, not as the closest form. 205 and 210 were first rebuilt unchanged for their dumps and gave the figures of the note. Six attempts, all scratch compiles with the limit 186, no linked run. Six small snippets (`sn1` to `sn6`) looked at what the early inliner takes. They are parts of the candidate (a helper and a caller), not the function.

| attempt | change | bytes | lines all / masked | relocation sites raw / outside | insns / buckets | threads vrp1 / dom1 / vrp2 | offset / i | failed name conditions |
|---|---|---|---|---|---|---|---|---|
| 213 | 210 with the indices in a struct of their own with a constructor (order `a b d c`), a helper per arm that accepts the free corner, and `vector3df center;` assigned later | 4844 | 665 / 390 | 3951 / 2630 | 1888 / 473 | 40 / 2 / 27 | 209 / 362 | 2 (order `id ic ib`) |
| 214 | 213 with the arms of 210 again and the index reads in a member template `read` with `extern template`, no constructor | 4812 | 528 / 187 | 3388 / 2123 | 1888 / 473 | 51 / 2 / 17 | 208 / 362 | several |
| 215 | 214 with the reads and the three transformations in one static helper `readTriangle` | 4812 | 528 / 187 | 3388 / 2123 | 1888 / 473 | 51 / 2 / 17 | 208 / 367 | several |
| 216 | 215 with `readTriangle` as a template and `extern template` | 4816 | 448 / 173 | 3898 / 2586 | 1888 / 473 | 40 / 2 / 27 | 209 / 367 | none |
| 217 | 216 with `center` declared beside `normal` | 4816 | 448 / 173 | 3898 / 2586 | 1888 / 473 | 40 / 2 / 27 | 209 / 367 | none |
| 218 | 217 with a helper `transformVertex(corner, const unsigned short& index, ...)` for the six transformations | 4816 | 640 / 176 | 3944 / 2632 | 1888 / 473 | 40 / 2 / 27 | 209 / 371 | 1 (Z of `b`) |

The code of 215 is that of 214, and the code of 217 is that of 216.

### What the dumps say

None of this is proven by a match.

1. **Correction to earlier rounds.** The solver of the rounds before (`natj`) allowed only 12 creation orders. Without that limit, and with changes of single list entries only, 210 still has no solution. So the leads (a), (b) and (c) of the search loop (no local `index`, take-out at another place, one store of 0xffff) are closed by calculation: they change entries, not the shape. They were not compiled.
2. **The shape of the list decides.** `shape.py` rebuilds the front of the list from the number of memory variables with live PHIs at the outer and the inner loop header and the number of dead stores. With one more variable at both headers and three more dead stores, the order `relativeD ic id ib d b c` meets every condition. 213 has exactly that shape and 216 has the order too.
3. **The search loop is right in 216.** Between 0x900 and 0xd62 only the exit copies at 0xa54 to 0xa6e differ. All corner comparisons and the latch copies at 0xb76 are retail's. The registers at 0xd80 to 0x1220 are shifted by the changed allocation.
4. **Why the block order is lost.** The optimized dumps of 210 and 217 agree except for names and the order of operands. Out of SSA form joins equal costs in the order of the version numbers. In 216 the start pointer of `merged` at the join in the growth (`J1`) has a lower number than the join of the quad and the triangle (`J2`, renamed by vrp2), so the new buffer is joined first and the header no longer fits. That leaves three moves and a jump, 1888 insns, 473 buckets, and the reject blocks start at 0x44a in place of 0x49c.
5. **Where those numbers come from.** `merged` takes the first 13 names of the list, and in this shape these are the old numbers of the memory PHIs at the two headers. The memory PHIs in turn take the names that 055t to 057t set free, variable by variable in declaration order: `center` 3 if it is declared in front, `merged` 4, the indices 7, the quad 6. `lo.py` lists them. Two conditions follow:
   - 0xd80 (`finish` first): the inner header PHI of the quad must be lower than the outer header PHI of the indices.
   - the start pointer: the inner header PHI of the indices must be higher than the name that vrp2 gives `J2` (89 in 205, 364 in 210, 731 in 216, 784 in 217, 727 in 218). That name cannot be calculated yet.
6. **What sets names free there.** The zero stores to Z of `ab`, `ac`, `bc` and their squares (6), `bytes != 0` in the growth (2), and one for every `&quad->a` that a late helper passes on to a function that is itself inlined late. 216 has three of the last kind and 218 six. The prediction for 218 forgot that `center` takes three names when it is declared in front of the loops, so the names fell on other PHIs.
7. **What the early inliner takes.** A helper with one caller is taken almost always, because the copy of its own disappears (215). `extern template` keeps it for the late inliner only when it is larger than the call (214 against 216). A helper with three callers can still be taken (sn6), with six it stays (sn5).
8. **A label is not the cause.** 216 has the end label of the constructor of `center` at the head of a block, 217 has not, and the code is the same.
9. **A helper per arm** changes the estimates: its second comparison is entered at 61 percent (early return in the callee, as in 176) and not at 50.

### Steering and inferred statements of 216

Steering: the flag `isQuad`, the stand-in at 0x12d4, and `extern template` for `readTriangle`, which is one steering part more than 210 has. Inferred: the struct `SCollisionIndices` with the order `a b d c`, the place of `ids.d = 0xffff` between the reads of `b` and `c`, the helper `readTriangle`, the separate declaration of `center`, and those of 210 that are left. No retail symbol shows any of them. None was tested for removal, because the function is not exact.

### Not reached, and next steps

0x5e6 still has offset 209 (208 is wanted with 471 buckets). 0xd8a and 0x1012 could not be judged, because the allocation of 216 differs there.

1. Work from 216. Look for a form in which the names set free before 058t meet both conditions of point 5. Calculated for the free names of 216: five or six more that belong to late blocks (for example the angle loop) meet both, because the indices then get numbers above 1000. With three or four more from the head of the loop the first one holds, and the second depends on the name of `J2`.
2. `transformVertex` with `center` in the loop (216 plus the helper of 218) is not a finished answer: the first condition holds (344 against 626), but the inner PHI of the indices would be 686 against about 727, and the condition on Z of `b` failed in 218 (575, where a name above 981 is needed).
3. Calculate the name that vrp2 gives `J2`. It comes from the asserts that vrp2 removes.
4. The offset: compare the temporaries of 214 (208) and 216 (209).
5. Do not try again: the acceptance of the corner in a helper per arm (213), a constructor for the first object behind the search in `merged` as a source of the order (213), the place of `center` as a cure for the block order (217).

### Tools of this round

`build/r86` (ignored by git) holds `f213.cpp` to `f218.cpp`, `notes.txt` with the predictions and results, and new: `pool.py` (the list with the origin of every entry), `shape.py` and `chk.py` (the front of the list for a given shape), `sv.c` and `sr.c` (all creation orders, `sr.c` with `relativeD` anywhere), `srg.py` (orders for all shapes), `act.py` and `why.py` (the conditions on the real list of a form), and `lo.py` (free names and the memory PHIs that take them). The dump directories were deleted.

## Round 87 (2026-12-27, r87-w1): attempts 219 to 222, 222 in total, parked

Base: attempt 216 (`-form216.patch`). No match, parked. Attempt 221 is the new closest form and the new base. It is saved as `-form221.patch` (applies to the saved source): 4840 bytes, 20 / 6 lines (205: 40 / 12, 207: 38 / 10), 544 bytes differ outside relocations (205: 567), no failed name condition, retail's block order. 203, 205, 210, 216, 217 and 218 were first rebuilt unchanged for their dumps; 205 to 218 gave the figures of the note. Four of the six attempts were used, all scratch compiles with the limit 186, no snippets and no linked run. The other two were left, because no calculated form remained.

| attempt | change | bytes | lines all / masked | relocation sites raw / outside | insns / buckets | threads vrp1 / dom1 / vrp2 | offset / i | failed name conditions |
|---|---|---|---|---|---|---|---|---|
| 219 | 216 with a helper `getAngleBetween` in `isThinQuad` that is inlined late and takes both sides and both lengths by reference, `const int next = (k + 1) % 4;` once, and the tolerance as a parameter of `isThinQuad` | 4836 | 72 / 18 | 2054 / 897 | 1885 / 471 | 40 / 2 / 27 | 208 / 366 | none |
| 220 | 219 with `int next` (not const) and `j * 3` written out in the search loop (no local `first`) | 4840 | 28 / 11 | 1698 / 563 | 1885 / 471 | 40 / 2 / 27 | 208 / 367 | none |
| 221 | 220 with the three vertices of `readTriangle` read through `indexAt(indices, first + n)` again, not through `ids.a`, `ids.b`, `ids.c` | 4840 | 20 / 6 | 1679 / 544 | 1885 / 471 | 40 / 2 / 27 | 208 / 367 | none |
| 222 | 221 without the locals `ab` and `bc` of the triangle branch | 4836 | 100 / 23 | 2217 / 1049 | 1885 / 471 | 40 / 2 / 27 | 208 / 367 | 5 |

The predictions for 219, 220 and 221 were calculated from the dumps before the compile and held (220 was predicted with 1886 insns and has 1885). The prediction for 222 (no change of the code) was wrong.

### What is left in 221

| rows | what | state |
|---|---|---|
| 0xd74, 0xd76 | the loads of sp+208 and sp+220 are exchanged | cause known, no source found (point 5) |
| 0xd8a to 0xd90, 0x10b2 | the end of the list is loaded again; the `nop` follows from it | cause known (point 6) |
| 0x1012 to 0x1036 | reload registers, `r9` copied to `r6` too early | probably the same cause as 0xd8a (point 6) |
| 0x12d4 | name of the stand-in for the clone | needs the linked unit |

Right in 221 and not in 205: the exit copies at 0xd62 to 0xd72 and the slot 52 at 0x1182 and 0x1192. The slots 20 and 36, 0x5e6, all corner comparisons and the latch copies are right as well.

### What the dumps say

None of this is proven by a match.

1. **The name of `J2`.** vrp2 takes its names from the list that copyprop2 left, first for its 68 asserts, in rising order of the tested version. It releases them in the order of the block chain, and the SSA update takes them back from the last one, for the old names in rising order. In 205 and 210 the start of `merged` at the join is a high old name (1416, 1419), so `J2` comes behind all asserts, near the end of the list (89, 364). In 216, 217 and 218 its old name is 5 or 6, so `J2` is the 61st name taken back: that of the assert `i != merged[k]`. That lies in the first triangle's transformations, between about 720 and 830. This agrees with all five forms. So the inner header PHI of the indices has to be above about 830.
2. **219: names from the angle loop.** The references `&sides[k]`, `&sides[next]`, `&lengths[k]` and `&lengths[next]` give four names that forwprop2 sets free, and `180.0f - tolerance` gives one in ccp2. The inner PHI of the indices then gets a name above 1100, that of the quad stays below the outer one of the indices, and the start pointer is joined as in 210. The result of the helper adds one dead copy to the list; computing `next` once takes one away. Without that one name condition fails.
3. **220: the temporary at 0x5e6.** The cast of `k + 1` and its mask share one temporary of PRE when both have the same type. With `const int next` they have two types, the cast is folded into its use, and the latch at 0xf44 to 0xfc8 is wrong. With one type, the lower name keeps the variable, and that must be the cast, or the offset gets 209. Five dead copies of `j * 3` shift the list so that the cast gets 94 and the mask 906 (calculated: 92 or 93, and 897 or 901). In 205 the opposite change (the local `first`) did the same on another list.
4. **221: X of `c` on the exits.** The partition with the lowest name keeps the variable `quad.c.X`, and the moves at the loop border follow the pseudo numbers. vrp2's PHI behind the numerator block had 854, the first value of the header 846. The repeated index reads are redundant in FRE and leave about ten dead copies between the places 270 and 315 of the list, so the PHI gets 760 against 860. The rows 0xa56 to 0xa6a are right with it.
5. **0xd74.** Both loads have the same priority, so the scheduler keeps the order of the moves, which is that of the pseudos. Retail has the start of `merged` first, 221 the size. The size of the loop over `merged` (1377, a name from the loop header copying) and the size in the growth (1077) are both called `oldSize`; the lower one keeps the variable, so the loop's size becomes a new temporary with the low pseudo 189. Retail needs the loop's size to keep the variable or to have another one.
6. **0xd8a and 0x1012.** The block between the test in the search loop and the join behind the loop is made when critical edges are split. It stands in front of the latch, because the block in front of the join (the latch) is a predecessor of the join itself. vrp2's copy of the join and the compare of `push_back` are merged into it, so the latch and the triangle head stand between compare and store. vrp2 leaves the join itself to the class of its first predecessor. For retail's chain the found class would keep the join, with two found predecessors, and the triangle head would be the copy at the end of the chain. That copy is also what 0x1012 needs (round 82, point 3). The obstacle is the known one: the triangle head then gets the sum of the guard edge and the natural end, 12, where less than 4.35 is needed.
7. **Correction to round 81:** the locals `ab` and `bc` are not without effect. Without them the list gets four more dead copies in front of the names that count, and five name conditions fail (222).
8. Rejected by calculation, not compiled: one function for the three transformations of both triangles (it moves asserts of the first triangle, Z of `b` fails with every variant), and the four address names alone (the indices then get 718, below `J2`).
9. Point (4) of the task, 205 with the frequencies of 210, was not followed: 207 has the weight, but its separate `index` goes to `r4`, and 220 reaches `fp` without steering.

### Steering and inferred statements of 221

Steering: the flag `isQuad`, the stand-in at 0x12d4, and the `extern template` declarations of `squareroot`, `unmapGeometry`, `readTriangle` and, new, `getAngleBetween`. New and inferred: `getAngleBetween` with its reference parameters, the parameter `tolerance`, the single `next`, and the repeated index reads in `readTriangle`. Gone against 216: the local `first` of the search loop. The rest is as in 216. No retail symbol shows any of them. Only `ab` and `bc` were tested for removal (222), because the function is not exact. No simpler shape than `extern template` was found for `readTriangle`; the static helper of 215 is inlined early.

### Next steps

1. 0xd8a with 0x1012: a structure in which the found class keeps the join behind the loop with two found predecessors, and the triangle head has a frequency below 4.35. Calculate the frequencies first. The names have to be calculated again, because the threads of dom1 change.
2. 0xd74: the size of the loop over `merged` with a name below that of the size in the growth, or with another variable. Changing the shared vector code for it would touch matched functions.
3. If both hold: the linked unit with the clone, then the removal tests.
4. Do not try again: removing `ab` and `bc`, `const int next`, the local `first` on this base.

### Tools of this round

`build/r87` (ignored by git) holds `f219.cpp` to `f222.cpp`, `notes.txt` with the predictions and results, and new: `ev87.py` and `ev219.py` (the list of 216 or 219 with edits, and the name conditions on it), `df87.py` (entries of the list that differ between two forms), `ch.py` (the block chain around `push_back` in a tree dump), `gone.py`, `tr.py` and `j2.py` (history of names), and `run1.sh` (compile and all figures), and the listing `f221.full.txt`. The dump directories were deleted.

## Round 88 (2026-12-27, r88-w1): attempts 223 to 228, 228 in total, parked

Base: attempt 221 (`-form221.patch`), rebuilt unchanged for its dumps. No match, parked, all six attempts used. Attempt 228 is saved as `-form228.patch` (applies to the saved source). It has more different lines than 221 (42 against 20), but fewer when registers and slots are masked (4 against 6), and the rows 0x1012 to 0x1036 are right for the first time. All compiles were scratch compiles with the limit 186. There was no linked run. Two sets of snippets were compiled (four and two forms), and one more snippet compile failed with a syntax error.

| attempt | change | bytes | lines all / masked | relocation sites raw / outside | insns / buckets | threads vrp1 / dom1 / vrp2 | offset / i | failed name conditions |
|---|---|---|---|---|---|---|---|---|
| 221 | base, rebuilt | 4840 | 20 / 6 | 1679 / 544 | 1885 / 471 | 40 / 2 / 27 | 208 / 367 | none |
| 223 | 221 with the `push_back` in a test of its own in front of the four sides, and the second test of `ids.d` behind them | 4980 | 1830 / 2176 | 4334 / 2998 | 1914 / 479 | 40 / 7 / 21 | 210 / 367 | 2 |
| 224 | 221 with a local `bool isQuad`, set in the search loop together with `push_back` and `break`, and the sides inside `if (isQuad)` | 4960 | 1138 / 607 | 3857 / 2575 | 1897 / 475 | 43 / 12 / 13 | 207 / 374 | 9 |
| 225 | 224 with `int corners` (3 or 4) in place of the bool | 4836 | 1275 / 679 | 4561 / 3180 | 1883 / 471 | 44 / 3 / 23 | 207 / 374 | 5 |
| 226 | 221 with `if (ids.d != 0xffff) merged.push_back(j);` behind the sides, then `if (ids.d != 0xffff) { thin quad } else { triangle }`; `isThinQuad` marked pure | 4836 | 88 / 17 | 2762 / 1551 | 1885 / 471 | 43 / 2 / 27 | 208 / 367 | 3 |
| 227 | 226 with `quad.a - quad.d` as an argument of `isThinQuad`, without the locals `ab` and `bc`, and with a local for `normal.Z` | 4840 | 336 / 124 | 2157 / 1010 | 1887 / 471 | 43 / 2 / 27 | 208 / 371 | 3 |
| 228 | 226 with the loop of `isThinQuad` as `int k = 0; do { ... } while (++k < 4);` | 4840 | 42 / 4 | 1703 / 568 | 1885 / 471 | 42 / 2 / 27 | 209 / 367 | none |

Predictions: the threads of 225 and the registers of 226 at 0x1012 were predicted and found, and so were the name conditions of 228. Refuted: 223 and 224 as a whole, the names of 227, and "0x5e6 stays right" for 228. The three parts of 227 were compiled together as a calculated set.

### What is left in 228

| rows | what | state |
|---|---|---|
| 0x5e6, 0x5ea, 0xa5e, 0xa66, 0xd78, 0xd7a, 0x10d8, 0x10da | `sl` and `r8` exchanged | cause known (point 5), new against 221 |
| 0xd74, 0xd76 | the loads of sp+208 and sp+220 are exchanged | as in 221, not worked on in this round |
| 0xd80 to 0xd8e, 0x10b2 | the end of the list is loaded again between compare and store; the `nop` follows from it | cause known (point 4) |
| 0x10f0 to 0x10f8, 0x125a to 0x1262, 0x12a8 to 0x12c2 | reload registers one further in the rotation | probably a consequence of 0xd8a |
| 0x12d4 | name of the stand-in for the clone | needs the linked unit |

### What the dumps say

None of this is proven by a match.

1. **Correction to round 87, point 6: the copy at the end of the block chain is the head of the quad branch, not that of the triangle branch.** The registers at 0x1012 need the quad head (retail 0xd90, `r0`) directly in front of the later block at 0x1012, while the triangle head stays in its place. 226 and 228 have this and get retail's registers there.
2. **How 226 gets it.** The second join holds only the test, so vrp1 can thread it. Its first predecessor is the edge of the triangle, so the triangle class keeps the join with its frequency of 4, and the quad class gets the copy. A join that begins with an inlined call has another order of predecessors after the cleanup (223), and then the wrong class keeps it. In 223 the second join also has 15 PHIs and the test, 16 in all, and vrp2 threads a join only up to 15.
3. **A `push_back` inside the search loop is refuted for retail when the join is threaded before dom1 (224, 225).** The quad branch is then dominated by `count > i + 1`, dom1 threads the rejecting edge past the test of the outer loop, `i + 1` is computed twice, and ivopts takes a counter that starts at 1. The frame becomes 388. This also explains the frame of 388 in round 71. The join has to stay whole until vrp2.
4. **0xd80 to 0xd8e.** The edge from the test in the search loop to the first join is split, and the block is merged with the compare of `push_back` and stands in front of the latch. So compare and store are not neighbours. For retail the found class has to keep the first join. The copy of the triangle edge must then not be merged with the triangle head, which needs its own frequency of 4 (the natural end and the else arm together have 12).
5. **Names of 226 and 228.** In 226 the quad branch begins with the constructor loop of `sides[4]`, and the first test of the loop over `k` is threaded in vrp1. That leaves two PHIs with one argument (`k = 0` and the memory name) in the list of released names, and three conditions fail. With the do-while there is no first test of `k`, and all conditions hold. The shift of the list moves the mask of `k + 1` from 920 to 75, below the cast (95). The lower one keeps the shared temporary (round 87, point 3), so the offset gets 209 and `sl` and `r8` are exchanged.
6. **227.** Without the fourth side in front of the test, that side is computed in front of the constructor loop. Retail has it behind (0xe0e to 0xe26), so all four sides belong in front of the test.

### Steering and inferred statements of 228

New against 221. Steering: `__attribute__((pure))` on `isThinQuad`; without it the call heuristic should move the estimate of the test from 72/28 to 51/49 (calculated, not compiled without it). Inferred: the test of its own for `push_back`, and the do-while in `isThinQuad`. The rest is as in 221, including the flag `isQuad`, the stand-in at 0x12d4 and the `extern template` declarations. No retail symbol shows any of them, and none was tested for removal in this round.

### Next steps

1. 0x5e6 on the base 228: shift the list so that the cast of `k + 1` gets a lower name than its mask, and keep the name conditions. `s4.py` and `s5.py` calculate the conditions, but not yet these two names; add them first.
2. 0xd80 to 0xd8e: the found class first at the first join (for example with the bound of the search loop tested in its body, as in 192 and 193), together with something that keeps the triangle head a block of its own. Calculate the frequencies first.
3. 0xd74 as in round 87, point 5.
4. Then the linked unit with the clone, and the removal tests.
5. Do not try again: `push_back` in the search loop with any flag, the second test behind the sides with the first in front of them, a side as an argument of `isThinQuad`.

### Tools of this round

`build/r88` (ignored by git) holds `f221.cpp` and `f223.cpp` to `f228.cpp`, `notes.txt` with the predictions and results, and new: `sb.py` (blocks of a tree dump), `pj.py` (the joins that test `ids.d`, for each pass), `df88.py` (origin of the names in two forms), `ev88.py` and `ev226.py` (the list of a chosen base with edits), `s3.py` to `s5.py` (searches on it), and `sn/` (snippets). The dump directories were deleted.

## Round 89 (2026-12-27, r89-w1): attempts 229 to 234, 234 in total, parked

Bases: attempts 228 and 221, rebuilt unchanged for their dumps. No match, parked, all six attempts used. Attempt 234 is saved as `-form234.patch` (applies to the saved source; the patched source was compiled and gives the same listing). It is the closest form so far: 4840 bytes, 15 lines different, 4 with registers and slots masked, 24 bytes different outside relocations. All compiles were scratch compiles with the limit 186. There was no linked run.

| attempt | change | bytes | lines all / masked | relocation sites raw / outside | insns / buckets | threads vrp1 / dom1 / vrp2 | offset / i | failed name conditions |
|---|---|---|---|---|---|---|---|---|
| 228 | base, rebuilt | 4840 | 42 / 4 | 1703 / 568 | 1885 / 471 | 42 / 2 / 27 | 209 / 367 | none |
| 229 | 228 with `goto found;` in the search loop (label in front of the four sides) and an object with an empty constructor at the head of the triangle arm | 4848 | 95 / 53 | 3675 / 2374 | 1885 / 471 | 42 / 2 / 27 | 209 / 367 | none |
| 230 | 228 with that object in front of the `push_back` instead (no `goto`) | 4840 | 24 / 1 | 1101 / 27 | 1885 / 471 | 42 / 2 / 27 | 209 / 367 | none |
| 231 | 230 with only `sideAB` in front of the test of the `push_back`, then `const bool isQuad = ids.d != 0xffff;`, the other three sides and `if (isQuad)` | 4812 | 479 / 188 | 3958 / 2617 | 1888 / 473 | 39 / 4 / 28 | 209 / 367 | see point 6 |
| 232 | 231 with `vertexIndices` declared in front of `ids.setRelative(firstVertex)` | 4812 | 482 / 186 | 3957 / 2616 | 1888 / 473 | 39 / 4 / 28 | 209 / 367 | see point 6 |
| 233 | 231 with `const int index = d;` in `setRelative` | 4816 | 514 / 174 | 3903 / 2591 | 1888 / 473 | 39 / 2 / 30 | 208 / 367 | see point 6 |
| 234 | 221 with the object with the empty constructor in front of the `push_back`, nothing else | 4840 | 15 / 4 | 1098 / 24 | 1885 / 471 | 40 / 2 / 27 | 208 / 367 | none |

Predictions: 234 was predicted row by row and found. For 229 the rows 0xd86 to 0xd8a were right and the block order was wrong. For 230 the rows 0xd8a to 0xd90, 0x10b2 and 0x12a8 were right; the registers at 0x10f0 and 0x125a were wrong. For 231 the blocks of the join were right and everything else was wrong. For 232 the count was wrong, because it took the virtual PHIs of `acSquare`, `bcSquare` and `lengths` for real ones. For 233 the threads and blocks were right and the names were left open.

Snippets, not counted as attempts: about 25 compiles in the sets s1 to s3 (17 forms of a small skeleton) and c1, d1, e, h, k (20 forms). The second group is this function with the body of the search loop replaced by calls to an unknown function. It shows the blocks and threads of the real function, but not its names, registers or listing. If such a skeleton should count as an attempt, the limit of this round was passed.

### What is left in 234

| rows | what | state |
|---|---|---|
| 0xd74, 0xd76 | the loads of sp+208 and sp+220 are exchanged | cause known (round 87, point 5), not worked on in this round |
| 0x1012 to 0x1036 | reload registers of the quad's copy of `setRelative` (`r0 r1 r2` for retail's `r1 r4 r0`), and the place of `mov r6, r9` | cause known (point 2) |
| 0x12d4 | name of the stand-in for the clone | needs the linked unit |

0x5e6, 0xd80 to 0xd90, 0x10b2, 0x10f0, 0x125a and 0x12a8 are all right in 234.

### What the dumps say

None of this is proven by a match.

1. **0xd80 to 0xd90 with 0x10b2 is solved.** A constructor that is called directly in the function leaves a label when it is inlined. In front of the `push_back` that label keeps the compare from being merged into the exit block of the search loop. The compare then stands behind the triangle class and directly in front of the store, reload inherits the pointer to the end of the list, and the `nop` at 0x10b2 falls into place. The object itself is a steering part. A natural call with an inlined constructor at this place would do the same.
2. **0x1012.** Reload hands out registers in rotation along the block chain. Retail needs `r0` as the last one in front of this block. In 228 and 230 the quad head (0xd92) is a copy at the end of the chain and gives it. In 221 and 234 the quad head stands behind the store, and the last one is `r5`.
3. **0x10f0 and 0x125a contradict 228 and 230.** Retail has the edge block at 0x1260 directly behind the triangle head and the one at 0x10f6 behind the loop of the quad, as in 221 and 234. In 230 vrp1 threads the second test, the triangle head is merged into the block of that test in front of the quad loop, and the critical edge of the first `std::min` is split there. That copy is the one that is kept. So retail's second test, if there is one, is not threaded before the critical edges are split (087t).
4. **A second test that survives until vrp2 gives all block positions at once.** dom1 leaves a block alone when it has 16 or more statements and PHIs (virtual PHIs do not count). One side in front of the first test and three behind it give 24 and 19 (counted at 074t, copies included). vrp2 then threads both tests, the 0x1260 block is at retail's place, the quad head is at the end of the chain, and the end of the list has the lower name in the compare at 0xd80 (228 to 230 have the two exchanged). The block of the second test has to begin with a statement that is not an inlined call; otherwise the order of its predecessors turns round and the quad class keeps it. With four sides in front of the first test vrp1 threads the second one. With two and two the second one has 13, and dom1 threads it.
5. **The test in `setRelative`.** With the second test alive, the PHIs of `merged` are no longer in the block of `setRelative`, and dom1 threads its test (13 statements against 13 and 3 PHIs in 221). An `int` for the index keeps dom1 from folding the test, and vrp2 threads it as before (233).
6. **Why 233 is still far away.** The three PHIs that are gone were also three names. `merged` takes 10 names of the list in front of 073t, where 221 and 234 take 13, and every scalar behind it moves by three. `why.py` counts 13 and so reports too few failures for 231 to 233 (it names two); with 10, 233 fails six conditions. By calculation (`s6.py`), no shift of the dead stores (-12 to 13) with one edit of the list, and none of 514668 random pairs of edits, gives fewer than three failures. With one or three names more in front of the indices, one dead store fewer or more and one more name give none. In addition the start of `merged` is joined wrongly out of SSA form (129t, "Fail due to conflict"): the PHI behind the `push_back` has the name 389, below that at the join of `setRelative` (764), and is joined with the new start first. In 221 and 230 it is above. That gives the three copies more (1888 insns, 473 buckets).
7. **`goto found` (229)** turns the found edge into the first one, and the found class keeps the join. The copy for the triangle class then has the frequency 12. The simulator of the block order needs 0 for the block at 0x54a and 4 for the triangle head, so in retail the triangle class keeps the join. The same argument refutes next step 2 of round 88.
8. **`pure` on `isThinQuad` and the do-while of 228 are not needed** in 234, which has one test and a plain `for` loop.
9. A flag member that `readTriangle` clears and both tests read keeps the corners from being replaced by scalars at all (snippets k1, k2).

### Steering and inferred statements of 234

New against 221: `struct EmptyScope` and its object in the quad arm (steering). The rest is as in 221: the flag `isQuad`, the stand-in `insertVertexIndexOverflow` at 0x12d4, and the `extern template` declarations of the helpers (steering); the struct `SCollisionIndices` with its member order, `readTriangle`, `isThinQuad`, `getAngleBetween`, `getPlaneOffset`, `indexAt` and `setRelative`, the order of the sides in front of the test, and the count in both arms (inferred). No retail symbol shows any of them, and none was tested for removal in this round.

### Next steps

1. Decide between two bases. 234 needs another source of `r0` at the end of the block chain, in front of 0x1012. 233 has all blocks right but needs one or three more names taken in front of the indices, and a higher name for the start of `merged` behind the `push_back`.
2. For 233, look first for a natural statement with a PHI of `merged` or of `relativeD` at the join of `setRelative`. It would bring the names back, and with 16 statements also make the `int` of point 5 unnecessary.
3. 0xd74 as in round 87, point 5, on either base.
4. A natural source for the label of point 1.
5. Then the linked unit with the clone, and the removal tests.
6. Do not try again: `goto found` in the search loop, the object at the head of the triangle arm, a second test directly behind the first, a flag member for both tests, two sides in front of and two behind the first test.

### Tools of this round

`build/r89` (ignored by git) holds the tools of round 88, `f229.cpp` to `f234.cpp`, `notes.txt` with the predictions and results, and new: `run1.sh` (compile and all figures), `w1.py` (block order with changed frequencies), `s6.py` (name conditions on the list of 233), `lastr2.py` (reload registers in chain order), and in `sn/`: `mk9.py` (small skeleton of the join), `mk10.py` with `one.sh` (this function with an opaque search loop), `j2.py` to `j4.py` (blocks, threads and predecessors for each pass), `ct.py` (statements of the block of `setRelative`) and `ms.py` (copies and PHIs of the start of `merged`). The dump directories were deleted.

## Round 90 (2026-12-27, r90-w1): attempts 235 to 237, 237 in total, parked

Base: attempt 234 (`-form234.patch`), rebuilt unchanged for its dumps, and 230 as a comparison. No match, parked. Three of six attempts were used; for the other three no form with a favourable prediction was found. Attempt 237 is 234 with its body unchanged, moved into the present unit in `src` and linked. It is saved as `-form237-unit.patch`, which applies to `src/game/rendering/CCustomBatchGridSceneNode.cpp` and `config/android-arm.json`, not to the saved source. `src` and `config` themselves are unchanged. No snippets were compiled.

| attempt | change | bytes | lines all / masked | relocation sites raw / outside | insns / buckets | threads vrp1 / dom1 / vrp2 | offset / i | failed name conditions |
|---|---|---|---|---|---|---|---|---|
| 234 | base, rebuilt | 4840 | 15 / 4 | 1098 / 24 | 1885 / 471 | 40 / 2 / 27 | 208 / 367 | none |
| 235 | 234 with `const unsigned int mergedCount = merged.size();` in front of the search over `merged`, the corners as `a b c d`, `center` initialised directly, the plane tests written out, `relativeD = index - base`, no locals `ab` and `bc` | 4812 | 599 / 262 | 3802 / 2490 | 1888 / 473 | 40 / 2 / 27 | 208 / 364 | 2 |
| 236 | 234 with a late inlined template `contains(merged, i)` that has a local for the size, the plane tests written out, `relativeD = index - base` | 4816 | 572 / 263 | 3955 / 2643 | 1888 / 473 | 40 / 2 / 27 | 209 / 364 | 3 |
| 237 | body of 234 in the present unit, limit 186, linked | 4840 | not counted | linked: 24 bytes differ, none in a relocation | as 234 | as 234 | as 234 | none |

Predictions: 235 and 236 were refuted (the names, and the block order for 235). 237 was predicted and found. The first compile of 236 failed with an error (the vector class has no const `operator[]`), and the first run of 237 changed `updateTexturePool`, because the growth of the texture vector needs an `extern template` declaration as well. Both were repeated with that one correction and are counted once.

### The linked unit (237)

- The unit as it stands in `src` is exact for all 43 selected symbols with `-finline-limit=186` in a linked run. So one limit serves the unit and this function, and the comment in the source that asks for 200 is wrong.
- With the body of 234 in it, the 43 symbols stay exact, and the linked function differs from retail in 24 of 4840 bytes: 0xd74 to 0xd77 and 0x1013 to 0x1037. No relocation differs.
- **0x12d4 is solved.** `config` already gives `insertVertexIndexOverflow` the name, address and digest of the clone at 0x2cf859 as a local extra, so the linked call is retail's. A clone made by GCC is not needed, and the general `push_back` of attempt 110 is not either.
- For a match, the function has to leave `extra_definitions` and `open_extras` and become a selected symbol.

### What is left

| rows | what | state |
|---|---|---|
| 0xd74, 0xd76 | the loads of sp+208 and sp+220 are exchanged | cause known (points 1 to 3) |
| 0x1012 to 0x1036 | reload registers of the quad's copy of `setRelative`, and the place of `mov r6, r9` | cause known (points 4 to 6) |

### What the dumps say

None of this is proven by a match.

1. **0xd74.** The header copy pass (070t) copies the test `k < merged.size()`, and the copy of the size gets a new high name (1378). The growth of `push_back` uses the same value (FRE). copyrename3 gives the loop's size, `oldSize` and the result of `std::max` one variable. Out of SSA form the partition with the lowest name keeps the variable. That is the result of `std::max` (1078), so the loop's size gets a temporary with a low pseudo. Retail needs a name of the loop's size below 1078 but above that of `k + 1`, because otherwise the compare at 0xb4 is turned round.
2. **What this excludes.** Every form that calculates the size in the loop's test keeps the order of 234. An iterator loop has no size, and a signed bound gives a signed branch; retail has `bcc`. An `empty()` or a local in front removes the calculation from the header.
3. **A local in front of the loop (235, 236)** gives the size a low name, but puts a statement at the start of the outer loop's body. The outer loop's header then has the block number 4, in front of the join of the growth. 073t names the header's start of `merged` first (1150), and the join of the growth gets the lowest name (7 in 235). Out of SSA form joins that one with the new buffer first, the start of `merged` falls into two variables, and there are three copies more (1888 insns, 473 buckets). With the late helper the statement ends up in the same block, and the size has a lower name than `k + 1`, so the compare is turned round as well. On the list of 235, no shape with one memory PHI more or less, one shift of the dead stores (-6 to 9) and one edit met the name conditions with the creation order of the source.
4. **0x1012: only the quad head can give `r0`.** 234 has `r5` in front of the block, from 0x528; that is one step in the rotation. Of the blocks that end in `r0`, those at 0x90c, 0x10de, 0x1136, 0x1096 and 0x51c are needed where they stand by the registers behind them. Only the quad head (0xd92) can move behind the end of the function without a change elsewhere, as in 230. So 234 needs the quad head as a copy that jump threading makes.
5. **234 nearly makes this copy.** vrp1 threads the entry of the constructor loop of `sides[4]` (`3 != -1`), and the copy stands at the end of the chain. But the join behind the `push_back` is still a block of its own: 054t makes it as the preheader of that loop, and the copy is merged into it. mergephi2 (063t) would remove the join only if each of its PHIs were used by the loop header alone, and its PHI for `merged` is used later. Without that PHI, both edges would go to the header, and the copy would stay at the end. No source form was found that does this: `merged` is not addressable at 058t, so the constructor loop cannot touch it.
6. **230 cannot be repaired.** Its edge block of the first `std::min` stays in front of the quad loop because the cleanup removes the block with the lower number, which is the natural one. Retail needs the edge block directly behind the triangle head (0x1260 with `r1`, then 0xd80 with `r2`). An object at the triangle head or the triangle arm in front of the quad loop puts one of the two in the wrong place by calculation. What remains is a second test that is alive until vrp2 (231 to 233).

### Steering and inferred statements

As in 234. 237 adds only what the unit needs: `extern template` declarations for the growth of the segment and texture vectors, and the unit's limit of 186. No statement was tested for removal, because the function is not exact.

### Next steps

1. Continue from the unit form 237, so that each run also checks the neighbours.
2. 0x1012: go on from 233. It needs the join behind the `push_back` to stay a block of its own in front of the second test. mergephi2 merges it there today, and that costs the three names of point 6 of round 89.
3. 0xd74: look for a form in which the size is calculated in front of the loop, `k + 1` has a lower name than the size, and the outer header still has a higher block number than the join of the growth.
4. When the function matches, these places count on it being open: `tests/test_reporting.py` (the row of `rendering/CCustomBatchGridSceneNode.cpp`), `extra_definitions` and `open_extras` of the unit, the comments at the head of the source and on the function, and `docs/matches/BatchGridStaticInitializer-research.md`. Other files in `docs/matches` that name the function were not read one by one.
5. Do not try again: a size local in front of the loop, in the function or in a late helper; an iterator loop; a signed bound.

### Tools of this round

`build/r90` (ignored by git) holds the tools of round 89, `f235.cpp`, `f236.cpp`, `mk235.py` to `mk237.py`, `notes.txt` with the predictions and results, and new: `n90.py`, `o90.py` and `p90.py` (searches with realistic values for inserted names), `q90.py` (the same on the list of 235), `jq.py` (block chain of a tree dump) and `tb.py` (insns of a block after reload). `lastr2.py` needs `rlr.py` and `mks.sh` first. The dump directories were deleted.

## Round 91 (2026-12-27, r91-w1): attempts 238 to 242, 242 in total, parked

Base: attempt 234, rebuilt unchanged for its dumps. No match, parked. Five of six attempts were used; for the sixth no form with a favourable prediction was found. The best form is attempt 240, saved as `-form240.patch` (applies to the saved source). Attempt 242 is 240 with its body unchanged in the present unit, linked. It is saved as `-form242-unit.patch`, which applies to `src/game/rendering/CCustomBatchGridSceneNode.cpp` and `config/android-arm.json`. `src` and `config` themselves are unchanged.

| attempt | change | bytes | lines all / masked | relocation sites raw / outside | insns / buckets | threads vrp1 / dom1 / vrp2 | offset / i | failed name conditions |
|---|---|---|---|---|---|---|---|---|
| 234 | base, rebuilt | 4840 | 15 / 4 | 1098 / 24 | 1885 / 471 | 40 / 2 / 27 | 208 / 367 | none |
| 238 | 234 with `max(count, oldSize)` for `max(oldSize, count)` in `_M_insert_overflow` | 4840 | 17 / 4 | 1098 / 24 | 1885 / 471 | 40 / 2 / 27 | 207 / 366 | none |
| 239 | 238 with a local `first = j * 3` for the three vertices of the search loop | 4840 | 17 / 4 | 1098 / 24 | 1885 / 471 | 40 / 2 / 27 | 207 / 366 | none |
| 240 | 239 with `first + 1` and `first + 2` in the two arms that take these corners; the third arm keeps `j * 3` | 4840 | 13 / 4 | 1094 / 20 | 1885 / 471 | 40 / 2 / 27 | 208 / 366 | none |
| 241 | 240 with the two tests of 233 (`pure`, the do-while loop, `int` in `setRelative`) and `ids.isQuad = true;` behind the `push_back` | 4836 | 73 / 19 | 2187 / 1032 | 1885 / 471 | 39 / 2 / 29 | 207 / 366 | 5 |
| 242 | body of 240 in the present unit, limit 186, linked | 4840 | not counted | linked: 20 bytes differ, none in a relocation | as 240 | as 240 | as 240 | none |

Block order: as 234 in 238 to 240, different in 241.

Predictions: 238 was right for 0xd74 and did not foresee the exchange of two slots. 239 was refuted. 240 and 242 were found as predicted. 241 was right for the 13 names of `merged` and wrong for the block order, which was its purpose.

Snippets, not counted: five compiles (t1 to t5) of small code that contains nothing of this function.

### 0xd74 is solved

This is confirmed by the listing of 240 and by the linked run, not by a match of the whole function.

1. The size of `merged` and the result of `std::max` share a variable because of the PHI `<1, size>` between them. `max(oldSize, count)` compares `size < 1`; vrp1 turns that into `size == 0`, and phiopt1 then makes no MAX_EXPR. `max(count, oldSize)` compares `1 < size`, phiopt1 makes `MAX_EXPR <1, size>`, and the PHI is gone. RTL expansion gives the same compare, branch and move as before, and the two loads get retail's order.
2. Without that PHI, PRE makes two representatives fewer. The PHIs of `lengths[k]` and `lengths[next]` then get names in the other order, and the slots 20 and 36 are exchanged at 0xe66, 0xeaa, 0xfc0 and 0xfca. Two redundant expressions fewer in the arms (the local `first`) put the names back.
3. The names that copyprop2 frees are taken block by block from the end of the function, but forwards inside a block. Attempt 239 was predicted with the reverse order inside a block and failed because of it.

### What is left

Only 0x1012 to 0x1036: the reload registers of the quad's copy of `setRelative` (`r0 r1 r2` for retail's `r1 r4 r0`) and the place of `mov r6, r9`.

### What was found about 0x1012

Retail needs the quad head as a copy at the end of the block chain (round 90, points 4 and 5).

1. **A join of its own in front of the second test does not help (241).** The statement keeps the join until vrp2, and `merged` takes 13 names again. But the join is then the only predecessor of the copy that vrp2 makes, and the copy is merged into it. The quad head stands at place 91 of the chain, and `r5` stays in front of 0x1012. This refutes next step 2 of round 90.
2. **Removing the join in front of the constructor loop does not help either (snippet t4).** If the list stays addressable until vrp1, mergephi2 does remove the join, and both ways of the store enter the loop header. But vrp1 gives every loop a preheader before it threads. The join is back, and it takes in the copy of the header. In the snippet this holds with an address that sits in a PHI only vrp1 can fold; it was not compiled in this function.
3. So, as far as these forms show, the copy of a loop header always has one predecessor and is merged. A copy that stays alone has to come from a block that is no loop header and is entered from both ways of the store. The second test of 231 to 233 is such a block, with the join merged into it. That is the cause of the three missing names of `merged`, so both cannot be had by keeping the join.
4. A label in the join was not compiled. As the GCC source is remembered, jump threading does not copy labels, so the copy would have none that prevents the merge.

### Steering and inferred statements of 240

As in 234: `struct EmptyScope` and its object in the quad arm, the flag `isQuad`, the stand-in `insertVertexIndexOverflow` and the `extern template` declarations of the helpers are steering. The struct `SCollisionIndices` with its member order, `readTriangle`, `isThinQuad`, `getAngleBetween`, `getPlaneOffset`, `indexAt`, `setRelative`, the order of the sides in front of the test and the count in both arms are inferred. New: the order of the arguments of `std::max` is inferred. The local `first` is inferred, and its use in two of the three arms only is steering. No statement was tested for removal, because the function is not exact.

### Next steps

1. Continue from the unit form 242.
2. Apply the changes of 240 to 233 without the kept join, and search its list for the three names of `merged` (`s6.py`). By the calculation of round 89 no small edit of the old list was enough, and the start of `merged` was joined wrongly there as well, so this needs a new idea for the PHIs of `merged`, not only a shift.
3. Or look for another block between the `push_back` and the loop of `sides[4]` that is no loop header, tests something vrp1 or vrp2 can decide, and is entered from both ways of the store.
4. Do not try again: a statement that keeps the join in front of the second test; an addressable `merged`; `max(oldSize, count)`.
5. The places that count on the function being open are listed in round 90, next step 4.

### Tools of this round

`build/r91` (ignored by git) holds the tools of round 90, `f238.cpp` to `f241.cpp`, `notes.txt` with the predictions and results, and new: `g.py` (lines of a dump), `slist.py` (dead statements of dce1), `cl.py` (list of copyprop2 in the order it is taken), `defs2.py` (new names between two passes), `vb.py` (blocks of a dump without virtual operands) and `lk.py` (linked bytes against retail). The dump directories were deleted.
