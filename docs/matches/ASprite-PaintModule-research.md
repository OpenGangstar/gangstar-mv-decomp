# ASprite::PaintModule(int, int, int, int) const (0x363f34, 1868 bytes): research

## Update 2026-12-26 (r37-w3): matched with attempt 25

The function is in `src/game/rendering/ASprite.cpp`, unit `tu-asprite`, 1868 of 1868 bytes, exact after linking with the rest of the unit.

Attempt 25 is attempt 23 with one change: `hasTexture()` returns `texture.get() != 0` after its null test, where it returned `true`.

Why it works. Attempt 23 needed exactly one more low SSA name that is released by the first dead code pass after VRP1 (rounds 35 and 36). The second
comparison is a statement of its own whose only use is an argument of the PHI in front of `if (hasTexture())`. No early pass knows that it is true. VRP1 knows it, puts
the constant 1 in the PHI and threads the test as before, and the dead comparison is then released by `dce1`. The names were calculated before the compile, and the dumps show them as calculated:
element 7 takes the new name (124), 3 and 14 take 302 and 303, and 1 takes 125. The estimates (85% and 61%) and the layout do not change.

The saved form also changed two bytes of `ASprite::ASprite(const char*)` (0x364870 and 0x364b28), which the earlier rounds did not record. The cause was the
conversion of `intrusive_ptr` to a member pointer, which PaintModule does not use since attempt 20. With the unit's earlier `operator bool` all 53 selections are exact. That change of the view was compiled
once after attempt 25 and leaves PaintModule as it was.

Inferred from code generation, with no direct proof in the binary: `hasTexture()` and its second comparison, the object `margin`, `GetGlobalColor()`, and the
`extern template` declaration of `setbyproduct_nocheck`.

The patches named below were removed; they are in the history of `nonmatching/rendering/ASpritePaintModule/`.

## Earlier rounds

`ASprite.cpp.patch` applies to `src/game/rendering/ASprite.cpp` (unit
`tu-asprite`, standard flags) as of commit 2915c62, before the constructors from
a name were added. It is attempt 7, described at the end. Attempt 5 had
1868/1868 bytes and non_reloc_diff 171, and every other function of the unit stayed clean.

The instructions agree. What differs is one spill slot (the application pointer
is at sp+28, retail sp+36), which registers hold some operands of the matrix
product, and (in attempt 5 only) when `&texture` is computed for draw2DImage.

Attempts (6, limit reached):

| # | Form | Size | nrd |
|---|---|---|---|
| 1 | early returns, element-wise matrix copy | 1884 | 1220 |
| 2 | nested ifs, implicit matrix copy, separate product function | 1872 | 1187 |
| 3 | `unspecified_bool_type` in intrusive_ptr, `return` after the batch path | 1868 | 1205 |
| 4 | product in `multiplyBy` called by `operator*=`, `rect` and `position2d` constructors with initializer lists | 1864 | 445 |
| 5 | 2D driver read into a local before the destination rectangle | 1868 | 171 |
| 6 | attempt 5 with a named `const intrusive_ptr<ITexture>&` before the destination, and an unused-looking `position2d margin(120, 0)` at the top | 1824 | 1256 |

Findings that hold:

- Matrix elements M[12] to M[15] are never spilled because retail rereads them
  from the matrix. The other elements are loaded in reverse order of first use,
  which is what the compiler does for an implicit copy.
- The order of the matrix spill slots needs the temporary to be two inline
  levels below PaintModule.
- Attempt 6 fixed the tail and the application pointer's slot but changed the
  layout of the bounds path, which accounts for its size. The operand registers
  did not change.

Not tried: attempt 5 with only the named texture reference of attempt 6. That
should fix the tail and leave the slot and the operand registers.

## Round 21 (r21-d20)

Not examined beyond this note. The untried form named above would be a changed form, and the limit is reached. Attempts: 6, unchanged.

Free recheck 2026-12-25 (not counted): ASprite.cpp.patch in today's tu-asprite: 1872/1868, 1186 differing bytes.

## Visit r29-w6, 2026-12-25 (no attempt used, total stays at 6)

Attempt 5 was rebuilt unchanged with dumps, as of commit 2915c62 (1868/1868, 171 differing bytes). The patch no longer applies to the present
`ASprite.cpp` (4 of 11 hunks fail), which now has its own `CMatrix4`, `SColor` and `Renderer` views.

The operand order of the matrix product follows the SSA numbers: GCC puts the lower number first. In the build all elements of the
copied matrix are numbered before the elements of `s_global_transform`, because the product is inlined with its statements
in order. In retail the elements 3, 4, 8, 12 and 14 of the copy have higher numbers than the elements they are multiplied with, and the other elements lower ones.
The two scale products also have lower numbers than elements 4 and 5 of the global transform, and in the build higher ones.
So retail gave out numbers that earlier passes had released, in an order that depends on what stood before the product. A form can only be chosen when the
statements that release these numbers are known. That is not the case, so nothing was compiled.

## Round 30 (r30-w5, 1 attempt, 7 in total)

Attempt 7 is attempt 5 with only the named texture reference of attempt 6
(`const boost::intrusive_ptr<glitch::video::ITexture>& image = texture;` before the destination rectangle, passed to `draw2DImage`). It was compiled
in the unit as of commit 2915c62: 1868 of 1868 bytes. As expected the address of the texture is now computed where retail does it, and everything after
the matrix product is like retail except the slot of the application pointer. 146 instruction lines differ, against 159 for attempt 5.
`ASprite.cpp.patch` now holds attempt 7 and still applies to commit 2915c62 only.

What is left: the slot of the application pointer (sp+28, retail sp+36, which moves two temporaries of the matrix product by 4) and the operand order in the matrix product.
Both are explained above, and no form is known for either.

## Round 32 (2026-12-25, r32-w6): notes read only, no attempt, 7 in total

Nothing was compiled. A possible lead from `docs/matches/CarSounds-UpdateOnEngineSounds-research.md`: there the operand order of a comparison followed the
declaration order of two locals, because that order decides the SSA numbers after the loop header copy. The operand order of the matrix product
also follows SSA numbers. Whether the declaration order of locals reaches it here is not checked.

## Round 33 (2026-12-25, r33-w5): attempts 8 to 13, 13 in total

All forms were compiled in the unit as of commit 2915c62 with the patch applied (attempt 7, rebuilt unchanged: 1868 bytes). The count is the number of
differing lines in a side by side disassembly, without branch targets.

| Attempt | Change to attempt 7 | Size | Differing lines |
|---|---|---|---|
| 7 | none | 1868 | 136 |
| 8 | Irrlicht's `setbyproduct_nocheck(temp, other)` with `const T* m1, *m2`; the copy is a local of `operator*=` under `if (!identity)` | 1876 | 279 |
| 9 | `transform.setScale(vector3d(scaleX, scaleY, 1.0f))` for the three element stores | 1868 | 163 |
| 10 | a second function in the unit that calls `operator*=` (diagnostic only) | **1868** | **100** |
| 11 | attempt 10 with the product of attempt 8 and an early return for the identity | 1868 | 154 |
| 12 | attempt 11, but the second function calls only `setbyproduct_nocheck` | 1832 | 1026 |
| 13 | attempt 12 without `m1` and `m2` | 1832 | 1026 (same as 12) |

**The application pointer's slot is explained.** Attempt 10 gives sp+36 and moves the two temporaries of the product as in retail. In retail
the matrix product is therefore inlined late, after the profile, so it has more than one caller in the original unit. With one caller
GCC inlines it in the early pass. What is left in attempt 10 is only the operand order of the product, apart from one instruction pair at 0x700.

**The operand order comes from reused SSA names, in the scalar replacement after late inlining.** When the callee makes and scalarises the copy itself (attempts 7
to 11), the 16 elements get rising new numbers, all below the numbers of the global transform. When the copy is still a memory object at the late
inlining (attempts 12 and 13), the elements take released numbers. They are numbered in the order 15 11 7 3 14 10 6 2 13 9 5 1 12 8 4 0:

| | elements above the number of their partner |
|---|---|
| retail | 3, 14, 12, 8, 4 |
| attempts 12 and 13 | 3, 14, 5, 1, 12, 8, 4, 0 |

So the first ten elements agree already. Attempts 12 and 13 have other problems (frame 0x104, retail 0xdc: the elements of the global transform are
spilled, and its address and the application pointer exchange their registers), so they are not usable as they are.

The second function of attempts 10 to 13 is a probe, not a claim about the source. Retail's unit has no other function that multiplies matrices, so the
second call must come from an inline function of the matrix class or from a call that is removed later.

Next: a form in which the copy is scalarised after the late inlining and two or three names fewer are released high, for example the two levels
`operator*=` and `multiplyBy` of attempt 7 with a product function that takes the copy by reference. The setter form of attempt 9 is wrong: retail stores elements
0, 10 and 5 through the index operator, as attempt 7 does.

## Round 34 (2026-12-25, r34-w4): attempts 14 to 18, 18 in total, parked

**Retail contains the engine's own matrix product.** The library has out-of-line copies of `glitch::core::detail::CMatrix4Base<float>::multEq` (0x3e0760,
62 bytes) and `setbyproduct_nocheck` (0x3e02d4, 1042 bytes), both in the unit of `CTriangleSelector.cpp`. `multEq` reads: return if the other matrix is the
identity; if this one is the identity, copy the other; otherwise make a copy `temp` of this one and return `setbyproduct_nocheck(temp, other)`.
Earlier attempts did not have the second test. `ASprite.cpp` itself has no second function that multiplies matrices; the symbols of the unit were read again.

All forms were compiled in the present `ASprite.cpp` (the draft was carried over by a three-way merge). Bytes are those outside relocations.

| Attempt | Change | Size | Differing bytes | Result |
|---:|---|---:|---:|---|
| 14 | the engine's `multEq` and `setbyproduct_nocheck`, in the class | 1864 | 504 | the product is inlined early; frame 212, retail 220 |
| 15 | 14 with `setbyproduct_nocheck` defined outside the class without `inline` | 1864 | 504 | identical bytes: GCC inlines the template early all the same |
| 16 | 14 with an `extern template` declaration of `setbyproduct_nocheck`, which makes the inlining late | 1864 | 368 | frame and slots of the copy as in retail; left are the application pointer's slot and the operand order |
| 17 | 16 with the class split into `CMatrix4Base` and `CMatrix4`, as the symbols have it | 1868 | 880 | same operand order as 16; the `bNoScale` arms change places and fp and r9 are exchanged |
| 18 | 16 without the test "this one is the identity" | 1832 | 1154 | the elements of the global transform are spilled, as in attempts 12 and 13 |

`ASpriteForm16.patch` holds attempt 16 and applies to the present source. `ASprite.cpp.patch` is still attempt 7 for commit 2915c62.

What this settles:

- The identity test of `multEq` is what keeps the elements of the global transform out of the frame. Attempts 12 and 13 failed because it was missing.
- The late inlining is confirmed again. `extern template` is inferred; that the engine's copies are weak and come from another unit neither proves nor
  excludes it. The byte count of attempt 16 is higher than that of attempt 5 because the code is shifted by two bytes in places.

**What the operand order still needs.** The elements of the copy take released SSA numbers from the top of the list, in the order 15 11 7 3 14 10 6 2 13 9 5 1 12 8 4 0.
Attempt 16 gives 40, 32, 275, 437, 5, 135, 132, 129, 126, 230, 219, 222, 211, 215, 443, 274. The elements of the global transform have 189, 192, 196, 200 (0 to 3),
249 to 260 (4 to 7), 309 to 320 (8 to 11). Read from retail's operand order, the numbers must be: 15, 11, 7, 6, 2, 13, 9 and 1 low (below about 190),
3 between 249 and 309, 14 between 260 and 320, 12, 8 and 4 between about 192 and 260.

- The numbers 126, 129, 132, 135 are the PHIs of the references in `smaller` and `larger` (the bounds), and 5 and 437 are the clean-up PHIs of
  `GetTexture() == texture`. The first dead code pass after VRP1 releases them. The numbers from 211 to 275 are loads of the product that are made twice.
- Retail fits this list if one more low number is on top (all elements move by one place) and two more low numbers follow 126. That means about two more
  dead PHIs or statements in the part before the matrix, for example two more reference PHIs, and another number in place of 437.

Next step: on top of attempt 16, look for a form of the part before the matrix (clip size, texture comparison, absolute values of the destination size) that has
two more dead reference PHIs with unchanged code. One attempt of this visit is unused, because no single form explains both differences.

## Round 35 (2026-12-25, r35-w3): attempts 19 to 23, 23 in total, parked at 22 bytes

`ASpriteForm23.patch` (attempt 23) replaces `ASpriteForm16.patch` and applies to the present `ASprite.cpp`: **1868 of 1868 bytes, 22 differing bytes outside relocations**. Block order,
registers, stack slots (the application pointer included) and the destination rectangle are exact, and all 117 calls go to the same functions. Only the operand order of
four products of the matrix product differs. Attempt 16 was rebuilt unchanged with all tree dumps first (1864 bytes, 368 differing).

| Attempt | Change | Size | Differing bytes | Result |
|---:|---|---:|---:|---|
| 19 | on 16: the texture test in an inline member that returns `false` for a null pointer and `true` otherwise | 1804 | 1187 | most released numbers fit, but the body gets 39% and the layout changes |
| 20 | 19 with `const position2d<int> margin(120, 0)` in front of `GetInstance()` and `x += margin.X` | **1868** | **26** | the body gets 61%; layout, registers and the application pointer's slot are right |
| 21 | 20 with `y += margin.Y` and the destination from a `position2d` and a `dimension2d`, first corner copied | 1868 | 42 | adding 0 leaves no code; the stores of the destination are in another order |
| 22 | 21 with the destination from a helper, `GetGlobalColor()` for the two reads of the colour, and the identity flag cleared first in the constructor | 1868 | 26 | the copy of the clean-up flag gets 297, as needed |
| 23 | 22 with the `rect(position, dimension)` constructor that builds the first corner from X and Y | 1868 | **22** | destination exact |

**Why attempt 20 works.** The test of a bool gives the body 61% (early return), but the call of `GetInstance()` in the first block lowers that to 39%. The constructor of `margin` ends
that block, so the call no longer counts. The layout of retail allows 50 to 66%. Boost's conversion to a member pointer also gives 62%, but only a test of an integral type is threaded by `vrp1`.
Attempt 6 had the same object at the top with Boost's conversion; that gives 80%, and the layout breaks.
Inferred, with no proof in the binary: the inline texture test, `margin`, `GetGlobalColor()` and the `extern template` declaration. The cleared flag in the constructor is seen in the engine's copies (0x48375c, 0x4f86a4).

**What is left.** The released SSA numbers form a stack; the last one released is used first. In attempt 23 it holds, from the top: 44, 34, 39, 31 (results that
`phiopt1` replaced), 297, 300, 266 (copies that `vrp1` made when it threaded the texture comparison and the texture test), 3 (clean-up flag), 135, 132, 129, 126 (references of the bounds),
123 (texture test), 249, 252, 241, 245 (`ASSERT_EXPR`s of `flags` and the clip size). The texture temporary takes 44, the identity flag of the copied matrix 34, and then the elements follow in the order
15 11 7 3 14 10 6 2 13 9 5 1 12 8 4 0. The global transform has 204, 207, 211, 215 for elements 0 to 3, 264 to 275 for 4 to 7 and 324 to 335 for 8 to 11.

Retail needs element 7 below 207, 14 above 275 and 1 below 204. **If exactly one more low number is on top, all 16 elements fit.** `dce1` releases the four dead addresses `&bounds.left` and so on, and
`phiopt1` uses up exactly four numbers. So one more definition that is dead only after `vrp1`, anywhere behind the bounds, leaves one of these low numbers over. The other ways to the same result are
that the identity flag of the copied matrix comes last (it would have to be accessed before the elements), or that the texture temporary is renamed after the copied matrix (the renaming walks the dominator tree, so this depends on the order of the sons of the `gUseDraw2dOptim` block). Two more are too many, because element 3 must stay above 264.

Checked without a compile: reading the texture pointer of the temporary only once gives two more, not one; two more `ABS_EXPR` conversions in `phiopt1` use up 297 and 300; a statement next to the bool PHI
gives two more. No natural statement that gives exactly one is known.

Next step: find that one definition, on top of attempt 23.

## Round 36 (2026-12-25, r36-w1): attempt 24, 24 in total, parked at 22 bytes

`ASpriteForm23.patch` was rebuilt unchanged with all tree dumps and the inliner's dumps (1868/1868, 22 differing, as noted). It stays the best form.

| Attempt | Change to 23 | Size | Differing bytes | Result |
|---:|---|---:|---:|---|
| 24 | the engine's copy constructor `CMatrix4(const CMatrix4& other) : definitelyIdentityMatrix(false) { *this = other; }` (0x4f86a4) | 1992 | 1190 | worse: the copy is not scalarised |

**Why attempt 24 was tried and why it fails.** If the identity flag of `temp` is accessed before the elements, it takes its number last, and all 16 elements move up by one place, which is what retail
needs. But an implicit `operator=` of a class with tail padding becomes `__builtin_memcpy(&temp, &transform, 65)`. The size is not that of the type (68), so GCC cannot turn it into an
assignment, and `temp` stays in memory. Retail scalarises `temp`, so it uses the implicit copy constructor (`temp = transform`). The 65 bytes in retail's own `multEq` do not contradict this: GCC
expands an aggregate copy of such a class with 65 bytes as well.

Read from the dumps:

- The texture temporary cannot be scalarised early. `~intrusive_ptr<ITexture>` is always refused by the early inliner ("code size would grow by 2 insns", the same for all callers), so its object
  is still in memory at the late SRA and takes one released number.
- The four names that `phiopt1` uses are the addresses `&bounds.left` and so on (29, 32, 37, 42), and its MIN and MAX results give 44, 34, 39 and 31 back.
- `dce1` releases the statements from the last block to the first. So the missing definition may also stand before the bounds, for example in the block that reads the module record. `phiopt1` then uses its
  number, and 42 is left over, which fits element 7. The remark "anywhere behind the bounds" above is too narrow.
- Copies that FRE makes from repeated loads do not count: `copyprop2` removes them before, and their numbers lie deep in the stack. The four addresses and four reference PHIs of the bounds survive because
  only `phiprop` makes them useless.
- The order in which the texture temporary and the matrix copy are renamed is the order of the sons of the `gUseDraw2dOptim` block in the dominator tree. Reading GCC's source from memory (not checked in a dump): that order is reversed when the block is
  merged into its predecessor between `vrp1` and the SRA. A test in front of it that `dce1` or `phiopt1` removes would do that.

Next step: one definition that only `phiprop` or `vrp1` makes useless (a single reference PHI, for example), in any block up to the texture comparison; or a removable test directly
in front of the `gUseDraw2dOptim` test. No natural statement for either is known.
