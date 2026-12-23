# WantedMeter::draw2d research

Miami Thumb `_ZNK11WantedMeter6draw2dEv` at `0x2bfdad`, 40 bytes. Adapted from WCH
`src/game/missions/WantedMeter.cpp:64` (69988911f45f44aa0abe5305ed57be7161e1d984).
Flags: the usual Thumb set (-O2 -march=armv5te -mthumb -fPIC -ffunction-sections
-fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
-mtune=xscale -fno-strict-aliasing). External calls: WantedLevelManager::getInstance,
AnimObject::Draw.

The only difference from retail is the instruction at +0x22. Retail has `cmp r4, r6`
(0x42b4, counter first) and the candidate has `cmp r6, r4` (0x42a6), each followed by a
signed loop branch. Every other byte matches. Writing the condition as `i < level` or
`level > i` produces the same bytes. This is the same counter/bound orientation problem
as CHudManager::hide (see CHudManagerHide.md). WantedMeter::update in the same Miami file
verifies EXACT (unit hud-wanted-meter).

Attempts: 3 (the third, a guarded do-while like the one that matched CHudManager::hide, gave the same bytes). Next hypothesis: the loop shape (a do-while, a pointer-based iterator) or
the type of the count (for example a short or char field) may control which operand
GCC 4.4 puts first.

## TU-context attempts (2026-12-23, rendering)

Compiled inside the merged WantedMeter.cpp TU (same flags plus `-fno-rtti`, full
HudElement view). Every form below still emits `cmp r6, r4` / `bgt` where retail has
`cmp r4, r6` / `blt`, or diverges further:

| Form | Result |
|---|---|
| `for (int i = 0; i < level; ++i) stars[i]->Draw();` (`const int level`) | same 1-instruction miss |
| `int level` (non-const), braces around the body | same miss |
| `level > i` as the condition | same miss |
| `i++` instead of `++i` | same miss |
| `AnimObject* const* star = stars; ... (*star++)->Draw();` | same miss |
| `AnimObject* const* star = &stars[0]; for (...; ++i, ++star) (*star)->Draw();` | same miss |
| `this->stars[i]`, `const_cast<AnimObject*>(stars[i])` | same miss |
| local `AnimObject* star = stars[i]; star->Draw();` | same miss |
| `unsigned level`, compare `i < (int)level` | same miss |
| `int i;` declared before the flags test | same miss |
| `if (flags & 1) { ... }` wrapping instead of an early return | same miss |
| `while (i < level) stars[i++]->Draw();` | worse (loop shape differs) |
| `for (...; i != level; ...)` | worse |
| re-reading `WantedLevelManager::getInstance()->stars` in the condition | worse (call per iteration) |
| `WantedLevelManager* manager = ...; i < manager->stars` | worse (field reloaded) |

The `_ZThn4_NK11WantedMeter6draw2dEv` thunk is emitted only with this body, so it stays
in the legacy unit hud-wanted-meter-draw2d-thunk while tu-wanted-meter leaves draw2d
undefined.
