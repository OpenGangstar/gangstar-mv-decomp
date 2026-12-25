# RenderFX::UpdateCursor (nonmatching)

- Symbol: `_ZN8RenderFX12UpdateCursorERNS_6CursorEi`, retail 0x3b403c, 2392 bytes.
- Source: [RenderFXUpdateCursor.cpp](RenderFXUpdateCursor.cpp), a fragment for `src/game/rendering/menufx.cpp`.
- Attempts: 12 (6 in the first visit, 6 on 2026-12-25). Parked. The best form is attempt 10, saved as
  [RenderFXUpdateCursor-attempt10.patch](RenderFXUpdateCursor-attempt10.patch) against today's `menufx.cpp`.
- The fragment is form 6: 2428 bytes, `non_reloc_diff=1822` (`tryunit --measure`). Most of that
  count comes from block placement; the operations and the calls follow retail.

Class changes the fragment needs in menufx.cpp:

- `RenderFX::Cursor` is `{float x, y, rotation; int buttons;}`. Its constructor assigns y, x, rotation, buttons, and
  `Controller` starts with `Cursor last` in place of `Vec3 position; int unknown12`. The `RenderFX` constructors stay
  exact with this.
- `RenderFX::Event` has no union: the payload is a plain struct. With a union GCC never shares the stack slots of
  two events. Without it the frame has the two slots of retail (sp+116 and sp+412). `Event` must stay without a
  constructor, because an empty one breaks `RenderFX::Update`.
- `gameswf::root` has the movie at +16, the mouse point at +72 and the controller index at +80, plus
  `set_mouse` (y first, then x), `screen_to_logical(point&)` and `notify_mouse_state(int, int, int)`.
- `gameswf::character` has `get_topmost_mouse_entity(float, float)` in vtable slot 26 (+104), `set_matrix` and
  `get_world_matrix`; `matrix` has `concatenate_translation`, `set_scale_rotation` and `transform(point*, const point&)`.
- Strings: "pressed" 0x5c81b8, "released" 0x5c81c0, "clicked" 0x5c81b0.

Forms:

| # | Change | Size | non_reloc_diff |
| --- | --- | ---: | ---: |
| 1 | Event built by a constructor, last cursor through a reference | 2360 | 1958 |
| 2 | One function-level event | 2348 | 1880 |
| 3 | No union in Event, focus test split by the `fifth` pointer, press and release tests inverted | 2376 | 1944 |
| 4 | Inline event helper, `!cursor.buttons` first, `animated` set in steps | 2380 | 1918 |
| 5 | `Cursor last` member, `released` set by a branch, context arm first | 2404 | 1853 |
| 6 | Constructor and point store order, `add_ref` through a const pointer, press test inverted back | 2428 | 1822 |

What is settled: the prologue and the copy of the cursor match up to +0x58, the release-outside event comes before the
release event in the source (this gives the retail stack slots), and the hover test keeps its own bool, as retail has
`lsrs; movs #1; eors`.

Open:

- `target` is kept twice (a register and a stack slot), because PRE hoists the cast to `ref_counted*` that the
  constructor and the destructor share. Retail keeps one stack slot.
- The stack slots of x and y are swapped.
- Retail places the pressed arm's `ResetFocus` inline and lets the last arm jump to it; GCC keeps the last arm's copy here.
- Form 3 is the only one that places the roll-over and drag-out events at the end, as retail does.

## Update 2026-12-25 (r29-w3): attempts 7 to 12, parked

The measure below is a listing diff that aligns equal instructions, so it is not comparable with the
`non_reloc_diff` column above. "Differing" counts listing lines, "equal" counts aligned equal instructions.

| # | Change | Size | Differing | Equal |
| --- | --- | ---: | ---: | ---: |
| 7 | One `smart_ptr` built from a pointer ternary, hover test accumulated in one bool | 2408 | 927 | 501 |
| 8 | `character` derives from a real polymorphic `ref_counted`, two constructors in the ternary, split guard, `bool active` in the press arm | 2408 | 1207 | 390 |
| 9 | As 8 with one joined guard, `released = true; if (lastButtons == 0) released = false;` | 2424 | 993 | 459 |
| 10 | Three `const bool` flag expressions, guard in two statements, `float y, x;` | 2412 | 837 | 513 |
| 11 | As 10 with the flags set in one `if (!cursor.buttons)` | 2424 | 905 | 468 |
| 12 | As 11 with an inline `isEnabled()` accessor in the first guard | 2416 | 954 | 486 |

Causes confirmed from the dumps (none is proved by a match):

- **Two copies of `target`.** With a view where `character` does not derive from `ref_counted`, the cast on the
  null edge folds to constant 0 and two copies stay. With a real base class ({vptr, reference count at +4, proxy at
  +8}) GCC keeps the conversion as an address of the base, copy propagation removes the second copy, and `target`
  has one stack slot (sp+16) as in retail. Keep this base class in later forms.
- **Slots of x and y.** Attempts 11 and 12, which declare `float y, x;` and assign x first, have the retail
  slots (x at sp+20, y at sp+24). Attempt 10 has the same declarations but y is still at sp+28.
- **Press arm.** The null test of `hit` must be near 50 percent. `bool active = hit.get() != 0;` followed by
  `if (inputBehavior & 1) active = true;` gives that.

Still different: the block order after the guard, the registers of `this` (r9 in retail) and of the index offset
(fp), and the flags. Retail sets the flags with branches in the buttons-down arm and copies the `inputBehavior & 4`
test into both arms. It places the cold blocks 0x1d0, 0x1d6 and 0x1dc before the buttons-down arm. Attempt 10
computes the flags without branches, so its lower count is not evidence for its flag source.

A simulation of the block reordering pass on the dumps gives nearly the whole retail order when the frequency after
the guard is about 1000 to 1250, the press, move-x and zero-buttons tests lean 71 percent to one side, and the second
copy of the `inputBehavior & 4` test exists before the pass. With all of these tests at 50 percent no frequency
gives that order. The simulation is only a guide.

Next: find source that creates the second `inputBehavior & 4` test before block reordering (for example the
`target` choice written in both arms, or a threaded flag), then check the estimates of the three tests. Do not
compile the forms in the tables again.
