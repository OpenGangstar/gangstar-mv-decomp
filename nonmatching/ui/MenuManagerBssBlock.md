# MenuManager.cpp and its anchored .bss block (0xaa7f3c, 0xaac B): nonmatching

`MenuManagerBssBlock.cpp` is the complete translation unit and can replace
`src/game/ui/MenuManager.cpp`. `MenuManagerBssBlock.unit.json` is the matching
`tu-menu-manager` entry (flags gain `-finline-limit=72`). They are kept here because
the unit cannot be accepted while one function in it differs.

Compiled code against the retail listing, relocated words masked:

| Function | Address | Ours / retail | State | Forms used |
| --- | --- | --- | --- | --- |
| `MenuManager::update` | 0x355724 | 1628 / 1628 | 16 bytes differ | 6 of 6 |
| `SwfTextureLoader` | 0x356828 | 340 / 340 | last null test and a register pair | 2 of 6 |
| `MenuManager::swapTexture` | 0x3564cc | 376 / 376 | equal | 2 |
| static initializer | 0x35631c | 172 / 172 | equal | 2 |
| `MenuManager::freeTexture` | 0x356448 | 132 / 132 | equal | 2 |
| `setMenuFXText(character*, ...)` | 0x354c20 | 92 / 92 | equal | 2 |
| `MenuManager::getInstance` | 0x355edc | 84 / 84 | equal | 1 |

"Equal" is a comparison of the compiled object with the relocated words left out. None
of these has been linked or credited. The compiled `.bss` has every object at its retail
offset. `drawLowMemory`'s three statics are placeholders.

## Why nothing can be selected yet

- `update` is the only function that places `s_cheatActivationZonesReference` between the
  `setMenuFXText` buffer and the `getInstance` guard. Without it the rest of the block moves.
- `SwfTextureLoader` must be in the file, or `freeTexture` and `swapTexture` are emitted
  before the initializer and `s_textures` moves ahead of `vHalf`.
- Declaring the two as `extra_definitions` was tried. tryunit refuses it: "extra-only
  bindings are allowed only on legacy units, not in miami_tu_v1".

`tearDown` (0x356bd8) and `setup` (0x356dd0) use the same block and also wait for it.

## What fixes the block order

An anchored static takes its place when the first function that uses it is emitted.

- Functions that call other units come out in reverse source order, so isChapterTexture,
  formatMenuFXText, setMenuFXText, update and getState stand last in the file, in reverse.
  getState must follow update there: its callee has to be known early, or update is
  emitted late.
- With `-finline-limit=72` the initializer comes after those. Without it the initializer
  comes first.
- A function that receives a duplicated IPA-inlined body comes after the initializer.
  SwfTextureLoader gives `intrusive_ptr`'s inline members enough uses for that.
- `s_textures` must be defined before `s_cheatActivationZonesReference` for the
  initializer's statement order.

"</font>" is merged into the tail of the format string, so both are literals and the
unit declares a `tail_merged` pool.

## update: remaining difference

The touch loop's bound test is `cmp r2, r8; bhi` and retail has `cmp r8, r2; blo`
(+0x166). The registers of the loop preheader (+0x108 to +0x122) also rotate. All other
code is equal. GCC 4.4's dominator pass puts the operand with the lower SSA version
first, so the bound needs a higher version than the incremented index. In form 6 the
bound received the recycled version 1.

- Form 4 (unsigned `count`, tests `count == 0` and `count > 1`) has the retail
  preheader but also the reversed compare.
- Form 5 (`int count`, bound `static_cast<unsigned int>(count)`) has the retail compare,
  because loop-header copying gave the cast a new version. It tests `count` twice after
  the loop (+8 B), because the tests are on `count` and not on the cast.
- Form 6 names the cast after the loop, which removes the second test.

Not tried: `if (count != 0) { i = 0; do { ... } while (++i < static_cast<unsigned int>(count)); }`
with `count == 0` and `count != 1` afterwards. The cast is then created after the
increment, so its version is always the higher one, and the guard and the later test share
`count`. The do-while form fixed the same problem in the cleanup loop (`i < gTempCursorID`).

## SwfTextureLoader: remaining difference

Retail tests `texture` again at +0x60 on every path that reaches the destructor. Ours
skips the test after `push_back`, because the second dominator pass threads those edges.
The byte count of the new storage and the new finish are swapped between r9 and fp.
Boost's member-pointer conversion and loading `finish` before `start` in the destroy loop
fixed the rest.

## Sources of the facts

Every offset, constant, size and symbol name above is from the retail listing and
symbol table. Ghidra's decompilation (read only) was used as a guide to the control flow of
SwfTextureLoader and swapTexture.
