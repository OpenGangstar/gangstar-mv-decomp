# CustomSkyBoxSceneNode constructors: C1 (0x2dec0c, 1456 B) and C2 (0x2df1bc, 1416 B)

Source: `CustomSkyBoxConstructors.cpp`, a complete replacement for
`src/game/rendering/CustomSkyBoxSceneNode.cpp` (unit
`tu-custom-sky-box-scene-node`). It is not integrated.

## Result

`tryunit --measure`: C1 1456/1456 and C2 1416/1416 bytes, no difference outside
relocation fields. The link comparison has not passed, so neither function is
verified or counted.

Attempts used: 6 of 6 for each constructor. One source serves both.

## What blocks the link

All four string literals land in one `.rodata.str1.4` section, which the linker
cannot split. Retail's order is:

1. the source path (ends just before 0x5bb570)
2. `./skybox.bdae` (0x5bb570)
3. `farcity-mesh`
4. `sky-mesh` (0x5bb590)

Ours puts the path last. In retail `SunMoonBillboardSetup` (0x2dd2fc) comes
first in the file and uses the same path, so its literal is emitted first. The
unit does not define that function. `tryunit` reports
`.rodata.str1.4: retail compiler-local objects differ from local_objects`,
because our 128-byte span then runs into the next file's CSWTCH tables.

Two ways forward, neither compiled:

- Make the path a file-scope named array, the workaround described in
  `docs/BUILDING.md` ("Several non-adjacent strings"), and pass it to the
  allocation in the cell loop. This changes the constructor source, so it needs
  one more permitted attempt.
- Define `SunMoonBillboardSetup` in the unit, matched or as a same-size extra
  definition. Its checkpoint is `SunMoonBillboardSetup.cpp`; its listed forms
  already reach the attempt limit.

## Local helper bodies

Three stand-ins replace local copies GCC made in retail. At `--measure` level
their code equals retail apart from the trailing alignment `nop`.

| Stand-in | Retail address | Size | Forms compiled |
| --- | --- | --- | --- |
| `allocateDefaultStringBlock(void*)` | 0x2de8ec | 2 | 1 |
| `std::insertOverflow(IndexVector*, ...)` | 0x2de0f0 | 110 | 2 |
| `std::insertOverflow(HeightVector*, ...)` | 0x2ddba4 | 162 | 3 |

Declare them in `local_extras` with padding `c046` and `verified` digests of the
retail bodies. The retail names are the `_M_allocate_block`,
`_M_insert_overflow` (unsigned int) and `_M_insert_overflow_aux`
(vector2d<float>) copies at those addresses.

## What mattered

- The string's end pointer is `staticBuffer + 16` held in a proxy object. The
  same address written as `&finish` swaps an add and a shift.
- `intrusive_ptr::reset` tests the old pointer. The test is folded away, but
  the name it leaves behind changes SSA numbering, and with it the operand order
  of the tree iterator's `node->_M_right != parent` compare in C1 only.
- `cells[index]` with the array bound of 256, not a moving pointer.
- `SReferenceCount` is a base that sets the count before the vtable pointer.
- The deallocation helper tests the pointer after its count argument is formed,
  and the new block is installed through a by-value `set`.
- The backward walk in the height helper reads the range start once, before the
  loop.

Ghidra's decompilation of C1 confirmed the call order and arguments. Offsets,
sizes, registers and instruction order come from the retail listing.
