# RenderFX::UpdateCursor (nonmatching)

- Symbol: `_ZN8RenderFX12UpdateCursorERNS_6CursorEi`, retail 0x3b403c, 2392 bytes.
- Source: [RenderFXUpdateCursor.cpp](RenderFXUpdateCursor.cpp), a fragment for `src/game/rendering/menufx.cpp`.
- Attempts: 6 of 6. This source is form 6: 2428 bytes, `non_reloc_diff=1822` (`tryunit --measure`). Most of that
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
