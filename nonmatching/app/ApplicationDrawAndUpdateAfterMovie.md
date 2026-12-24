# Application::_Draw (0x28d5f8, 1584 bytes) and Application::UpdateAfterMovie (0x28dc28, 736 bytes)

`ApplicationFrame.patch` holds both functions; `ApplicationPostPostInit.md` says how to apply
it and to which source. Object-level result (`tryunit --measure`); the 104 functions selected in the unit besides
the static initializer keep `non_reloc_diff=0`. Nothing was linked and no credit is claimed.

## UpdateAfterMovie: finished, waits for _Draw

736/736 bytes, no difference outside relocations, one form tried. It cannot be selected
without `_Draw`:

- GCC places an object in the file's `.bss` block when the first function that uses it is
  expanded, and unused objects after all functions.
- In retail `_Draw`'s `colors` guard (+0x34) and `colors` (+0x38) come before the frame
  statistics (+0x48) that UpdateAfterMovie uses. `_Draw` must therefore be expanded first.
- A reserved placeholder cannot take the place of `colors`. The unit rules allow no reference
  to a placeholder, so GCC puts it after the frame statistics.
- `_Draw` cannot be an uncredited extra definition. It is four bytes short, and it uses about
  twenty bindings that no selected function uses.

`_GLOBAL__I_` is selected without UpdateAfterMovie: then nothing uses the frame statistics,
and the definition order gives retail's layout.

## _Draw: 1580/1584, six of six attempts used

Do not compile another form without a new allowance. The sixth form is the fourth with the
class views shared with PostPostInit and the real data definitions. It was meant to be the
same source, but its size changed from 1556 to 1580, so it counts as a form.

In the fourth form one real difference was found, the inlined
`gCollisionSegmentHandles.size()`. Retail loads `start.node` before `finish.current` and
keeps the latter in r5; the build does the opposite. The earlier position of two
`adds r3, r5, #0` argument moves probably follows from that use of r5.
`GS3DStuff::IsAllStreamingDone` had the same problem; it is now exact in `src/game/rendering/GS3DStuff.cpp`. The sixth
form (768 differing bytes outside relocations) was not analysed further.

Settled points:
- The body is written twice, once for `GSInterruptLoading::IsLoading` and once for the
  normal case. A single body with later tests was not tried.
- The viewport rectangle is a temporary passed to an inline driver method. As a named local
  the two copies share a stack slot, and passed directly to the virtual call the vtable is
  loaded too early.
- `gDrawTime` adds an `int` holding the elapsed time; without it GCC reassociates the sum.

Forms tried:
1. Named rectangles, unsigned time sum: 1540 bytes.
2. Rectangle temporaries passed straight to the virtual call: 1572 bytes.
3. Inline `setViewport`, copied deque iterators: 1540 bytes.
4. As 3 with STLport's `subtract` and a `bufferSize()` function, plus the two flags: 1556
   bytes.
5. As 4 with the buffer size as an enumerator: 1540 bytes. `size()` is closer in length
   (`subs #4`, `lsls #3` as in retail), but GCC puts `colors` first in `.bss`, which breaks
   `_Update`.
6. As 4 with the shared class views and the real data definitions: 1580 bytes (the patch).

## Diagnosis, round 21 (2026-12-24, r21-d16)

**UpdateAfterMovie.** The present verifier cannot select it alone. Placeholder rows already reserve `colors` and its guard, but
no code may refer to a placeholder, and unreferenced objects come after all functions in `.bss`. The `open_extras` rule (v3.7.17)
lets an unmatched function of the unit be compiled in place, which gives the right order, but the compiled size must be
retail's. `_Draw` therefore has to reach 1584 bytes first; it need not be exact. Nothing was compiled for UpdateAfterMovie (1 attempt).

**_Draw.** The saved sixth form was recompiled unchanged on the present source (without the patch's copy of PostPostInit).
Its body differs in two places only, and both have an explanation from an exact function:

- The viewport table is read twice with separate shifts in retail. A flat array read at `[index * 2]` and `[index * 2 + 1]` does that
  in the exact `PhysicAttributes::AddDynamicCollisionShapes`; an array of structures is merged by the first CSE pass.
- `gCollisionSegmentHandles.size()` has the code of the exact `removeCollisions` (0x2d3a14): an iterator with a user-written copy
  constructor, and `size()` copying `start` first.

The remaining moved instructions stand next to these two places. The full text is in the round 21 proposal for 0x28d5f8.

## Attempt 7 (2026-12-24, r22-x3, the form the user allowed): _Draw is an object match

`ApplicationDraw.patch` applies to `src/game/app/Application.cpp` as it is in this commit. Attempts so far: 7.

- 1584 of 1584 bytes, no difference outside relocations. The 110 functions selected in `tu-application` keep their bytes
  in the same object (the static initializer was not compared).
- All 21 GOT slots hold the address of the symbol that the object names. The `.bss` block has retail's order, with the
  guard of `colors` at +0x34 and `colors` at +0x38. `g_viewportConfig` lies at +0x148 of `.rodata`, retail 0x5b754c.
- 46 of the 47 calls name retail's function. The call at +0x34a does not. The class view declares
  `IVideoDriver::setMaterial` with `const boost::intrusive_ptr<const CMaterialVertexAttributeMap>*` as its last parameter.
  Retail has no such symbol. It calls 0x465db4, whose name needs `const boost::intrusive_ptr<CVertexAttributeMap>*`.

That import is the reason why `_Draw` is not selected. The verifier refuses an import that retail does not have, also in an open
extra, so UpdateAfterMovie cannot use `_Draw` as an open extra either. Correcting the declaration is a changed
form and was not compiled. It needs the user's approval.

After the correction the unit still needs:
- the symbol `_ZN11Application5_DrawEv` at 0x28d5f9;
- `colors` and its guard in the `.bss` row without the `"foreign"` mark;
- `g_viewportConfig` (40 bytes) in the `.rodata` row;
- rows for the format strings: `kFormatHundredths` 0x5b7f7c, `kFormatTwoDigits` 0x5b7f84, `kFormatFiveDigits` 0x5b7f8c,
  `kFormatThreeDigits` 0x5b7f94, `kFormatFourDigits` 0x5b7f9c;
- the bindings that `tools.got_generic suggest` lists.

The patch drops the explicit instantiations of `displayNumberWithHUDSprite`, because `_Draw` instantiates all three.
UpdateAfterMovie can be added at the same time with its saved body.
