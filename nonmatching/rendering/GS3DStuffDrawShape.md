# GS3DStuff::drawShape (0x2933c8, 1080 B), nonmatching

Source: `GS3DStuffDrawShape.cpp`, with the class view in
`GS3DStuffOpenBodiesView.cpp`. Measured inside `tu-gs3dstuff`. 5 attempts.

The kept form is attempt 5: 1088 B, non_reloc_diff 768 (similarity 0.552).
Earlier sizes were 1076 B (attempt 2) and 1088 B (attempts 3 and 4).

Remaining differences:
- retail keeps `shape` in r8, `z` in r7 and temporaries in r5 and r6; ours has
  `shape` in r6;
- the polygon loop in retail adds the rotated value first
  (`fadd(rotated, position)`), y before x, and walks a vertex pointer from
  shape + 0x58.

Attempts missing from the tables have no recorded size.
