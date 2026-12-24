# SlideControl::update and VirtualButton::update (nonmatching)

- Symbols:
  - `_ZN12SlideControl6updateEd`: 0x2be0f4, 144 bytes.
  - `_ZN13VirtualButton6updateEd`: 0x2bf9c8, 176 bytes.
- Source: `HudButtonUpdate.cpp`. It is the HudButtonDestructors class view, with named HudElement fields: flags +12, rect +16..+28, held +40.
- Flags: the usual Thumb GOT flags, mode `miami_got_generic_v1`.
- Result: both sizes match. The code matches up to +0x24 (SlideControl has 81 non-relocation bytes different, VirtualButton 111).
  - Only the block layout differs. Retail falls through into the body when `flags & 1` is set (`bpl` to the shared epilogue, which comes after the body). GCC 4.4 falls through to the early return instead (`bmi` to the body).
  - Once the layout matches, all instruction bytes should match, including the order of the fmul operands.
- 7 forms tried:
  - zero-initialising the scale factors before or after `Application::GetInstance()`; after is required and is in the source;
  - each rect operand order, and member-by-member stores;
  - `flags & 1` written as a bitfield, as an early return, and as `!= 0`.
- Next idea: the enabled test may be an inline accessor whose result GCC predicts as true, or `update` may call an inline helper that holds the body.

## Diagnosis, round 21 (2026-12-24, r21-d8): explained

`SlideControl::update` is exact since, with `__builtin_expect(!(flags & 1), 0)` and the scales read through references. `VirtualButton::update`
has the same start. In the saved form the call in the body makes GCC predict the body at 39%. This copy of the note comes from the
legacy-b worker. The complete text is in the round's proposal file `rollout/r21/proposals/0x2bf9c8.md`. No changed form was compiled; the attempt count is unchanged.
