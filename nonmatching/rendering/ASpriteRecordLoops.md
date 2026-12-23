# ASprite record loops (r4-misc)

Source: `ASpriteRecordLoops.cpp`, on the class view of
`src/game/rendering/ASprite.cpp` (unit `tu-asprite`). Earlier attempts are in
`ASpriteNearMatches.md` and `asprite-anim-timing-c4/README.md`.

| Function | Retail | Ours | Attempts in total |
| --- | ---: | ---: | ---: |
| `GetAnimDuration(int)` 0x3638d4 | 88 | 92 | 6 |
| `GetAFrame(int, int)` 0x36392c | 114 | 116 | 6 |
| `GetAnimIdx(const char*)` 0x3639a0 | 90 | 78 | 4 |
| `GetFrameIdx(const char*)` 0x3639fc | 90 | 78 | 4 |

The difference is the same in all four. Retail hoists the section base and
steps a byte offset, adding the two on every iteration. GCC here steps a
pointer. The prologue and the animation record address match with the kept
integer form (blob plus section, then the index).

Forms tried here: `sectionRecord<T>(data, section, i)`, and the whole address
as integer arithmetic. Both give the pointer induction variable.
