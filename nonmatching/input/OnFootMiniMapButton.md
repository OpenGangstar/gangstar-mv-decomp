# OnFootControlHandler::handleMiniMapButton (nonmatching)

| Symbol | Address | Size | Source |
| --- | --- | --- | --- |
| `_ZN20OnFootControlHandler19handleMiniMapButtonEPK15EvVirtualButton` | 0x2c2ca1 | 88 | [OnFootMiniMapButton.cpp](OnFootMiniMapButton.cpp) |

Flags: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`. Zero match credit. The size matches; the bytes differ from +0x14.

Semantics (confirmed from the retail assembly): on a released event (type 2), the
handler checks the character flags at +1109 and +1110. When both are clear it calls
Character vtable slot 41 (+164). It then calls `lowerWeapon(true)`, then
`SoundManager::stopAllSounds(0)`, then `sleep(2)` (PLT 0x27e748, plt_got 0x673cb8), then
`GSInGameMenu::switchFadein(false)`, and finally pushes the GSInGameMenu state.

Difference: block placement only. Retail branches `bne` on the first flag and `beq` on
the second, and moves the slot-41 call (followed by `ldr r0,[r4,#4]; b join`) after the
return. GCC places the call inline after two `bne` tests.

Attempts: 3, all producing the same bytes:
1. `if (!a && !b) holster();`
2. An inline `isWeaponAway()` returning `a || b`.
3. `if (a || b) {} else holster();`

Untried:
- A non-bool flag type.
- The slot-41 call written as a separate inline helper that has its own early return.

Update: matched in `src/game/input/OnFootControlHandler.cpp`. `__builtin_expect(!weaponHolstered, 0)`
on the second flag alone moves the slot-41 call out of line; the same hint on the whole condition
does not.
