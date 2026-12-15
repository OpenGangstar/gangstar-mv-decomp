# ASprite::GetAFrame(int,int) / GetAnimDuration checkpoint (C4)

- `_ZN7ASprite9GetAFrameEii`, retail 0x36392d, 114 bytes.
- `_ZN7ASprite15GetAnimDurationEi`, retail 0x3638d5, 88 bytes.
- Source: `ASpriteAnimTiming.cpp` (adapted from WCH ASprite.cpp:387 and :409; it
  also contains an early PaintAFrame draft, see ../asprite-paint-aframe-c6).
- Externals: `_ZN11Application11GetInstanceEv` (0x282409).
- Flags: standard Miami Thumb set, GCC 4.4.0.

## Attempts (4 each; stopped after 3 materially different loop forms)

1. Packed 12-byte anim / 9-byte frame structs, `frames[first + i].time`.
2. Aligned anim record with unaligned `short` overlays (`readShort`), frame time
   through `frames + (first + i) * 9 + 2` overlay: prologue and anim-record reads
   now match retail byte-for-byte (GetAFrame first 0x14 bytes).
3. Same as 2 but `((SpriteAnimationFrame*)(frames + idx * 9))->time`.
4. WCH `bytes + (animationFrames + idx * 9)` per iteration: worse (reassociated).

## Remaining diff

Retail's loop induction variable is the byte offset (`idx*9`, `+= 9`) added to a
hoisted `data + animationFrames` base every iteration (`adds r1, r6, r2`); GCC
here strength-reduces to a pointer IV (`adds r3, #9`). GetAFrame compiles to 0x74
instead of 0x72 bytes; GetAnimDuration likewise uses a pointer IV and end pointer
instead of offset IV and end offset.

## Next hypothesis

An `unsigned` offset IV kept as a separate variable (`offset += 9`) indexing
`frames[offset]` as a `const unsigned char*`, or `-fno-ivopts`-like behaviour
from a different loop form (`while` with explicit counter).
