# Menus::OptionGameSettings::Notify (0x359998, 724 bytes)

Status: nonmatching after 2 attempts (round 9, ui-1).

`MenusOptionGameSettingsNotify.cpp` builds to 736 bytes against retail's
724, with non_reloc_diff 368. The control flow is reconstructed: arrows page
change, the setting step with wrap-around, story-flag and orientation
values, and saving the preferences on any other press.

Main difference: inside the `widget == arrows` branch, GCC replaces the
arrows pointer with `widget` (r5), so the branch calls GetCurrentPage and
UpdateLocalization through r5. Retail keeps arrows in r8 and reuses r5 for
the setting type. The rest of the register allocation and the 8-byte larger
frame (28 vs 20) follow from this.

Attempt 2 compared through an integer-derived pointer, the WCH arrowsKey
trick. That kept the pointers apart but made the diff worse (748 bytes,
nrd 493).

Facts recovered:

- s_gameSettings entries are 20 bytes: id, type, titleId, title, count.
- selections[] starts at +112. selections[1] is the orientation:
  0 left (0x1037), 1 right (0x1038), 2 automatic (0x1039).
- Event 1 on id 1 calls SetOrientation(selections[1]) and then saves the
  preferences.
