# MenuState.cpp: functions left out of tu-menu-state

No credit. `MenuStateOpen.cpp` includes the verified `src/game/ui/MenuState.cpp` and adds the
functions that unit cannot hold. Flags: those of `tu-menu-state`. The results below are
object-only diffs with relocation fields ignored.

| Function | Address | Size | Result |
|---|---|---|---|
| `Menus::Achievement::SetAchievement` | 0x35a3a4 | 180 | no difference (needs `-fstack-protector`); tool limit 1 |
| `Menus::InfoHelp::GotFocus` | 0x35a928 | 112 | no difference; tool limit 2 |
| `Menus::InfoHelp` C1/C2 | 0x35d344, 0x35d3b8 | 116 each | no difference; tool limit 2 |
| `Menus::ServiceCarRental` C1/C2 | 0x35da24, 0x35da74 | 80 each | no difference; tool limit 2 |
| `Menus::ServiceWeaponShop` C1/C2 | 0x35db7c, 0x35dbd4 | 88 each | no difference; tool limit 2 |
| `MenuState::~MenuState` D1/D2 | 0x35cc7c, 0x35c190 | 124 each | 2 bytes differ; open |

SetAchievement comes from worker legacy-b, the InfoHelp and Service functions from ui-1
(see `MenuStateInfoHelp.md`).

## Tool limits (got-tools v3.7.8)

1. SetAchievement's `"%d"` was suffix-merged by the retail linker into another file's
   `"ReinitDriver:%d %d"` (0x5d9ed8), while this file's own `"%d%d"` (0x5c3994) also ends in
   `"%d"`. A `merged_foreign` `suffix` string is refused when the unit's own `.rodata` holds
   the text at any position.
2. The other functions need the shared plain `.rodata`:
   - Retail puts the AI transition tables (0x5c378c, 240 bytes) before `s_helpCategories` and
     the constructor arrays (0x5c387c, 132 bytes). GCC emits the two blocks in the opposite
     order for every source form tried, so the section cannot be placed at one address.
     `InfoHelp::GotFocus` depends on it only through `s_helpPageCount`: that `.bss` word
     follows the tables' static objects, whose initializer reads the tables.
   - A shared `.rodata` `jump_tables` entry accepts only jump tables and switch tables, so
     `Infos::Notify` (selected, jump table at 0x5c3778) could not share a unit with named
     tables.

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
