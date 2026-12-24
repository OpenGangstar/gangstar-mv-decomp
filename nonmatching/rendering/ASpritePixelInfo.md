# ASprite::GetPixelInfoInFrame: near match (6/6 attempts used)

Retail `_ZN7ASprite19GetPixelInfoInFrameEiiiRiS0_`, Thumb 0x3636b9, 460 bytes,
no calls, one PC literal (0x00ffffff). Zero credit.
Source: `ASpritePixelInfo.cpp` (adapted from WCH ASprite.cpp:572-624). Usual
Thumb flags with `-mtune=xscale -fno-strict-aliasing`.

Size is 460/460; the whole body matches up to +0x19e. The only remaining
difference is the palette-entry address order:

    retail:   lsls r2, r0, #2 ; adds r1, r1, r2 ; ldr r2, [r1, r3]   (data + pixel*4) + paletteOffset
    compiled: adds r3, r2, r3 ; ...                                 (data + paletteOffset) + pixel*4

Attempts: 1 ternary min/max rect (444 bytes, sunk compares); 2 swap-validate
rect (420); 3 WCH Rct<int> with virtual dtor and inline _validate (460,
register allocation differs); 4 WCH-style per-iteration `data` reloads
(differs at +0xec); 5 pixel offset loaded first (same); 6 row folded into the
line pointer, column as index (differs only at +0x19e).

Next (expected to match): compute the colour as
`*(const unsigned int*)((bytes + pixel * 4) + paletteOffset)` — the same
"element first, section offset second" order verified for ASprite records.

## Round 21 (worker r21-d11)

The front end folds `(p + a)[i]` to `p + (a + b)`. The proposal (rollout/r21/proposals/0x3636b8.md, not compiled)
keeps the first sum in its own variable. Attempts so far: 8. Two snippet bodies that repeat the palette read are
counted, so this is over the limit of 6.

## Object match (worker r21-x3, 2026-12-24; attempts so far: 9)

The user approved one more form, the text of `rollout/r21/ask-1/0x3636b8.md`. It was compiled once, inside
`src/game/rendering/ASprite.cpp` with the flags of unit `tu-asprite`: `ASpritePixelInfo-attempt9.patch`.

- The object's function is 460 of 460 bytes and equal to retail. It has no relocation. The palette address is now built
  as `(data + pixel * 4) + paletteOffset`.
- It is not selected, because the unit does not link. The rectangle class of this text is `struct Rct` in the anonymous
  namespace, with a virtual destructor. GCC emits its local vtable (16 bytes), D1 (24) and D0 (32), although nothing
  refers to them. Retail has no such local symbols, and the verifier stops with
  `object allocates undeclared section .text._ZN12_GLOBAL__N_13RctD1Ev`.
- Retail has the class as the template `Rct<int>`: `_ZTV3RctIiE` 0x6473f8, `_ZN3RctIiED1Ev` 0x2e4d7c and
  `_ZN3RctIiED0Ev` 0x2e572c, all WEAK and kept from Mission.cpp. With the template at global scope, the three copies
  would fit `foreign_comdats`, which accepts an unreferenced vtable.
- That is a change of a helper declaration after an object file exists, so it is a new form (attempt 10) and needs the
  user's permission. The function body would stay the same. It was not compiled.

## Object match, refused by the verifier (worker r22-x7, 2026-12-24; attempts so far: 10)

The user approved one more form: the body of attempt 9 with the global template `Rct<int>` instead of the
anonymous-namespace `Rct`. It was compiled once, in `tu-asprite`: `ASpritePixelInfo-attempt10.patch`.

- The object's function is again 460 of 460 bytes and equal to retail, without relocations.
- `_ZTV3RctIiE` (16 bytes), D1 (24) and D0 (32) are now WEAK COMDATs. With the three names in `extra_definitions` and
  `foreign_comdats`, tryunit stops with `_ZN3RctIiED0Ev: a foreign COMDAT is not referenced by a selected function or
  COMDAT referrer of the unit`.
- Cause: `check_foreign_comdats` accepts an unreferenced vtable only if nothing at all refers to it. Here D1 and D0 store
  the vtable pointer, and the vtable points to D1 and D0. The three refer only to each other, so the vtable does not
  count as unreferenced and nothing reaches the group. The prediction in the section above was wrong on this point.
- No config entry was found that accepts such a closed group. The rule in `tools/got_generic.py` would have to treat a
  vtable as unreferenced when only its own accepted destructors refer to it. The bytes of all three would still have to
  equal the retail copies from Mission.cpp. The tools were not changed.

If the verifier accepts this group, the patch can be applied as it is; the function needs no new form.
