# CStreamTexture::loadPVRTexture (nonmatching)

Source: [CStreamTextureLoadPVRTexture.cpp](CStreamTextureLoadPVRTexture.cpp), the whole `tu-cstream-texture`
source with loadPVRTexture added.

The table and the first list describe the first saved form; the present one is form 10 of round 33 (last section).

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
