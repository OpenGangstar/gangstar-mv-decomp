# CustomSkyBoxSceneNode constructors: C1 (0x2dec0c, 1456 B) and C2 (0x2df1bc, 1416 B)

Source: `CustomSkyBoxConstructors.cpp`, a complete replacement for
`src/game/rendering/CustomSkyBoxSceneNode.cpp` (unit
`tu-custom-sky-box-scene-node`). It is not integrated.

## Result

Attempts used: 7 of 7 for each constructor (the limit of 6 plus one attempt the user
allowed). One source serves both. The preserved form is attempt 7.

| Form | C1 | C2 | Link |
| --- | --- | --- | --- |
| 6, path as a literal | 0 bytes differ | 0 bytes differ | fails: string order |
| 7, path as a named array | 0 bytes differ | 1 byte differs | strings right, C2 fails |

The byte counts exclude relocation fields.

With attempt 7 the linked C1 is exact. C2 has one compare with its operands exchanged, in
the inlined tree iterator (`node->_M_right != parent`, 0x2df6a8): retail `cmp r3, r2`,
ours `cmp r2, r3`. `tryunit` reports `linked bytes differ from retail at +0x4ec`.

## C1 alone

With the same source, C1 selected and C2 listed in `extra_definitions` (same size, bytes
not compared), `tryunit` reports all 18 selections of the unit EXACT, C1 included.
`CustomSkyBoxConstructors.unit.json` is the unit entry used. This has not been
integrated: the extra attempt was allowed for the pair.

## The string order

Retail's strings, all addressed directly from the GOT base (`path - GOT` is in the literal
pools at 0x2def48 and 0x2df4cc):

1. the source path (0x5bb51c)
2. `./skybox.bdae` (0x5bb570)
3. `farcity-mesh` (0x5bb580)
4. `sky-mesh` (0x5bb590)

As literals, all four land in one `.rodata.str1.4` section that ld cannot split, with the
path last, because the constructors use it after the others. In retail
`SunMoonBillboardSetup` (0x2dd2fc) comes first in the file and uses the same path.

The named array `skyBoxSourceFile` gets its own section at 0x5bb51c (84 bytes), and the
three literals fill 0x5bb570 to 0x5bb59c (44 bytes). Both spans equal retail.

The array changes nothing in the constructor code except the compare in C2. The compare
follows GCC's SSA numbering and had moved before with unrelated source changes. Probably
the extra declaration shifts it; this is an inference, no dump was made.

If `SunMoonBillboardSetup` is ever matched, define it in the unit and go back to the
literal of attempt 6: both constructors were equal at measure with it.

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
