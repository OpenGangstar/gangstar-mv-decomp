# MenuManager::setText(eText, const char*, int*) research

## Update 2026-12-25: matched

`src/game/ui/MenuManager.cpp`, unit `tu-menu-manager`: 0x354e08 (1,132 bytes), linked and exact, 13 attempts in all. The verifier rule
that was missing exists since got-tools-v3.7.19 (`"kind": "global"` parts, see `docs/BUILDING.md`). It differs from the proposal below in
two points: the constants follow the `unit_global` rules and are not listed in `extra_definitions`, and `MenuManager::update` may use
`s_cheatActivationSequence` through its GOT slot. The three constants earn no credit.

The patch below spelled the binding of `gameswf::as_value::set_double` as `_ZN8gameswf...`; the retail name is `_ZN7gameswf8as_value10set_doubleEd`.
The patches and the older source file that the notes name were removed after the match.

## Update 2026-12-25 (r31-w5): retail `.rodata` reproduced, one verifier rule is missing

`MenuManagerSetText-attempt13-ready.patch` replaces the attempt 13 patch. It holds the source and the config rows of `tu-menu-manager`.
The body of the function is unchanged, so this visit used no attempt (13 in total).

Measured at object level, with no credit:

- `setText` and every other selection have no difference outside relocated words.
- The object has one `.rodata` section of 372 bytes, as retail has at 0x5c2ebc. Bytes 92 to 371 (the three GLOBAL constants and the three
  vehicle tables) equal retail. The 23 jump table words address the same offsets of the function as in retail.
- `tryunit` refuses the unit with `generic GOT: .rodata: a named part has the name of a retail global`. The checks after that one have not
  run on this form.

### Why the constants came after the tables

GCC keeps two blocks for the plain `.rodata` section. `hash_section` hashes an unnamed section by its flags, and the first
`switch_to_section` (for the jump table) sets SECTION_DECLARED, so later objects go into a second block. The constants are in one block and
the vehicle tables, placed by the static initializer, in the other. The order in the output is the slot order of the hash table, and it
changes each time the table grows. It therefore depends on the number of data sections in the unit, not on the definition order. Compiled
with 65, 60, 55, 50 and 48 named sections the tables come first, with 46, 45 and 44 the constants come first, with 42 to 37 the tables
come first again. Each `section(".rodata._ZL...")` string array counts.

The patch reaches 44 sections. `getTextWidth`, `showTexts`, `hideTexts`, `hideDialogArrow` and `showDialogArrow` move behind the two
`setText` functions, in reverse address order. GCC then emits their strings before those of `setText`, as retail does. "textWidth", "Texts",
"dialogArrow" and the first 18 text names are plain literals in one `.rodata.str1.4` row from 0x5c3060. The other seven keep their arrays.

### Rule that is needed

A part of a shared plain `.rodata` entry in `jump_tables` with `"kind": "global"`:
`{"offset", "size", "object": "<symbol>", "kind": "global"}`, for a file-scope constant with external linkage. Uncredited.

Accept it only when all of this holds:

- Compiled: a GLOBAL OBJECT with default visibility, exactly that name, offset and size, in the one plain `.rodata` section, and listed in
  `extra_definitions`. No relocation lies in it.
- Retail: `.symtab` and `.dynsym` both hold exactly that name as a GLOBAL OBJECT at section start plus offset, with the same size. The
  one to one check of all objects in the span stays.
- Owner: a GLOBAL symbol has no `.symtab` file group. The proof is its place. The entry must hold a LOCAL part before the constant (a
  jump table of a selected function, whose start is a `$d` of the unit's TU) and a LOCAL object part of the unit's TU after it, and the
  whole span must lie in one `config/tu-data.tsv` run of the TU. The linker places an input section whole, so nothing else can be between.
- The section hash covers the constants, as today.

Retail evidence: `$d` at 0x5c2ebc and the LOCAL objects at 0x5c2f40, 0x5c2f64 and 0x5c2fe8 are in file group 14740 (MenuManager.cpp). The
GLOBAL symbols `s_GlypOptimizerDataCount` (0x5c2f18, 4), `s_WeaponShopDataCount` (0x5c2f1c, 4) and `s_cheatActivationSequence` (0x5c2f20, 32)
fill the 40 bytes between without a gap and are in both symbol tables. The TU run is 0x5c2ebc to 0x5c3688.

It must still refuse: a WEAK or hidden symbol, a constant at the start or end of the section (no LOCAL neighbour on that side), a name that
retail does not have or has at another address or size, a `named` part with a global's name, a LOCAL compiled object under a global's name,
a GOTOFF literal that addresses a global part (under `-fPIC` GCC reaches a GLOBAL object through the GOT), a relocation inside the part,
nonzero gaps, and any credit for these bytes.

## Update 2026-12-25: all bytes match, the verifier refuses the unit (r30-w7, attempt 13)

`MenuManagerSetText-attempt13-exact.patch` (now part of the `-ready` patch; applied to `src/game/ui/MenuManager.cpp`, replaces the attempt 12 patch) compiles to 1132 of 1132
bytes with no difference outside relocated words. All call targets, literals and the 23 entries of the jump table were read back from retail
and agree. The other selected functions of the unit keep their bytes.

The change against attempt 12: `isDialog` is an `int`, not a `bool`, and the condition is `height != 0 || isDialog`. Both operands are then
comparisons, so the front end joins them into one test. The first block keeps the frequency 1357, and `isDialog` has two uses and keeps its
50% branch. A `bool` operand is not a comparison, and the two tests stay apart (attempts 11 and 12).

It is not integrated and has no credit. The unit is built with `-fno-data-sections`, so the jump table of `setText` goes to the plain
`.rodata` section, together with the three `*_vehicle_trans` tables. Retail has 40 bytes of other objects between the two, at 0x5c2f18:
the GLOBAL constants `s_GlypOptimizerDataCount` (14), `s_WeaponShopDataCount` (12) and `s_cheatActivationSequence` (8 ints).
What was tried:

- The three constants defined in the unit: the section has retail's 372 bytes, but the constants come after the tables, and
  `jump_tables` refuses a named part that is a retail global.
- Each vehicle table in its own `.rodata.<symbol>` section: the static initializer then no longer reaches them from one anchor and
  has another size. One shared section for the three is refused, because such a section must hold one object.
- `-fdata-sections`: eleven other functions change (`getInstance`, `setup`, `tearDown` and others), which confirms `-fno-data-sections`.

Next step: a verifier rule for GLOBAL constants inside a shared `.rodata` section, and a source order that places them before the tables.
The strings already have named arrays in the patch. New rows needed: `set_double` 0x3a5811 (34 bytes), 25 string rows from 0x5c309c to
0x5c32d0 (`_y` is at 0x5c30dc), and the jump table at 0x5c2ebc (92 bytes). Attempts: 13 in total, 1 in this round.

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

## Round 29 (r29-w3, 2026-12-25): attempts 7 to 12, 12 in total

The unit `tu-menu-manager` now has the needed classes (`tu_string`, `as_value`, `character`, `setMenuFXText`), so all forms were compiled in
its source with its own flags, no `-fno-tree-pre`. The best source is `MenuManagerSetText-attempt12.patch` (applies to
`src/game/ui/MenuManager.cpp`).

| # | Change | Size | Result |
|---|---|---:|---|
| 7 | Real classes, two flags `wantsHeight` and `isDialog`, null test again inside the first `if` | 1208 | PRE puts a reload in every case |
| 8 | `clip` variable, `default: return false` | 1144 | no reload in the cases, one common reload as in retail |
| 9 | `if (!visible && text) ++; else if (visible && !text) --;` | 1140 | first 0x9a bytes and the null path exact, except one swapped pair |
| 10 | `if (height != 0 \|\| slot == CutsceneDialog)`, `int y` variable | 1132 | all exact except the place of the dialog block |
| 11 | `if (height \|\| isDialog)` | 1136 | second test out of place, two registers exchanged |
| 12 | `const bool needsHeight = wantsHeight \|\| isDialog; if (needsHeight)` (saved) | 1128 | block order right, allocation of three values differs |

Confirmed causes:

- PRE inserted the reload in every case because the `default` edge of the switch went to the join with the value known. With
  `default: return false` no edge has it, so PRE does nothing. `-fno-tree-pre` is not needed and was wrong.
- The reloads after the counter need the `clip` variable: its value is a PHI, so `textClips[slot]` is not available behind the counter.
- Retail's null path stores the text register as `visible`. For this the join must be copied twice, each copy with one predecessor: DOM1
  threads the `--` path and DOM2 the other one. Only the order `!visible && text` first, `visible && !text` second gives this.
- Attempt 10 differs only because `isDialog` has one use before prediction. It is replaced by `slot == 2`, and that comparison gets 28%.
  The simulator gives retail's order with 50% on that branch.
- Attempt 12 has the 50%, but threading leaves the block with `"textHeight"` with frequency 1170 (1357 in attempt 10). The clip pointer then has
  priority 401, below `isDialog` with 460, and loses r7. With 1357 it has 498 and wins.

Next: a condition that keeps the first block at 1357, as the merged comparison of attempt 10 does, while `isDialog` has two uses before prediction.
Attempts: 12 in total, 6 in this round.
