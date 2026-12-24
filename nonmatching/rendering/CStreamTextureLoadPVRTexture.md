# CStreamTexture::loadPVRTexture (nonmatching)

Source: [CStreamTextureLoadPVRTexture.cpp](CStreamTextureLoadPVRTexture.cpp), the whole `tu-cstream-texture`
source with loadPVRTexture added.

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
