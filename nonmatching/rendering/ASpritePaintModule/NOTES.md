# ASprite::PaintModule(int, int, int, int) const (0x363f34, 1868 B) - nonmatching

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
