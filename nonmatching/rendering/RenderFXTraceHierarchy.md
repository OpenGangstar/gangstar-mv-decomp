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

## Round 20 diagnosis (r20-layout; the saved form was recompiled unchanged, no new form compiled)

Remaining differences, compared instruction by instruction:
1. the block that tests +173 is out of line in retail (`bmi`, placed after the edit-text log call) and inline in ours;
2. the indent loop ends with `cmp r8, r4; bgt` in retail and with `cmp r4, r8; bne` in ours (this one was not in the note);
3. retail branches to "PLAY" and has "STOP" inline, ours the other way round. All other differences are shifted offsets.

Causes:
1. The explicit `memset` call. The call heuristic sees it in the first block after the `flags & 8` test and gives that path only
   29%, so the +173 test gets 71%. With `char indent[256] = {}` there is no call in the trees (the call is made at expansion),
   the first block after the test holds only the clear and the loop entry test, and both paths get 50%. West Coast Hustle's matched function also uses `= {}`.
2. The named arrays. In a snippet with other types, a loop that copies from a string literal ends with `bgt`, and the same
   loop that copies from a named `static const char[]` ends with `bne`. `= {}`, `memset` and `strcat` make no difference there.
3. `state == 0 ? "PLAY" : "STOP"`. A snippet shows that the operand after the colon is inline and that its literal is
   emitted first. That is also retail's order in .rodata: "STOP" before "PLAY".

The block-order simulator reproduces our real order from the dump. With 50% on the `flags & 8` test (block frequencies 584 and 940) it gives
2 4 6 7 35 37 8 33 11 12 13 14 15 17 19 10 5 3 20 21 23 24 26 27 28 16 18 30 32 25 22 31 36,
which is retail's order for all blocks.

### Proposed form (not compiled)

Same file and flags, delete the seven named strings and use these changes only:

```cpp
    if (depth == 0)
        gameswf::log_msg("Hierarchy:\n");
    // the two guards are unchanged
    char indent[256] = {};
    for (int i = 0; i < depth; ++i)
        memcpy(indent + strlen(indent), "   ", 4);

    // edit text
        gameswf::log_msg("%s edit: '%s' text='%s' @ 0x%x\n", indent, name, text, character);
    // sprite
        gameswf::log_msg("%s sprite: '%s' f=%d %s @ 0x%x\n", indent, name, frame, state == 0 ? "PLAY" : "STOP", character);
    // other
        gameswf::log_msg("%s ch: '%s' @ 0x%x\n", indent, fields.name.c_str(), character);
```

`strcat(indent, "   ")` expands to the same calls and is the likelier original, but `memcpy` stays closest to the measured form.
Prediction: 468 bytes and no difference. It covers all three differences. Confidence about 90%. None of the six attempts used `= {}` or literals,
as far as this note shows. The literals go to .rodata.str1.4, so a promoted form needs the unit's handling of merged strings.
Attempts: 6, unchanged. The user's permission is needed.
