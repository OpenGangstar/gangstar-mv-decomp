# MenuManager, MenuState and OptionGameSettings destructors (nonmatching)

Source: [MenuFrameworkDestructors.cpp](MenuFrameworkDestructors.cpp). It shares its
class model with the matched `src/game/ui/MenuFXDestructors.cpp` (MenuFX D0/D1/D2
are EXACT with this exact gameswf::array model).

| Symbol | Address | Size | Best measure |
| --- | --- | --- | --- |
| `_ZN11MenuManagerD1Ev` / `D2Ev` | 0x35697c / 0x357938 | 92 | 96 B, or 92 B with `-fno-ivopts` (16 bytes differ) |
| `_ZN9MenuStateD1Ev` / `D2Ev` | 0x35cc7c / 0x35c190 | 124 | now EXACT (D0/D1/D2) in `src/game/ui/MenuState.cpp` |
| `_ZN5Menus18OptionGameSettingsD1Ev` / `D2Ev` | 0x35c5ac / 0x35c658 | 152 | now EXACT (D0/D1/D2) in `src/game/ui/MenuState.cpp` |
| `_ZN11MenuManagerD0Ev` | 0x3569d8 | 18 | not measured separately: the tool needs D1 selected or absent |

## MenuManager and MenuState

The inline `gameswf::array` destructor zero-fill loop (taken when `m_size < 0`).
Retail reads `m_buffer` through the array address kept in r0 (`ldr r1, [r0, #0]`).
Our GCC folds the array to `this + offset` (`ldr r1, [r4, #92]`, or a register
offset for +488). MenuFX matches only because its arrays sit at +260/+276, beyond
the immediate range. Tried: `m_buffer[i] = T()`, placement new, and `-fno-ivopts`
(which keeps r0 but breaks the rest of the layout). 3 attempts each.

MenuState is resolved (round 16). GCC propagates the address of the array into the member accesses, but not into a loop
that is deeper than the address computation. If `~array` is inlined by the early inliner, the first propagation pass
runs before loop depths are known, so the loop loses the array pointer. If it is inlined later, the loop keeps it, as
in retail. The early inliner refuses when the code would grow and the offline copy cannot be counted as saved. In
retail that is so because other members, such as `append`, also call `resize`. The unit gets the same effect with
`extern template class array<int>;`, and it needs no `__attribute__((used))` on `MenuFX::State::~State`.
The same declaration, for the element types of MenuManager's arrays, is the next idea for `~MenuManager`; it was not
compiled.

MenuManager also includes the `_ZTV11MenuManager` key-function vtable, because the
destructor is MenuManager's only virtual function.

## OptionGameSettings

Resolved: reading the bound through `static inline int GameSettingCount()` gives retail's
`cmp r4, r8; blt` (misc-2 compare-order recipe). It is EXACT in unit `tu-menu-state`
for D1, D0 and D2. The history below is kept for reference.


Only the loop test differs: retail `cmp r4, r8; blt` against ours `cmp r8, r4; bgt`.
Tried `i < count`, `count > i`, a `char*&` element reference with `const int count`
(all give the same bytes), and rereading through the `ScriptManager*`, which is worse.
4 attempts.
