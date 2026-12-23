# CustomSkyBoxSceneNode constructors C1 (0x2dec0c, 1456 B) and C2 (0x2df1bc, 1416 B)

One source in `src/game/rendering/CustomSkyBoxSceneNode.cpp` (unit `tu-custom-sky-box-scene-node`)
gives both. Both are selected and exact after linking.

The constructor is the saved attempt 6, unchanged (commit 518c8d3f). Attempts used: 7 of 7 for each
(the limit of 6 plus one attempt the user allowed).

| Form | C1 | C2 | Link |
| --- | --- | --- | --- |
| 6, path as a literal | 0 bytes differ | 0 bytes differ | failed then: string order |
| 7, path as a named array | 0 bytes differ | 1 byte differs | strings right, C2 failed |
| 6 again, after `SunMoonBillboardSetup` | 0 bytes differ | 0 bytes differ | both exact |

The byte counts exclude relocation fields. The last row is a new measurement, not a new form.

## The string order

Retail has four strings in one run: the source path (0x5bb51c), `./skybox.bdae` (0x5bb570),
`farcity-mesh` (0x5bb580) and `sky-mesh` (0x5bb590). GCC puts literals into `.rodata.str1.4` in the
order in which it expands the functions. The constructors use the path last, but in retail
`SunMoonBillboardSetup` (0x2dd2fc) comes before them and uses the same path.

The unit therefore defines that function in front of them, as an uncredited extra definition (324 B
like retail, not exact; see `nonmatching/rendering/SunMoonBillboardSetup.md`). The 128 bytes of the
pool then equal retail. `MyBillboard` has a key function placeholder, so its vtable and destructors
are not emitted here yet (`nonmatching/rendering/MyBillboardDestructors.md`).

As a named array (attempt 7) the path had the right place too, but one compare in C2 had its operands
exchanged, in the inlined tree iterator (0x2df6a8).

## Local helper bodies

Three stand-ins replace local copies GCC made in retail. At `--measure` level
their code equals retail apart from the trailing alignment `nop`.

| Stand-in | Retail address | Size | Forms compiled |
| --- | --- | --- | --- |
| `allocateDefaultStringBlock(void*)` | 0x2de8ec | 2 | 1 |
| `std::insertOverflow(IndexVector*, ...)` | 0x2de0f0 | 110 | 2 |
| `std::insertOverflow(HeightVector*, ...)` | 0x2ddba4 | 162 | 3 |

They are declared in `local_extras` with padding `c046` and `verified` digests of the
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
