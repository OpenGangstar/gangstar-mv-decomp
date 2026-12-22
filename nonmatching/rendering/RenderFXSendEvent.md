# RenderFX::SendEvent research (blocked by verifier)

Inactive source for `_ZN8RenderFX9SendEventERNS_5EventE` (0x3b3a71, 172
bytes). GOT mode `miami_got_generic_v1`, using the RECIPE.md flags. No credit.
Adapted from WCH menufx.cpp.

The measure comes out 172 = 172 with non_reloc_diff 0, so every non-relocated
code byte already agrees. The full tryunit still stops with
`generic GOT: relocation outside selected code or not canonical REL`. The
switch emits a 12-entry jump table in `.rodata._ZN8RenderFX9SendEventERNS_5EventE`
whose entries carry R_ARM_REL32 relocations against the function text.
got-tools-v1 does not support relocated local .rodata.

Retail facts: the jump table is at 0x5c7f60 (GOT-0xabc28) and is entry-relative.
The string literals are at 0x5c7444 onDragOut, 0x5c7438 onDragOver,
0x5c8198 onRollOut, 0x5c818c onRollOver, 0x5c7458 onReleaseOutside,
0x5c742c onRelease, 0x5c7450 onPress, 0x5c8180 on_clicked,
0x5c8170 on_focus_out and 0x5c8164 on_focus_in. Miami adds cases 10
(onDragOver) and 11 (onDragOut) to WCH. The listener sits at RenderFX+252
(vtable slot 0), and Event has its type at +8 and its consumed byte at +36.

This file should become EXACT once the verifier accepts jump-table REL32
entries that resolve to the selected function. 1 attempt was used.
