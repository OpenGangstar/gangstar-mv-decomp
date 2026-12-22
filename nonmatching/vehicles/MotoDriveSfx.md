# Moto::playDriveSfx near miss

- Symbol: `_ZN4Moto12playDriveSfxEj`, retail 0x341a1c, 516 bytes.
- Best form: `MotoDriveSfx.cpp`. Every call, store and constant matches. About 120 normalized lines of difference remain, all from basic-block placement and register choice:
  - The `active` arm of the loop-sound helper.
  - The `isCompletelyGrounded` call.
  - The second wheel test.
- Decoded behaviour: the same as `Boat::playDriveSfx`, with two inline loop-sound updates in front:
  - Skid sound 299 with stop flag +0x390. Active when `m_x264 > 0` and `isCompletelyGrounded()`.
  - Wheelie sound 282 with stop flag +0x391. Active when `m_flags180 & 2`, a wheel's +0x34 flag is set, and `m_x64 == 1`.
  - The helper calls `isSoundPlaying` and clears the stop flag when the sound is not playing.
    - If active and the sound is not playing, it starts the sound with inline `play(id, true, 0, true)`.
    - When the sound is playing and either the helper is inactive or `m_wasAirborne` is set, it stops the sound once with `stop(id, -1, 500)`.
- `isSoundPlaying` must return `int`; a `bool` adds an `eors` normalisation.
- Forms tried for the helper body:
  - Nested if/else.
  - A combined condition.
  - A ternary stop selector.
  - A bool `stop` merge.
  - Early returns.
