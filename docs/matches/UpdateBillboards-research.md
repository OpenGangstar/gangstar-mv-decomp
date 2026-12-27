# CCustomBatchGridSceneNode::updateBillboards (0x2d1084, 1432 B)

## Update 2026-12-25: matched (r34-w1, 10 attempts in total)

`CCustomBatchGridSceneNode::updateBillboards` (0x2d1084, 1432 bytes) is exact in unit `tu-batch-grid`, and the 40 functions selected before stay exact. The
source is `src/game/rendering/CCustomBatchGridSceneNode.cpp`. The code of the function is that of attempt 9; attempt 10 is the first compile in the merged unit.

The function needs a second user of `IBuffer::unmap` in the file. That is CreateCollisionsList (0x2d161c). It is matched since 2026-12-27; at that time it stood in the unit
as an open extra with retail's size and earned no credit (see `CreateCollisionsList-research.md`).

The unit now uses `-fno-data-sections` in place of `-fdata-sections`. The evidence from retail:

- CreateCollisionsList, the static initializer and CreateCollisionCallbackWithSleep address `countcol`, `vHalf` and their `count` at offsets 4, 8 and 20 from
  0xaa54ec, the address of the `count` of CreateCollisions. That is one section anchor for one `.bss`.
- The vtable, the VTT and the five construction vtables stand at 0x644920 in the order and with the gaps of our single `.data.rel.ro` section.

The rest of this file is the research history; statements there that the function does not match are out of date. The candidate
source named there has been removed.

Source: `BatchGridUpdateBillboards.cpp`, a copy of the unit `tu-batch-grid` with the
candidate added. The unit's other 24 functions stay equal at measure.

Status: nonmatching at unit level, 9 attempts. The source is attempt 9: equal to retail at object level outside
relocations, blocked only by CreateCollisionsList (see the last section).

| attempt | size | bytes that differ, relocations excluded | change |
|---|---|---|---|
| 1 | 1448 | not recorded | first form |
| 2 | 1416 | not recorded | block structure of retail |
| 3 | 1428 | 548 | `getLengthSQ`, unsigned `operator[]`, `transformPoint` helper |
| 4 | 1432 | 280 | the loop advances `first` itself |
| 5 | 1428 | 405 (shifted) | sign test written out in place of a temporary vector |
| 6 | 1428 | 82 instruction rows in an aligned comparison | attempt 5 with the near miss of CreateCollisionsList in the unit (r21-d13) |
| 7 | 1436 | 211 (shifted from 0x4a4) | attempt 6 with `unsigned short` vertex numbers and a separate loop variable (r22-x4) |
| 8 | 1432 | 2 | attempt 7 with `m_segments` as `boost::intrusive_ptr<CBatchMesh>` (r25-x3) |
| 9 | 1432 | 0 | attempt 8 with `c` and `s` declared at the top of the function (r29-w5) |

## Remaining difference

Attempt 5 has every block, call and floating-point operation of retail in the same order.
What differs is register allocation, and one extra copy in retail:

- Retail negates the angle into r3 and copies it to r5 (0x2d1490); ours negates r5 in place.
- Across calls retail keeps `j` in r8, `center.Y` in r9, `center.X` in fp, and spills the
  cosine and the address of the first vertex. Ours keeps `j` in r9, `center.Y` in sl, the
  first vertex address and later the cosine in fp, and spills `center.X`.

IRA orders these by frequency. In ours the block after the 0.01 test has frequency 900 and
the vertex loop 9100. `center.X` costs 16144 and the cosine 16720, so the cosine wins.
Below a frequency of about 860 `center.X` would win, and below about 720 `j` would be
coloured before the loop counter and get r8, as in retail. So retail probably gives the
part after the test a lower frequency. This is an inference from the costs, not tested.

Ours gets 71% there because the `continue` block calls the destructor of the mapped
positions, which predicts that block as unlikely. The prediction would be even if the
other side also held a call at that point, or if the destructor were already inlined.
The destructor is not inlined early because `IBuffer::unmap` is folded into it, and that
happens because it has only one caller in this source. Another function of the retail
unit that maps a buffer would change this.

## Next form

Retry after another function that calls `IBuffer::unmap` is in the unit. The extra copy at
the negation suggests that the angle had its address taken, for example by a helper with a
`float&` or `const float&` parameter.

Retail's CreateCollisionsList (0x2d161c) is such a function: it inlines `IBuffer::unmap`
twice. A near miss of it is in BatchGridCreateCollisionsList.cpp. Until it matches, this
unit has no second user, so the sixth attempt was left unused.

## Findings

- `-other.Y * Z + other.Z * Y` and so on is the operand order of the engine's
  `crossProduct`, as in the other units.
- `acosf(clamp(x, -1.0f, 1.0f))` with reference parameters gives retail's constant paths:
  below -1 the angle is pi and the 0.01 test is skipped, above 1 the billboard is skipped.
- `offset.getLengthSQ() >= maxDistance` compares as retail does.
- `a - 0.0f * z` becomes `a + z * -0.0f`. Retail has this term in both offsets.
- The position stream must be reached as `this + 1` of the 20-byte header.

## Attempt 6 (r21-d13, 2026-12-24)

The prediction under "Next form" was right. With CreateCollisionsList in the unit, `IBuffer::unmap` has a second user and
stays a call until after branch prediction. The 0.01 test then gets 50 percent, the part after it drops from
frequency 900 to 660, and all long-lived values take retail's registers or stack slots: `j` in r8, `center.Y` in r9, `center.X` in
fp, the cosine and the first vertex address on the stack. The extra copy at the negation of the angle appears too.
The two functions therefore have to enter the unit together. CreateCollisionsList is an open extra there, and its
own size in the merged source is unchanged (4960 bytes). The object was compiled with `-fno-data-sections`, which retail's
CreateCollisionsList needs.

What is left:

1. 0x236 to 0x25a: retail multiplies the stored vertex index (sp+0, in r0) and only then copies it to r7, the loop variable.
   Ours makes the copy first and multiplies r7.
2. The registers r1 to r3 up to 0x2f8 rotate after that place, and sp+72 and sp+76 are swapped.
3. The vertex loop: retail keeps `j` in fp and spills `mesh`, ours the other way round, and `first + k` has its
   operands swapped.

Point 1 fits a vertex index that stays `unsigned short` for the first access and is widened to `int` for `first + 1`.
See the round 21 proposal 0x2d1084.

## Attempt 7 (r22-x4, 2026-12-24)

The user allowed one further compile, of the text in rollout/r21/ask-2/0x2d1084.md: attempt 6 with `first` and `last` as `unsigned short`
and `for (int vertex = first; vertex < last; ++vertex)`. It was built from this file with the unit's flags and `-fno-data-sections`.
1436 bytes, retail has 1432. Apart from call targets and literal offsets:

- Point 1 of attempt 6 is gone: 0x236 to 0x25a now equals retail, and so do the registers r1 to r3 after it.
- sp+72 and sp+76 are still swapped (0x104, 0x296, 0x2a8, 0x384, 0x38c, 0x3a0).
- The vertex loop (0x4a4 to 0x51c) still differs. Retail stores r6 to sp+72 and moves r8 to fp before the loop. Ours moves r6 to fp and stores
  r8 to sp+60. Inside the loop the scratch registers rotate as a result. This is where the four extra bytes are.

The slot of the value in r6 is sp+72 in retail, shared with an earlier temporary, so the swap of sp+72 and sp+76 may depend on the loop.

Attempts so far: 7.

## Round 24 (r24-d2, diagnosis, no attempt used)

Attempt 7 was rebuilt unchanged: 1436 bytes. Both remaining points have one cause. The buffer, `j` and `mesh` are live through the vertex loop
without a use, IRA gives them equal cost there, and the one with the highest pseudo number gets fp. That is `mesh` in this file and `j` in retail.
`mesh` has a high number because the raw member `m_segments` is read in the body of the function; temporaries of inlined functions are numbered
below the locals. Retail's slot for `mesh` (sp+72, not sp+60) also shows a number below that of the cosine. The next form declares
`m_segments` as `boost::intrusive_ptr<CBatchMesh>`, as the constructor at 0x3f38bd suggests. See
rollout/r21/proposals-4/0x2d1084.md; it has not been compiled. Attempts so far: 7.

## Attempt 8 (r25-x3, 2026-12-24): miss by two swapped instructions

The user allowed one further compile, of the text in rollout/r21/ask-4/0x2d1084.md: attempt 7 with `m_segments` declared as
`boost::intrusive_ptr<CBatchMesh>`. This file was compiled once with the unit's flags and `-fno-data-sections`. 1432 bytes, as in retail.
Outside relocation fields two bytes differ, at 0x4aa and 0x4ac. In the entry of the vertex loop two independent moves stand in the other order:

| offset | retail | ours |
|---|---|---|
| 0x4aa | `mov fp, r8` | `mov r9, r1` |
| 0x4ac | `mov r9, r1` | `mov fp, r8` |

Everything predicted in round 24 holds: `j` is in fp during the loop, `mesh` goes to sp+72, and the swap of sp+72 and sp+76 is gone. Only the
order of these two moves was not predicted; its cause has not been examined. Call targets were not checked, because the comparison was made on the
object, not on a linked unit.

The first compile did not equal retail, so the form was not ported to the merged source, as the permission requires.

Attempts so far: 8.

## Attempt 9 (r29-w5, 2026-12-25): object code equal, integration blocked

Cause of the last two bytes: the moves at the loop entry are written by IRA in ascending order of pseudo number. In attempt 8 the cosine
had 187 and `j` 193. Retail moves `j` first, so its cosine has the higher number. Locals are numbered in descending order of declaration,
so the cosine is declared before `j`. With `float c; float s;` beside `normal` at the top of the function all 1432 bytes agree outside
relocations (compiled with the unit's flags and `-fno-data-sections`; nothing was linked).

The body depends on a second user of `IBuffer::unmap` in the unit. That is CreateCollisionsList (0x2d161c), whose candidate has 4960 bytes
instead of 4840. An open extra must have retail's size, so updateBillboards cannot enter the unit before CreateCollisionsList has
4840 bytes. Next visit: no new form is needed here, only that function.

Attempts so far: 9.

## Round 34 (r34-w1, 2026-12-25): nothing compiled, 9 in total

CreateCollisionsList does not have to match first. Its attempt 19 has exactly retail's size (4840 bytes, compiled as a copy of the unit with `-fno-data-sections`), and
`BatchGridCreateCollisionsList-form19.patch` turns the saved source into it. An uncredited function of retail's size may stand in the unit as an open extra (docs/BUILDING.md, "Open extras").
The next step is to put both functions into today's unit.
