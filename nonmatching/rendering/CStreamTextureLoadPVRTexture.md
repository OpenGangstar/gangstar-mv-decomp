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
