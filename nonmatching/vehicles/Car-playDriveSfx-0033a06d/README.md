# Car::playDriveSfx (`_ZN3Car12playDriveSfxEj`, 0x33a06c, 520 B)

Status: nonmatching after 6 attempts (round 8, worker audio). GOT generic mode (got-tools-v2).
Census kinds: PLT and RELATIVE-named (`Player::s_player`).

The semantics are fully decoded. The kept source is the attempt-5 form: 516/520 B, 343 non-reloc diffs.
- The early-out, the GOT `s_player` compare and the sound-299 block line up with retail.
- `__builtin_expect(rolling, 0)` and the `playing` branches make the play/stop blocks out of line, as in retail.

Remaining differences:
- **Registers:** retail keeps `gear` in r6 and the sound-playing result in r5; ours swaps them.
- **Second-sound condition** `(flags & 2) && (pressed[196] || pressed[268]) && driveMode == 1`:
  - Retail falls through from the `pressed[196]` test to the `pressed[268]` test.
  - The false case (`r7 = 0`) is out of line.
  - Retail forms the byte addresses with `adds rX, #0xc4` and `ldrb [rX]`; ours uses `movs` and `ldrb [r3, r2]`.
- **Landing/gear tail:** differs mostly by registers.

Tried:
- `!rolling || wasAirborne` combined form: 572 B.
- Explicit nested `if (rolling) / else if (playing)`: 516 B.
- `&&`-form locals: 524 B.
- Expect hints on rolling/playing: 516 B, 343 diffs. This is the kept source.
- A bool array for the controls: no change.
- Expect on `pressed[196]`: 524 B.
