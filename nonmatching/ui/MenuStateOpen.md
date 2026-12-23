# MenuState.cpp: functions left out of tu-menu-state

No credit. `MenuStateOpen.cpp` includes the verified `src/game/ui/MenuState.cpp` and adds the
functions that unit cannot hold. Flags: those of `tu-menu-state`. The results below are
object-only diffs with relocation fields ignored.

| Function | Address | Size | Result |
|---|---|---|---|
| `Menus::InfoHelp::GotFocus` | 0x35a928 | 112 | no difference; tool limit |
| `Menus::InfoHelp` C1/C2 | 0x35d344, 0x35d3b8 | 116 each | no difference; tool limit |
| `Menus::ServiceCarRental` C1/C2 | 0x35da24, 0x35da74 | 80 each | no difference; tool limit |
| `Menus::ServiceWeaponShop` C1/C2 | 0x35db7c, 0x35dbd4 | 88 each | no difference; tool limit |
| `MenuState::~MenuState` D1/D2 | 0x35cc7c, 0x35c190 | 124 each | 2 bytes differ; open |

The InfoHelp and Service functions come from worker ui-1 (see `MenuStateInfoHelp.md`).
SetAchievement (0x35a3a4) is in the unit since got-tools v3.7.13.

## Tool limit

The functions need the shared plain `.rodata`:

- Retail puts the AI transition tables (0x5c378c, 240 bytes) before `s_helpCategories` and
  the constructor arrays (0x5c387c, 132 bytes). GCC emits the two blocks in the opposite
  order for every source form tried, so the section cannot be placed at one address.
  `InfoHelp::GotFocus` depends on it only through `s_helpPageCount`: that `.bss` word
  follows the tables' static objects, whose initializer reads the tables.
- A shared `.rodata` `jump_tables` entry accepts only jump tables and switch tables, so
  `Infos::Notify` (selected, jump table at 0x5c3778) could not share a unit with named
  tables. A tool rule for named tables alone would not help, because the block order
  differs as well.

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
