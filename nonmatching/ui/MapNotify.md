# Menus::Map::Notify research

Inactive source for `_ZN5Menus3Map6NotifyEPK10MenuWidgeti` (0x35a2cd, 216 bytes). No credit.

No WCH counterpart: this is reconstructed from the Miami assembly.

## Build and layout

- Generic GOT mode (`miami_got_generic_v1`).
- Strings at their retail addresses:
  - "Confirm" at 0x5b8f44
  - "OptionVolumes" at 0x5b76b8
  - "InfoAchievements" at 0x5c3980
  - "ServiceMissions" at 0x5c3934
- The function forwards to InGameMenu::Notify, then handles manager widget 1 (the IGMenu) with action 2:
  - Button 0 pushes ServiceMissions and returns false.
  - Button 1 pushes OptionVolumes and returns true.
  - Button 2 pushes InfoAchievements and returns false.
  - Button 3 sets this+112, sets the Confirm dialog message to `state != 4 ? 0x1024 : 0x1025` (state of StoryManager+4 mission), pushes Confirm and returns true.

## Attempts (6)

The message selection matches once written as `!= 4 ? 0x1024 : 0x1025`.

Ours stays 4 bytes larger (220 vs 216). Ours keeps the return value in r3 (`movs r3, #1` early, then `adds r0, r3, #0`) and loads the PIC register after the InGameMenu::Notify call. Retail sets r0 directly in each return block and loads the GOT before the call.

| # | Variant | Result |
|---|---|---|
| 1 | Direct body | 220 bytes, as above |
| 2 | Explicit returns in the switch, flipped ternary | message matches; return-value difference remains |
| 3 | Shared `return true` | no change |
| 4 | Named `handled` | no change |
| 5 | int return | no change |
| 6 | Nested body (kept source) | no change |
