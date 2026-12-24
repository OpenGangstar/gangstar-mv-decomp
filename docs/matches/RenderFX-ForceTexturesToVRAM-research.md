# RenderFX::ForceTexturesToVRAM (0x3b22f0, 364 B)

Update 2026-12-25: matched (r29-w3), 364 of 364 bytes in `tu-menufx`, whole unit exact. Attempts: 9 in all, 3 on this visit.

The last form is the round 18 patch with one change: the matrix is built with placement new in a plain word array, as the
matched `GetLocalPosition` in the same file does. The rectangles and the colour stay ordinary objects.

Why this moves stores that have nothing to do with the matrix: GCC tells two stack stores apart after register
allocation either by their declarations or because both are addressed from `sp`. The matrix built in the array has no
usable declaration. Its zero stores are addressed from `sp`, so they still cannot overlap the rectangles' `x_min`
stores (also `sp`), but they may overlap every store that goes through a register (`y_min`, `x_max`, `y_max`, the colour
bytes). Those stores get more forward dependences, and the scheduler prefers them among equals. That gives retail's order.

| Attempt | Size | Change | Result |
|---|---|---|---|
| 7 | 384 | both rectangles, the colour and the matrix in word arrays | the colour is copied with `memcpy` |
| 8 | 364 | the colour an ordinary object | matrix part exact; the GOT spill is early and two spill slots are swapped |
| 9 | 364 | only the matrix in a word array | exact |

`RenderFXForceTexturesToVRAM.patch` applies to `src/game/rendering/menufx.cpp` and
`config/android-arm.json` at 38ae71e8 (`git apply`). It adds the function to `tu-menufx` with the
unit's own flags.

Status: nonmatching. All six attempts are used: five by worker legacy-b, whose drafts were never
committed to main, and one by r18-scene.

| attempt | size | change |
|---|---|---|
| 1 | not recorded | separate field stores in the West Coast Hustle order |
| 2 | not recorded | field stores in member order |
| 3 | 360 | rectangle constructor that clears the fields, colour after the rectangles |
| 4 | not recorded | matrix before the colour |
| 5 | not recorded | colour before the rectangles, with the constructor |
| 6 | 364 | the unit's matrix (constructor with `__builtin_memset`) and flags; x_min, y_min, x_max, y_max store order (the patch) |

## Result of attempt 6

`tryunit` reports "linked bytes differ from retail at +0x14". The size is 364 of 364 and there are
171 of 171 instructions. The frame, the spill slots, the registers and all code after the first
test of `context` are the same as in retail. Only the order of about 15 instructions in the first
block differs:

- Retail stores the GOT pointer to `[sp, #16]` after all the zero stores of the two rectangles.
  The build stores it before them.
- Retail stores the address of `uv` to `[sp, #24]` after the four byte stores of the colour. The
  build stores it before them.
- Retail stores the matrix's second 1.0 after its zeros. The build stores it before them.

## Findings

- The spill slots go by how often each value is used. When the constructor writes the matrix fields
  one by one, the matrix address has five uses and takes the first slot. With `memset` the zeros
  are stored through sp, one use is left, and the matrix takes the last slot, as in retail.
- The `memset` also keeps its integer zero apart from the rectangles' float zeros. This gives the
  second `movs r3, #0` and the missing four bytes.

## Next idea (no attempt left)

The differences are choices of the scheduler after register allocation. In retail, stores to spill
slots stay behind earlier stores through pointers, as if they could overlap. SideMission::update
(0x2e3924) also differs from retail only in where two spill stores are placed. A cause common to
both may exist; none is known.

## Diagnosis r21-d4 (nothing new compiled)

The saved patch gives 364 of 364 bytes; only the scheduling of the first block differs. Retail stores the matrix element
at +16 after all zero stores of the matrix, and the spilled values after the stores of the rectangles and colour bytes.
GCC keeps this source order when it cannot tell the stores apart, for example when the objects are built by placement
new in plain word arrays (shown on an unrelated snippet for RenderFX's GetLocalPosition). Which of the objects are
built this way is not worked out, so there is no proposal.

Free recheck 2026-12-25 (not counted): RenderFXForceTexturesToVRAM.patch in today's tu-menufx: 364/364, 56 differing bytes.
