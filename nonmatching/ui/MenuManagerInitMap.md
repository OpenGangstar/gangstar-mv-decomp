# MenuManager::initMap research

Inactive source for `_ZN11MenuManager7initMapEv` (0x3583d1, 400 bytes). No credit.

## Build

- Generic GOT mode.
- The only GOT slot is `Player::s_player`.
- PLT calls: soft-float helpers, `sqrt` and `acosf`.

## Miami behaviour

- MenuManager +4 and +8 take the screen width and height, and +28 (panel) becomes 0.
- +36 = `(float)Map texture width (+36) / 480.0f`.
- Map rotation (+4) is set to 0 and the screen position (+20/+24) to (panel, 0).
- Player position and front come from the Character subobject at Player+4 (vtbl slots 23 and 26). Player vtbl slot 17 returns the vehicle; when there is one, its slot 23/26 results override them.
- The map is positioned on (x, y).
- Angle = `acosf(clamp(dot(front, (0,1,0)) / length(front), -1, 1))`, negated unless `front.X > 0`, and stored in TargetMarker+12.

## Attempts (6)

Kept source (attempt 5): 396 bytes against 400, and non_reloc_diff is 138. The frame (68 bytes) and everything before the angle maths match. The problem is evaluation order:

- Retail computes the dot product first, then length with an immediate `d2f`.
- Declaring dot first makes gcc compute the length first anyway and spill the double: frame 76, 408 bytes.
- Declaring length first gives the right frame, but the order is still inverted.

| # | Variant | Result |
|---|---|---|
| 1 | Default copy | 368 bytes, no temporaries |
| 2 | irr-style user copy constructor / operator= | temporaries appear; 408 bytes |
| 3 | `int height, width;` | — |
| 4 | Single-expression cosine | no change |
| 5 | Length declared first | 396 bytes, frame matches |
| 6 | `squareroot(float)` helper | 408 bytes |
