# CStreamTexture::loadPVRTexture(int&) (0x2dfe48, 1376 bytes): research

## Update 2026-12-26 (r41-w2): matched with form 33

The function is in `src/game/rendering/CStreamTexture.cpp`, unit `tu-cstream-texture`, 1376 of 1376 bytes. All 25 selections of the unit are exact after linking.
Three compiles in this visit, 35 in total.

| Attempt | Form | Function | Rest of the unit |
|---|---|---|---|
| 33 | form 30, `!gUsePvrtc` in place of `true` as the last argument of `convert` in the TGA branch | exact | constructor C2: 9 bytes at 0x2f2 |
| 34 | as 33, without the unused `extern int g_temp;` | exact | constructor C2: 9 bytes at 0x2f2, another order |
| 35 | as 33, `extern unsigned int s_bufferSize;` moved in front of `g_buffer` | exact | exact |

**Why the comparison at 0x390 changed.** PRE takes released SSA names from a stack. Its last entries before the match were 169, 331, 393 and 428, and the face count took 331, which is above the next
face (301), so GCC wrote the comparison the other way round. VRP1 uses up the whole stack (it even makes the new names 583 to 590) and fills it again when it removes its assertions. A name released
before VRP1 therefore changes nothing (form 32). One more name released between VRP1 and PRE moves every later name by one place, and the face count takes the one in front, 169.
`!gUsePvrtc` is such a name. No early pass knows its value; the first dominator pass knows it from the branch on `gUsePvrtc`, passes the constant to `convert`, and `dce2` releases the name. The dumps show it as calculated:
the face count is 171 and the next face 303 (both two higher, because the new expression has two names of its own).

**Why the constructor changed.** GCC keeps the variables of a function in a hash table by declaration number, here with 251 entries, and the order of the PHIs follows the table. With the new declarations `size` of the ATC
loop (4754) and `s_bufferSize` (3248) had the same remainder, so `size` was put elsewhere, in front of `skipped`. Attempt 34 moved the collision to `level`. A model of the table reproduced the order of these variables in all three
builds and showed which places of the `s_bufferSize` declaration are free of a collision. Only the order of two declarations differs, and no artificial declaration was needed.

Inferred from code generation, with no direct proof in the binary:

- `!gUsePvrtc` as the last argument of `convert` in the TGA branch (retail passes the constant 1), and the test `if (!gUsePvrtc)` around that call, which is always true there;
- the template `StreamTextureOptions<int>` with `convertBuffer()` and the empty `started()`, both called through a function pointer by `startImage()`;
- `if (faces)` and the empty object `DirtyBitScope` in `ITexture::setDataDirty`.

They leave no code. The text below is the earlier history. The inactive source it mentions was removed; it is in the history of `nonmatching/rendering/`.

## Earlier rounds

Source: `CStreamTextureLoadPVRTexture.cpp` (removed), the whole `tu-cstream-texture`
source with loadPVRTexture added.

The table and the first list describe the first saved form; the present one is form 30 of round 39 (last section).

| Symbol | Address | Size | Result |
| --- | --- | --- | --- |
| `_ZN14CStreamTexture14loadPVRTextureERi` | 0x2dfe48 | 1376 | 1380 B, `non_reloc_diff=809` (`tryunit --measure`); 610 instructions against 608, similarity 0.857 |

The byte count is high because a block sits in another place and shifts the code after it. The calls, constants
and field accesses agree with retail. Remaining differences:

- The `pixel_format::convert` call of the pooled path is at 0x428 in retail, before the colour and float
  parameter block. This source puts it after the PVRTC block.
- The value of `gUseVRAMPooling`, known to be zero in the path without pooling, is in r8 in retail and in r7
  here. The address of `s_fileBuffer` is in r7 in retail and in r8 here. Most of the other register differences
  follow from these two.
- `setAllLevelsDirty` has the type word and the level count in each other's registers.

Six attempts, and what they settled:

- `if (!gUsePvrtc)` around the convert call in the TGA branch, although it is always true there, puts the ATC
  block out of line as in retail.
- `dimension2d` bound to a const reference gives the retail stack frame.
- The dirty-bit loop needs the bit array address computed before the word index, and a do-while loop that tests
  `faces > ++face`. With a for loop, the pool slot is spilled instead of the face counter.
- An int or unsigned face count, a conditional expression or a helper for it, and a bit helper or a local bit
  pointer all give the same bytes.

Next step: change the frequency of the pooled convert block, or the number of uses of `s_fileBuffer`, and keep
the rest.

## Block order (r21-d19, saved form recompiled unchanged, simulator)

The simulator reproduces the order of the saved form. The cold blocks at the end are, in ours: colour and float parameters, PVRTC image,
pooled `convert`, ATC image. Retail: pooled `convert`, colour and float parameters, PVRTC image, ATC image. The first three have the same frequency in ours
(565, each 29% of 1949), so only the heap order of equal keys decides. If the pooled `convert` block is a little more frequent than the
other two (tried: 570 and 610), the simulator gives retail's order for the whole function. Swapping the arms of `if (!gUseVRAMPooling)` does not
give it in the simulator. No source that raises only this block was found. No complete proposal.

Free recheck 2026-12-25 (not counted): CStreamTextureLoadPVRTexture.cpp in today's tu-cstream-texture: 1380/1376, 809 differing bytes.

## Round 29 (r29-w5, attempts 7 and 8, parked)

| Form | Size | Differing bytes | Change |
| --- | --- | --- | --- |
| 7 | 1384 | 1024 | `if (!gUsePvrtc) convert(...)` in an inline helper, called from the TGA branch and from the pooled path |
| 8 | 1380 | 809 (the bytes of the saved form) | the helper only in the pooled path, and the path without pooling in an inline member `createImage()` |

What the simulator adds to the tie of the three cold blocks (each 565):

- Every frequency of the pooled `convert` block from 566 to 760 gives retail's order for the whole function. 975 does not.
- 760 is what 39% of 1949 gives. That is the prediction of a call (29%) together with an early return (61%), so it is what a helper gives that ends after
  the `if` and is inlined after the profile pass.
- Retail's order also appears when both other blocks are three lower (562). That is what late inlining gives, because the call edge frequency is cut to thousandths.

Form 7 has the 39%, but the late helper call has side effects on two other predictions. The test of `gUseVRAMPooling` becomes 71% to 29%, because only
the pooled arm then starts with a call. The test of `gUseAtc` becomes 50%, because both arms contain a call. Retail has the ATC block out of line, so
the TGA branch cannot start with a call at that point. In form 8 each helper has one user and is therefore inlined before the profile pass.

A form is still needed that has the helper in the pooled path inlined late, the test in the TGA branch written directly, and a call in the
first block of the path without pooling. A second user of the helper elsewhere in the unit would do it. None is known. Attempts: 8.

## Round 30 (r30-w6), reading only, attempts still 8

One more way to break the tie of the three cold blocks, by arithmetic only (not simulated, not compiled): the pooled `convert` block is in the arm with
pooling, the PVRTC image in the arm without, and the colour and float block after both. If the test of `gUseVRAMPooling` leaned a little towards pooling,
the frequencies would be ordered `convert`, colour and float, PVRTC image, which is retail's order. The simulator's range of 566 to 760 for `convert` means a
probability above 50% and up to 67% for that arm. No source with such an estimate is known.

## Round 32 (2026-12-25, r32-w5), simulator only, attempts still 8

The saved form was rebuilt unchanged with dumps (1380 bytes, 809 differing). The block order simulator reproduces its order.

- The idea of round 30 is refuted. Giving the test of `gUseVRAMPooling` any lean towards pooling (51 to 85 percent tried) moves the whole pooled arm in front of the other one.
- Retail's order for the whole function appears when the arm without pooling loses 1 to 10 percent of its frequency at its start, with the branch itself still at 50 percent
  (factors 0.90, 0.95 and 0.99 tried). The code after both arms then loses half as much, so the three cold blocks are ordered pooled `convert`, colour and float, PVRTC image.
  Factors of 0.80 and less put the pooled arm first.
- Such a loss is what a test leaves behind that is removed after the branch estimates and whose other side leaves the function. A plain flag with an early return loses 39 percent, which is
  too much. No natural source for a loss under 10 percent is known.

## Round 33 (2026-12-25, r33-w4): forms 9 to 13, 13 attempts in total

Retail's block order is reached (form 10, now the saved source). It is still 1380/1376 bytes with 809 different at equal offsets, because the
first register difference shifts the code by two bytes. The aligned listing differs in 214 lines. What remains is register allocation.

| Attempt | Form | Size | Differing bytes | Result |
|---|---|---|---|---|
| 9 | at the start of the arm without pooling: `if (gUseVRAMPooling) return -1;` | 1384 | 1032 | the 4% estimate of a negative return falls on the wrong branch, because the return has no block of its own |
| 10 | as 9, with `budget = 0;` before the return | 1380 | 809 | 4% loss at the start of the arm, retail's block order |
| 11 | saved form, `-finline-limit=72`, PVRTC image, ATC image and colour block in inline members | 956 | 655 | the members stay calls |
| 12 | as 11, with static functions | 1196 | 862 | the helpers are inlined late, but their blocks keep 565, so the tie stays. `setDataDirty` stays a call |
| 13 | as 10, with a `noreturn` call in place of the return | 1380 | 809 | loss of 0.05%; registers as in 10, 314 lines |

The impossible test in form 10 is a means to lower the frequency. Nothing in retail shows it. It must be labelled as inferred if it ever goes into a match.

Cause of the remaining difference. Three values compete for r7 and r8. Retail has the GOT offset of `s_fileBuffer` in r7, and the value of
`gUseVRAMPooling` and the GOT offset of `gUsePvrtc` in r8. Ours is the other way round. Priorities when they are pushed as potential spills:

| Value | Form 10 | Form 13 |
|---|---|---|
| `s_fileBuffer` offset | 386 | 424 |
| `gUsePvrtc` offset | 423 | 388 |
| `gUseVRAMPooling` value | 492 | 494 |

The offset of `s_fileBuffer` must be pushed after the value of `gUseVRAMPooling`. It therefore needs more than 494 with 12 or 13 as divisor, about one more
reference in a block as frequent as the start of the pooled arm (194 of 1000), or the value of `gUseVRAMPooling` needs less than 386. That value has two references in
the entry block (250 each) and one in the PVRTC block. Form 13 shows that changing the arm frequency alone is not enough.

`-finline-limit=72`: the 23 other functions of the unit have retail's bytes outside relocations with this flag too (the static initializer was not compared), so
the flag is possible for this file. It is no help for this function as long as `setDataDirty` is one inline member, because it is then too large.

Next step: look for a form with one more use of `s_fileBuffer` in the pooled arm that disappears after register allocation. One attempt of this visit was not used.

## Round 34 (2026-12-25, r34-w5): forms 14 to 16, 16 attempts in total, parked

Form 10 was rebuilt unchanged with dumps and stays the best form (1380/1376, 115 of 625 lines differ in the aligned listing). Its 46 call targets agree
with retail (`callees.py`).

| Attempt | Form | Size | Aligned lines that differ | Result |
|---|---|---|---|---|
| 14 | no impossible test; `SColor white;` with an empty constructor declared before `file->drop()`, filled by an inline `set()` | 1364 | 395 | the label of the constructor does not change an estimate; the colour block and the GOT base move |
| 15 | no impossible test; `int ready = 0; if (!busy && position++ >= delay) ready = 1; if (ready <= 0) {early return}` | 1368 | 461 | the early return has 36.7% in place of 61%; the pooled arm comes first |
| 16 | as 15, but `int ready = 1; if (busy \|\| position++ < delay) ready = 0;` | 1368 | 446 | the same estimates and block order as 15; the entry test has retail's direction |

What the IRA dump of form 10 shows. This is more exact than the table of round 33. The priority is the cost divided by the number of
conflicts, and the value pushed last gets r7:

| Value | Cost | Divisor | Priority |
|---|---|---|---|
| value of `gUseVRAMPooling` | 4432 | 9 | 492 |
| address of `s_fileBuffer` in the PVRTC and ATC blocks | 4368 | 10 | 436 |
| GOT offset of `gUsePvrtc` | 4656 | 11 | 423 |
| GOT offset of `s_fileBuffer` | 5024 | 13 | 386 |

Two independent conditions follow for retail's registers:

1. The value of `gUseVRAMPooling` must fall below the address of `s_fileBuffer` (436). Either the PVRTC block becomes about 14% more frequent relative to
   the block with the test, or the value gets two more conflicts (4432 / 11 = 403; one more gives 443, which is not enough).
2. The GOT offset of `s_fileBuffer` must rise above that of `gUsePvrtc`. Form 13 fulfils this one (424 against 388), but not the first.

Forms 15 and 16 were meant to change the first condition from the entry test. They scale the test block and the PVRTC block together (3898 to 4235 and 543
to 614 before the entry is rescaled), so that ratio cannot be changed there. The entry condition is ruled out as the cause.

Tools of the round 34 list that were checked against these two conditions:

- entry condition (flags, joined `int`, `||` against `&&`, early return): scales both blocks alike, see above;
- constructor labels: form 14, no effect on the estimates;
- a different estimate for `gUseVRAMPooling`: excluded by the simulator in round 32, because it moves the whole pooled arm;
- a higher estimate for `gUsePvrtc`: the PVRTC block would exceed the pooled `convert` block (565) and lose retail's cold order, unless `convert` rises too;
- helpers inlined late: forms 7, 11 and 12;
- redundant tests: forms 9, 10 and 13 set the order, not the registers;
- case labels, index helpers, loop forms and `> 0` tests on an accessor: these places have none, the tests are on global `bool` values.

Smaller differences that are separate from the two conditions: the operand order of the width and height bytes in the ATC block (0x4f4), the registers of the face and
level counts in `setDataDirty` (0x3f2), one store order (0x39c), and the argument setup of the TGA `convert` call (0xa4 to 0xcc).

Next step: find a source that raises the PVRTC block and the pooled `convert` block together by at least 14%, that is, an estimate of 33% or more in place of 29% for both
`gUsePvrtc` tests, or a form that keeps two more values alive together with the value of `gUseVRAMPooling`.

## Round 35 (2026-12-25, r35-w4): forms 17 and 18, 18 attempts in total, parked

Form 10 was rebuilt with dumps (1380/1376, 115 of 625 aligned lines, 813 differing bytes outside relocations with this round's count). It stays the saved form. All call targets agree. The simulator and a replay of the
register allocator's push order both reproduce it.

| Attempt | Form | Size | Differing bytes | Lines | Result |
|---|---|---|---|---|---|
| 17 | form 10, `getFaceCount() * mipLevelCount` in `setAllLevelsDirty` | 1380 | 819 | 116 | the level count is loaded later; worse |
| 18 | form 10, `unsigned int bits = mipLevelCount; bits *= getFaceCount();` | 1380 | 813 | 115 | the bytes of form 10: GCC orders the two operands itself |

So the spelling of this product is not the cause of the exchanged registers in `setAllLevelsDirty`. Retail's loads come in the order of form 10.

**The two conditions of round 34 are really one.** In retail the GOT offset of `s_fileBuffer` is given a register before both the value of `gUseVRAMPooling` and the offset of `gUsePvrtc`. It takes r7, and the
other two, which overlap with it, get r8. It has to be the last of the three to be pushed.

The replay was run with other estimates for the two `gUsePvrtc` tests (29% to 50% each). Any estimate of 33% or more on either one puts the offset of `s_fileBuffer` behind that of `gUsePvrtc`. It passes the value of
`gUseVRAMPooling` only with 50% for the pooled `convert` block and 29% for the PVRTC block. The convert block then has a frequency of 975, and the block order does not allow that (the limit is 760, round 29). So
a change of these estimates cannot give both the order and the registers. The answer has to be a different number of references or conflicts, for example one more use of `s_fileBuffer` in the pooled arm (round 33).

Tools checked: estimates of both tests (above), the entry condition (round 34), late helpers (rounds 29 and 33), constructor labels (round 34), redundant tests (rounds 33 and 34), operand order (forms 17 and 18).
The function has no case labels, search loops or `> 0` accessor tests.

## Round 36 (2026-12-25, r36-w6): form 19, 19 attempts in total, parked

Form 10 was rebuilt with dumps (1380/1376, 809 differing bytes outside relocations with this round's count, 119 lines of 625). It stays the saved form.

| Attempt | Form | Size | Differing bytes | Lines | Result |
|---|---|---|---|---|---|
| 19 | form 10, `setData(gUsePvrtc ? s_fileBuffer + 52 : s_fileBuffer + 18, ...)` in the pooled arm | 1388 | 978 | 129 | the buffer is loaded in both arms and both loads stay in the code; retail loads it once |

The form confirms the diagnosis of rounds 33 and 35: with exactly one more use of `s_fileBuffer` in the pooled arm its GOT offset is in r7 there and the offset of `gUsePvrtc` comes from r8, as in retail (0x30a).
The use must not leave code. Retail loads the buffer once and adds a selected 52 or 18 (0x310 to 0x320), so the expression of form 10 is right at this place, and the use must be somewhere else.
A repeated `s_fileBuffer + 18` in the `convert` call does not count, because GCC joins it before the allocation.

Next step: a use of `s_fileBuffer` in the pooled arm that GCC keeps until the register allocation and joins afterwards, for example at the end of two arms that the last jump pass merges.

## Round 37 (2026-12-26, r37-w6): form 20, 20 attempts in total, parked

Form 10 was rebuilt with dumps (1380/1376, 809 differing bytes outside relocations, 119 lines). It stays the saved form.

| Attempt | Form | Size | Differing bytes | Lines | Result |
|---|---|---|---|---|---|
| 20 | no impossible test; the pooled `convert` with an early return in the static function `convertTgaBuffer()`, the image creation in the static function `createStreamImage()`, one caller each | 1380 | 809 | 153 | both are inlined before the branch estimates, so all blocks keep the frequencies of the form without helpers |

**One estimate explains both the block order and the registers.** The replay of the allocator now also follows the order in which the freely colourable values are removed, and it reproduces the spill order of form 10. In the form without the
impossible test (both arms 1949):

- The pooled `convert` block at 740 to 765 gives retail's r7 and r8 (GOT offset of `s_fileBuffer` in r7, value of `gUseVRAMPooling` and GOT offset of `gUsePvrtc` in r8). 565 (now) and 700 do not.
- With 757 or 760 there, and the PVRTC image a few units below the colour block (560 to 565 against 565 to 567), the block order simulator gives retail's order for the whole function.
- 760 is 39% of 1949, a call (29%) together with an early return (61%). Round 35 concluded that this test alone could not give both. That followed from comparing the priorities as they are in the dump;
  they rise when the offset of `gUsePvrtc` is removed first.

So the target is a pooled `convert` behind a test with 39%, which means a helper with an early return that is still a call at the estimates. What keeps it from being one:

- With one caller it is inlined early, because the function disappears and nothing grows (form 20). Only a body above the limit for automatic inlining stays a call, and this one is far smaller.
- With the TGA branch as second caller (form 7) it stays a call, but then the TGA branch starts with a call and the `gUseAtc` test gets 50%.
- The pooled arm then starts with a call as well, so the arm without pooling must also start with one, or the test of `gUseVRAMPooling` leaves 50%. `createStreamImage()` is too small for this; a static function
  with the whole arm without pooling would be large enough (not compiled).

Next step: a second caller of the helper that does not change the TGA branch. No other function of this file calls `convert` in retail.

## Round 38 (2026-12-26, r38-w5): forms 21 to 26, 26 attempts in total, parked

Form 10 was rebuilt with dumps (1380/1376, 809 differing bytes outside relocations). Form 21 confirms the target of round 37: the size, the block order, r7 and r8 and nearly all other registers are now retail's.
**13 bytes outside relocations are left** (form 25, now the saved source; the call targets agree).

| Attempt | Form | Size | Differing bytes | Result |
|---|---|---|---|---|
| 21 | no impossible test; the pooled `convert` with an early return in `StreamTextureOptions<int>::convertBuffer()`, an `extern template` member called through a function pointer; the empty member `started()` called in the same way at the start of the other arm | 1376 | 24 | the pooled `convert` block has 760 |
| 22 | as 21; `texture` is stored before `poolSlot`; the ATC width and height are put together from single bytes, high byte first; signed product in `setAllLevelsDirty` | 1376 | 13 | the first two changes fix 0x39c and 0x4f4; the product stays |
| 23 | as 22; `bits = mipLevelCount;`, face count, `getDirtyBits()`, `bits *= faces;` | 1376 | 13 | the bytes of 22 |
| 24 | as 23, `bits += 31;` as its own statement | 1376 | 13 | the bytes of 22 |
| 25 | as 22, `setDataDirty(bool force) const` in the shape of retail's own copy (below) | 1376 | 13 | the bytes of 22 |
| 26 | as 25, `setDataDirty` stays a call until the branches are estimated | 1376 | 13 | the bytes of 22 |

`convertBuffer()` through a function pointer and the empty `started()` are inferred from the branch estimates. Nothing in retail shows them.
The empty call is needed because the pooled arm now starts with a call; without a call in the other arm the test of `gUseVRAMPooling` would leave 50%.

**What is left (0x3f2 to 0x40b).** In the arm that marks all levels, retail has the level count in r1 and the face count in r2, ours the other way round. The order of `muls` and `adds #1` follows from that.
The allocator takes the level count first, because it has the higher weight (three references of 82, together 246, against 82 + 59 + 82 = 223 for the face count), and gives it r2. r1 then goes to the face count.
For retail's registers the face count must be taken first, or the level count must prefer r1. Equal weights would be enough by the sort rule of the allocator (calculated, not tested); they need about 100% instead of 72% for a face
count of 1. The preference for r1 starts at the end pointer and is used up before it reaches the level count.

**Retail has its own copy of this helper:** `_ZNK6glitch5video8ITexture12setDataDirtyEb` at 0x453ef0 (engine code, weak). It shows the parameter and the test `data || force` in both arms. In that copy the level count is in r2 and
the face count in r1, as in ours. So the form of the helper is probably right, and the difference comes from the way it is embedded here.

Do not try again: the spelling of the product (forms 17, 18, 22, 23 and 24; the reassociation pass sorts the operands, also for `int`) and the time of inlining (form 26).

The saved source is a file of its own from before the rest of the unit was matched. For a match the function, the late helpers and the `ITexture` members have to go into today's `CStreamTexture.cpp`.

Next step: a source difference around the call that makes the face count heavier or the level count lighter, without a change of the helper itself.

## Round 39 (2026-12-26, r39-w1): forms 27 to 32, 32 attempts in total, parked

The function now stands in today's `CStreamTexture.cpp`. **2 bytes are left** (form 30, now the saved source, 1376/1376): one comparison at 0x390 has its operands
exchanged (`cmp r2, ip; blt` where retail has `cmp ip, r2; bgt`). The registers of `setDataDirty` are solved.

| Attempt | Form | Size | Differing bytes | Result |
|---|---|---|---|---|
| 27 | form 25 in today's unit, with `convert`, `CBatchMesh`, the pool slot's texture and the late helpers added. The TGA header needs a packed view of its own (`PackedTgaHeader`), because the constructor reads the unpacked one. The first compile without that view was a declaration error (1352 bytes) | 1376 | 15 | the 13 bytes of form 25 and the comparison at 0x390 |
| 28 | as 27, `if (faces != 3)` around the fill in the "mark all levels" arm | 1376 | 287 | face count in r2 as in retail, but the level count in r7 |
| 29 | as 27, `if (faces)` around the fill, the two word pointers in a struct with an empty constructor | 1376 | 273 | level count in r1 as in retail; the struct member and the loop pointer become two registers |
| 30 | as 29, but with plain pointers and an empty object `DirtyBitScope` in front of them | 1376 | 2 | only the comparison is left |
| 31 | as 30, `getFaceCount()`, `levels` and `faces` as `int` | 1376 | 2 | the bytes of 30 |
| 32 | as 30, `s_fileBuffer[3]` in place of `header[3]` in the ATC block | 1376 | 2 | the bytes of 30 |

**Why the registers of the level count and the face count were exchanged.** The weights are sums over the references. The level count has F + 2g and the face count
F + 0.72F + g, where F is the frequency of the block with the type test and g that of the block behind the face count. With g = F the level count is heavier and is coloured first. Retail's
registers need the face count first, so g must be at most 0.72F. The level count must also not be lighter than the type word (2F), so g must be at least about 0.5F.
A test of the face count behind `getFaceCount()` gives 50%. Value range propagation removes it, because the count is 6 or 1. The label of the empty constructor keeps the block behind it
separate, so it keeps its lower frequency; without the label it is merged and takes F again (reasoned). In form 28 the test was threaded and the merged block had 0.28F, which is too low.

`if (faces)` and `DirtyBitScope` are inferred. They leave no code, and nothing in retail shows them directly.

**Other copies of the helper in retail.** `ITexture::setDataDirty(bool) const` 0x453ef0 and the copy inside `CTexture::unbindImpl` (0x4ebeec) have the level count in r2 and the face count in r1. The local clone
`setDataDirty.clone.0` (0x45b710) has them as in loadPVRTexture. The first tests `data || force`, the second has no test of `data` (as if `force` were true), and the clone and
loadPVRTexture test only `data` (as if `force` were false). So the real header seems to contain something that depends on `force` being false. What it is was not found. A header
that gives all four copies would replace the two inferred statements.

**What is left: the comparison at 0x390.** GCC puts the lower SSA version first. In form 30 the face count of the loop is a name that PRE takes from the list of released names. The names are

| Form | Names that PRE takes last, in this order | Face count | Next face |
|---|---|---|---|
| 25 (standalone, right order) | ..., 320, 267, 342, 275 | 267 | 309 |
| 27 | ..., 331, 393, 428, 313 | 393 | 301 |
| 30 | ..., 169, 331, 393, 428 | 331 | 301 |

The order in the table is inferred from the names, not printed by GCC. One more shift gives the face count the name 169, which is below 301. From 27 to 30 the list moved by one, and the test `if (faces)` is the
likely reason: value range propagation makes a name for it and releases it afterwards. Form 32 released one more copy earlier, in the copy propagation, and nothing moved: the pass needed one new name less. So what
counts is probably the number of names that value range propagation makes, not the number released before it.
In form 31 the face count is the PHI result itself and gets version 300, one above the next face (299), because PHI results are numbered at their first use when the helper is inlined.

**The constructor.** With form 30 `CStreamTexture::CStreamTexture` C2 has 9 differing bytes at 0x2f2 (C1 is exact; in form 27 both differed). The order of the PHIs of `skipped` and `size` in the ATC loop is reversed, because it
follows the hash of the declaration numbers, and the new declarations shift them. One or more declarations between loadPVRTexture and the constructor should repair this. It was not tried, because every change of
loadPVRTexture shifts the numbers again. All other functions of the unit keep retail's bytes; the static initializer was not compared.

Next step: one more tested name in loadPVRTexture that value range propagation has to track and that leaves no code and no other frequency, for example a test whose value is used again behind it. Then
repair the constructor. Do not compile forms 21 to 32 again.
