# MenuState.cpp: functions left out of tu-menu-state

No credit. `MenuStateOpen.cpp` includes the verified `src/game/ui/MenuState.cpp` and adds the
functions that unit cannot hold. Flags: those of `tu-menu-state`. The results below are
object-only diffs with relocation fields ignored.

| Function | Address | Size | Result |
|---|---|---|---|
| `Menus::ServiceCarRental` C1/C2 | 0x35da24, 0x35da74 | 80 each | no difference; `.rodata` block order |
| `Menus::ServiceWeaponShop` C1/C2 | 0x35db7c, 0x35dbd4 | 88 each | no difference; `.rodata` block order |
| `MenuState::~MenuState` D1/D2 | 0x35cc7c, 0x35c190 | 124 each | 2 bytes differ; open |

The Service functions come from worker ui-1 (see `MenuStateInfoHelp.md`). SetAchievement (0x35a3a4)
is in the unit since got-tools v3.7.13. `InfoHelp::GotFocus`, `InfoHelp` C1/C2 and the 68-byte static
initializer are in it since v3.7.15, and `MenuStateOpen.cpp` no longer holds them. It was not compiled
again after that cut.

## The Service constructors

They copy their id arrays (`C.2098` at 0x5c38dc, `C.2061` at 0x5c38ec) through the section anchor of
`s_helpCategories` (0x5c387c), at +96 and +112. Retail therefore has the three objects in one anchor
block and the AI transition tables (0x5c378c, 240 bytes) in an earlier one. The tools now accept named
and `C.N` parts in the shared `.rodata`, so the block order is the only obstacle:

- All tables plain: one block, so the anchor and the offsets differ (diff 32).
- The transition tables in `section(".rodata")`: two blocks, but GCC emits them after the plain one.
- `s_helpCategories` in its own default-named section, as in the unit now: the id arrays stay in the
  block of the transition tables.
- The transition tables in `.rodata.ai_transitions`: exact code, but that name is a stand-in and the
  section cannot share one address range with the rest of `.rodata`.

The old unit `menu-state-info-help` (got-tools v3.4) was exact only through the last form: its transition
tables were in `section(".rodata.ai_transitions")`, a stand-in name that `miami_tu_v1` refuses.

Retail's order in the file's `.rodata` is: jump table of `Infos::Notify` (0x5c3778, 20 bytes),
`civ_vehicle_trans`, `cop_vehicle_trans`, `scripted_vehicle_trans` (0x5c378c, 240), `s_helpCategories`
(0x5c387c, 96), `C.2098` (16), `C.2061` (20). No definition order can give the code: GCC keeps one
anchor block per section and puts anchors at multiples of 128 bytes from its start. An anchor at
`s_helpCategories`, 240 bytes after the tables, needs a second block, so a second section. The order of
the definitions only moves objects inside one block, and an extra definition does not add a block either.

A precompiled header was checked as the origin of the second block (2026-12-24), with an unrelated
snippet: one constant table in a header, one in the source, with and without an initializer in the
header. GCC 4.4.0 wrote one block with and without the `.gch`. The tools refuse `.gch` inputs anyway.

The constructors have used up their attempts. A new idea has to give two anchor blocks in retail's
order without a section attribute.

## MenuState::~MenuState

The one differing instruction is in the inlined `gameswf::array<int>` destructor. Retail
reloads `elements` through the array's `this` (`ldr r1, [r0, #0]`); GCC here uses the state
pointer (`ldr r1, [r4, #92]`). To reproduce it, remove `__attribute__((used))` from
`MenuFX::State::~State` in the included source; with the attribute the base destructor is not
inlined and the size is 76.

The `if (this)` test in `weak_proxy::dropRef` (the null test of `delete this`) settled the
block layout of this function, of `MenuFX::State::~State` and of the `weak_ptr` assignment.

Array forms tried, all with the same 2-byte difference: `operator[]` in the construction loop,
a `clear()` wrapper, a `construct(i)` helper, a reference to the pointer, and a separate
`reserve(0)` with a fourth field (which also breaks other functions).

## Attempt count: 9 (limit 6)

~MenuState (0x35c190 and 0x35cc7c): three forms are in MenuFrameworkDestructors.md; the current
form and five array forms are above, all with the same 2-byte difference. The deleting
destructor 0x35ccf8 follows 0x35cc7c. Untried idea: read `elements` through an opaque array
pointer.
