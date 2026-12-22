# Widgets::Language::OnEvent research

Inactive source for `_ZN7Widgets8Language7OnEventERN8RenderFX5EventE` (0x360a89, 344 bytes). No credit.

## Build

- Generic GOT mode (`miami_got_generic_v1`).
- Strings btnOk, btnLeft and btnRight at 0x5c439c, 0x5c4388 and 0x5c4390.

## Miami behaviour

- Eight packs. Left skips 6 to 5 and wraps to 7. Right is `(old + 1) & 7` and skips 6 to 7.
- OK plays sound 96, then reloads the pack only when it differs from StringManager+4.
- `isAsian(selection) || isAsian(selection) != isAsian(current)` toggles the Asian font.
- Preferences is an 8-byte object.

## Attempts (6)

Kept source (attempt 3, with the attempt-6 cast reverted): the same 344 bytes, and only one instruction pair differs. Before the `switchPack` call, retail emits `ldr r1, [r5, #20]` then `adds r0, r4, #0`; ours emits them in the opposite order. This is a scheduling tie.

| # | Variant | Result |
|---|---|---|
| 1 | Direct body | 12-byte Preferences, else-if in the left wrap |
| 2 | Separate `if` wrap, 4-byte Preferences | wrap matches |
| 3 | 8-byte Preferences | frame matches; only the scheduling tie remains |
| 4 | `loadPack` returning bool | no change |
| 5 | Inline `setPack(const int&)` | no change |
| 6 | Unsigned cast on the argument | no change |
