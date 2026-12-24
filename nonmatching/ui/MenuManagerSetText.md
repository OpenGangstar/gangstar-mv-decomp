# MenuManager::setText(eText, const char*, int*) research

Symbol `_ZN11MenuManager7setTextENS_5eTextEPKcPi`, Miami retail Thumb
`0x354e09`, 1,132 bytes. The function uses GOT/PC-relative literals and a
stack guard, so it was measured only with `tryunit.py --measure`. These are
object-only diagnostics with no credit.

## Flags

```
-O2 -march=armv5te -mthumb -fpic -ffunction-sections -fdata-sections
-fno-rtti -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
-mtune=xscale -fno-strict-aliasing -fstack-protector -fno-short-enums
-fno-tree-pre
```

Externals (Thumb): setMenuFXText 0x354c21/92, tu_string(const char*)
0x354ca5/76, as_value::to_number 0x3a5be9/184, set_double 0x3a5811/34,
drop_refs 0x3a55e9/116, RenderFX::Find 0x3b1871/70, free_internal 0x377865/8.
PLT: `__aeabi_d2iz` 0x27ee44 (got 0x673f0c), `__aeabi_i2d` 0x27f150 (got
0x674010, sha256 38669b83...c7de), `__stack_chk_fail` 0x27e850 (got 0x673d10).

## Attempts (6 of 6 used)

| # | Change | Size | Non-reloc diff bytes |
|---|---|---:|---:|
| C1 | Codex source, flags without `-fno-tree-pre` | 1176 | (Codex: 1053 raw common) |
| C2 | C1 plus `-fno-tree-pre` | 1120 | 742 |
| A3 | C2 plus `characters[slot]` reloads for the `--` visibility test and the visibility store | 1120 | 469 |
| A4 | A3 plus WCH `shown`/`const bool visible` locals and `if (!visible) return true` | 1124 | 807 (rejected) |
| A5 | A3 with a nested visibility-first counter update `if (!vis) { if (text) ++; } else if (!text) --;` | 1140 | 803 |
| A6 | A5 with the arms swapped: `if (vis) { if (!text) --; } else if (text) ++;` (kept) | 1140 | 597 |

**C2 is accepted for its target.** With `-fno-tree-pre`, the 22 per-case
`mov sl, r0` lookup-result copies and the `+52 mov sl, r3` copy disappear.
Every case now stores the Find result and branches to a common
`characters[slot]` reload and null recheck, as retail does. Slot 21 falls
through and slot 2 is lazy. PRE had kept the lookup result live across the
switch join.

A6 is kept even though A3 has fewer non-relocation bytes. A6 reproduces the
retail register roles (r7 = slot, r6 = text, r9 = outHeight, sl = slot+94,
r8 = guard slot). It also reproduces the retail visibility branch layout:
`cmp vis; beq inline; b out-of-line` with the `--` arm out of line. A3's
lower byte count reflects register renaming only. Its control flow tests text
before visibility, which retail never does. To rebuild A3 from the kept file,
use the C1 `!character->visible && text` / `else if (characters[slot]->visible && !text)`
form with the same reloads.

## Remaining differences (A6, structural)

1. **slot == 2 flag and receiver allocation.** Retail spills `slot == 2` to
   `[sp,#12]` and keeps the textHeight receiver `characters[slot]` in r7.
   A6 keeps `slot == 2` in r7 and spills the receiver to `[sp,#16]`. This
   shifts the tu_string key address slot from `[sp,#16]` to `[sp,#12]`.
2. **Null-text path.** Retail stores the known-zero text register directly
   (`strb r6,[r3,r2]`) and shares the `texts[slot]` store. A6 recomputes
   `text != 0` (`subs/sbcs`) on that path.
3. **Height/dialog block layout and cleanup.** Retail places the slot-2
   adjust/set_double/setMember block inline after the height store. It has a
   single `drop_refs; movs r0,#1` join at +0x140. A6 moves the dialog block
   out of line and duplicates `drop_refs; movs r0,#1; b epilogue` at two
   sites. This is the remaining "cleanup splitting".
4. The size is +8 (1140 vs 1132). The literal pool is shifted correspondingly.

## Next hypotheses

- Structure the tail so that `outHeight != 0` and `slot == 2` are computed
  once before the `if (outHeight || slot == CutsceneDialog)` test into named
  locals, with the dialog block nested so that its fall-through is the
  height path. Retail computes both (`subs/sbcs`, `negs/adcs`) before the
  test.
- Try an explicit single exit: `bool result = true; ... return result;`.
  Another option is to keep the main `as_value` in an enclosing scope with
  the getMember block inside `if`. Either could merge the two drop_refs
  sites the way retail does.
- Do not drop `-fno-tree-pre`. It is the only change that removed the
  per-case result copies.

Free recheck 2026-12-25 (not counted), `MenuManager::setText` (0x354e08): `MenuManagerSetText.cpp` in today's `tu-menu-manager`: 1192/1132, 809 differing bytes.
