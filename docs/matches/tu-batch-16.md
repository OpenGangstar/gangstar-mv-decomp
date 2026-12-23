# TU rollout batch 16

The sixteenth batch after [batch 15](tu-batch-15.md). It adds two functions to existing translation
units. The scope, the headers and the verifier are unchanged.

## Functions

| TU | Unit | Functions | Newly verified | Address | Bytes |
|---|---|---|---|---|---|
| Player.cpp | `tu-player` | 127 | thunk of `Player::Update` | `0x32acc4` | 20 |
| SoundManager.cpp | `tu-sound-manager` | 72 | `SoundManager::endCutscene` | `0x36e7a0` | 304 |

`Player::Update` itself is compiled as a declared, uncounted helper (`open_extras`) so that its thunk can
be linked. Its own bytes differ from retail and it is not selected.

`SoundManager::endCutscene` matched with its seventh form, one more than the usual limit. The project owner
allowed that attempt.

## Research

The batch also keeps the latest near matches under [nonmatching](../../nonmatching/README.md).
`Application::PostPostInit` has the retail size, with one pair of neighbouring instructions swapped (4 of
952 bytes). `RenderFX::ForceTexturesToVRAM` has the retail size and differs in the order of instructions in
its first block. `PhysicAttributes::FillPointsFromZone` is still 4 bytes too long. None of them is counted.

## Totals

Both changed units were compiled, linked and compared with retail again. The other 220 units have not changed
since batch 15, where all of them matched. `record` verified 7,600/8,016 game functions,
629,670/915,850 code bytes and 256/67,204 data bytes, with no mismatches. This batch adds 2 functions and
324 code bytes.
