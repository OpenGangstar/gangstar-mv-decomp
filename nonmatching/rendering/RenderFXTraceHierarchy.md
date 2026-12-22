# RenderFX::TraceHierarchy research

Inactive source for `_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii`
(0x3b15ad, 468 bytes). GOT mode `miami_got_generic_v1`, using the RECIPE.md
flags plus `-fstack-protector`. No credit. Adapted from WCH menufx.cpp.

## Miami facts
- Edit text is type 32, and its text tu_string is at +328.
- The name is at +68, the visible byte at +171 and a second gate byte at +173,
  tested when `flags & 8`. Both are byte tests, not bool, so they are modelled
  as unsigned char.
- Sprite children: the array buffer is at +184 and the size at +188.
- `getCurrentFrame` is vtable +312 and the play state is +152; state 0 prints PLAY.
- When no character is given, the root movie is at `m_root(+60)->+16`.
- Strings are at 0x5c8024 to 0x5c8084.

## Result
The kept version measures 468 = 468 with non_reloc_diff 279. Nearly every
instruction is the same; the differences are block placement:
- retail puts the `flags & 8` / +173 check out of line (`bmi`) and ours inline;
- the PLAY/STOP select has the opposite polarity.
These shifts move every later offset.

## Attempts (6)
1. Bool fields: 480 bytes.
2. **Kept:** unsigned char fields: 468, non_reloc_diff 279.
3. `__builtin_expect(flags & 8, 0)` plus `-fno-ivopts`: 476.
4. Expect only: 476.
5. `-fno-ivopts` only: unchanged from 2.
6. Single combined return condition plus a flipped ternary: 472.
