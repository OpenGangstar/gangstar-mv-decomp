# ASprite record loops (r4-misc)

Source: `ASpriteRecordLoops.cpp`, on the class view of
`src/game/rendering/ASprite.cpp` (unit `tu-asprite`). Earlier attempts are in
`ASpriteNearMatches.md` and `asprite-anim-timing-c4/README.md`.

| Function | Retail | Ours | Attempts in total |
| --- | ---: | ---: | ---: |
| `GetAnimDuration(int)` 0x3638d4 | 88 | 92 | 6 |
| `GetAFrame(int, int)` 0x36392c | 114 | 116 | 6 |

The difference is the same in both. Retail hoists the section base and
steps a byte offset, adding the two on every iteration. GCC here steps a
pointer. The prologue and the animation record address match with the kept
integer form (blob plus section, then the index).

Forms tried here: `sectionRecord<T>(data, section, i)`, and the whole address
as integer arithmetic. Both give the pointer induction variable.

Idea (r11-input, not compiled for these two, the limit is reached):
`GetAnimIdx` and `GetFrameIdx` had the same difference and now match. The
record accessor keeps the table pointer in its own variable and returns
`table[index]` as a reference. GCC 4.4 does not treat a value of reference
type as an induction variable, so it steps the byte offset and adds the base
in every iteration. With the cast and the index in one expression, GCC adds
the section offset to the index instead and the base is not hoisted.
