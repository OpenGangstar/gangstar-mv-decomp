# TargetMarker::draw const research

Symbol `_ZNK12TargetMarker4drawEv`, Miami retail Thumb `0x2bf211`, 848 bytes
(840 code + two literal words). The function reads `ASprite::s_global_transform`
through the GOT, so the default verifier cannot link it. All numbers below come
from `tryunit.py --measure`. They are object-only diagnostics with no credit.

## Flags

```
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
-mtune=xscale -fno-strict-aliasing
```

To reproduce, add a `target-marker-draw` unit with these flags and the
external functions listed under "Externals". Then run
`python <pool>/tools/tryunit.py <worktree> target-marker-draw --measure`.

## Attempts (6 of 6 used)

| # | Change | Object size | Non-reloc diff bytes |
|---|---|---:|---:|
| C1 | Codex: `bool enabled; if (enabled == 1) {...}` | 840 | (Codex measurement, raw only) |
| C2 | Codex proposal: `unsigned char enabled` with `== 1` | 836 | 524 |
| A3 | `bool enabled; if (!enabled) return;` with an unindented body | 848 | 84 |
| A4 | A3 plus `setTranslation` clearing the flag before the M[12..14] stores | 848 | 44 |
| A5 | A4 plus sequential `M[0]..M[15] = 1` identity stores, `int x2; int y2;` declaration order and `setTranslation(translation + Vector3(x, y, 0))` | 848 | **28** (kept) |
| A6 | A5 source without `-fno-strict-aliasing` | 848 | 48 (rejected) |

C2 is rejected. The retail entry is `ldrb; movs #1; eors; uxtb; mov sl,r3;
cmp #0; beq body; b epilogue`. That is GCC's `!bool` lowering (TRUTH_NOT as
XOR 1). The saved zero in `sl` is then reused for the `false` flag stores and
the PaintFrame flags argument. Only the bool early-return form reproduces it.
With an `unsigned char` and `== 1`, GCC emits `cmp r7,#1` and an inline
epilogue.

## Remaining differences (A5)

All 61 calls, the frame, the register allocation, the stack slots, both
PaintFrame argument sets, the three 64-byte identity clears and the three
65-byte global copies match. Two differences remain:

1. **Flag store placement in both halves.** `setTranslation` clears
   `definitelyIdentityMatrix` (`mov r3,sl; mov r2,r9; strb r3,[r5,r2]`).
   Retail does this right after the last `rotateVect` fadd (Z), before the
   `str r0,[sp,#36]` spill and the two `__aeabi_i2f(x)` / `__aeabi_i2f(y)`
   calls. A5 emits it after both i2f calls. In the second half it also comes
   after them, just before the fadd chain. This accounts for all 28 bytes:
   4 shifted rows in each half. The fadds already sink to their M[12..14]
   stores (TER), but the i2f conversions do not.
2. The two literal-pool words (0x3b495c GOT-base offset and 0x1020 GOT slot)
   differ only by relocation/link. They are excluded from the non-reloc count.

The branch to the shared epilogue (`b.n 2bf54a` vs `b.n 33a`) is the same
instruction. Only the displayed target differs.

## Next hypotheses

- The `Vector3(x, y, 0)` conversion must happen after the flag clear in
  program order. Two candidate sources: a Glitch `setTranslation` /
  `operator+` shape that converts later (for example `vector3d<s32>` to
  `vector3d<f32>` inside the setter), or a source that writes M[12..14]
  through a mutating accessor that clears the flag first. One example is
  Irrlicht's `T& operator[](u32)`, which sets `definitelyIdentityMatrix=false`,
  used as `transform[12] = translation.X + x`.
- Strict aliasing is ruled out (A6). The flag store did not move, and the
  matrix-clear scheduling got worse.

## Externals

Thumb: Application::GetInstance 0x282409/20, ASprite::GetFrame 0x363499/16,
GetFModule 0x3634a9/12, GetModule 0x3634b5/16,
CMatrix4<float>::setRotationRadians 0x2bf079/408 (weak),
ASprite::PaintFrame 0x3647c5/94.
PLT: memset 0x27e958 (got 0x673d68), memcpy 0x27ecac (0x673e84),
`__aeabi_i2f` 0x27ed90 (0x673ed0), `__aeabi_fmul` 0x27f18c (0x674024),
`__aeabi_fadd` 0x27efdc (0x673f94).
Data: `_ZN7ASprite18s_global_transformE` .bss 0xaa8a88 (68 bytes) via GOT.
