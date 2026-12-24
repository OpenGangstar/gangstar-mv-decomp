# ASprite research candidates

These ordinary C++ candidates remain outside active verification and earn
zero matching credit. Full ABI context, exact differences and source
provenance are recorded in the linked research notes.

| Source | Retail symbol and Thumb value | Retained size / retail size | Evidence |
| --- | --- | --- | --- |
| `ASpriteDuration.cpp` | `_ZN7ASprite15GetAnimDurationEi`, `0x3638d5` | 94 / 88 | [Duration](../../docs/matches/ASprite-GetAnimDuration-near-match.md) |
| `ASpriteAFrame.cpp` | `_ZN7ASprite9GetAFrameEii`, `0x36392d` | 116 / 114 | [Frame selection](../../docs/matches/ASprite-get-animation-frame.md) |
| `ASpritePaintAFrame.cpp` | `_ZNK7ASprite11PaintAFrameEiiiii`, `0x364825` | 76 / 76, linked bytes differ | [Painting](../../docs/matches/ASprite-PaintAFrame-research.md) |

Reproduce the preserved objects from the repository root with GCC 4.4.0:

```sh
flags="-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables"
arm-eabi-gcc $flags -c nonmatching/rendering/ASpriteDuration.cpp -o build/asprite-duration-research.o
arm-eabi-gcc $flags -mtune=xscale -c nonmatching/rendering/ASpriteAFrame.cpp -o build/asprite-aframe-research.o
arm-eabi-gcc $flags -mtune=xscale -fno-tree-ter -c nonmatching/rendering/ASpritePaintAFrame.cpp -o build/asprite-paint-aframe-research.o
arm-eabi-objdump -dr build/asprite-duration-research.o
arm-eabi-objdump -dr build/asprite-aframe-research.o
arm-eabi-objdump -dr build/asprite-paint-aframe-research.o
```

The cross-game database stores the retained source hashes, flags, pinned
external-function metadata and comparison status. Duration and frame
selection fail the size gate before linking. Painting passes the extent
and call-relocation checks but fails full linked-byte equality at `+0x8`.
Their diagnostic similarity scores never count toward game progress.

`GetAnimDuration` and `GetAFrame(int, int)` are matched since 2026-12-24 and `PaintAFrame` since 2026-12-25 in
`src/game/rendering/ASprite.cpp` (unit `tu-asprite`). Their three sources stay here only because the cross-game database records their hashes.
