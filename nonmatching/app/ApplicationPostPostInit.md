# Application::PostPostInit (0x287b94, 952 bytes)

`ApplicationPostPostInit.patch` applies to `src/game/app/Application.cpp` and
`config/android-arm.json` at e3df741a (`git apply`). It adds the function to
`tu-application` with the flag `-fstack-protector`. Object-level result
(`tryunit --measure`): 948/952 bytes, 451 differing bytes outside relocations. The functions
already selected in the unit keep `non_reloc_diff=0`. Nothing was linked and no credit is
claimed. Two of six attempts are used.

## What blocks a selection: the unit's data layout

The format `"%i.%i.%i"` is at 0x5b7540. Retail reads it as the section anchor 0x5b7504 plus
0x3c (`adds r1, #60` at 0x287cd4, which the draft lacks). That anchor lies 0x100 bytes into
the unit's `.rodata`, after `fast_atof_table`, the `operator[]` name and the
`*_vehicle_trans` tables. The function can be selected only when the unit contains that data.
`ApplicationDrawAndUpdateAfterMovie.md` describes the same block for `_Draw` and
`UpdateAfterMovie`. The file's static initializer (`_GLOBAL__I_`, 0x285b74) is not matched.

## What else differs

The control flow and the calls agree. The rest of the difference is register allocation in
the render target block and what follows from it:

| Value | Retail | Draft |
| --- | --- | --- |
| `__stack_chk_guard` GOT offset | stack, sp+12 | r9 |
| `preferences` address | sl | r8 |
| `g_colorTex` GOT offset | r9 | stack, sp+12 |
| `g_depthBuffer` GOT offset | fp | stack, sp+20 |
| screen height | stack, sp+16 | fp |
| screen width | stack, sp+20 | stack, sp+16 |
| mipmap flag, then zero | r8 | sl |

The allocator dump of form 2 gives these priorities: guard 960, height 541, `g_colorTex` 496,
`g_depthBuffer` 469, width 318, mipmap flag 270. A higher frequency for the block would raise
all of them except the guard together, so it cannot by itself put both offsets ahead of the
height. A change has to alter the uses or the live ranges of these values.

## Forms tried

1. Rectangles with four `int` members: 952 bytes, 364 differing. The size agrees only because
   the rectangle copies store their members in the wrong order, which costs four bytes.
2. Rectangles made of two points with a member-wise `operator=`: 948 bytes. The store order
   within the first rectangle is now retail's. This is the form in the patch.
