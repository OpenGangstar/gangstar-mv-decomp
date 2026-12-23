# appPause (0x372d7c, 148 B) - nonmatching

Source: `AndroidAppPause.cpp`, on the declarations of
`src/game/app/Android_app.cpp` (unit `tu-android-app`, C linkage). Size
148/148 with the same instructions. Only the block of type 2 (the DANGER log)
is in another place: retail puts it straight after the main path, ours puts it
last, after the ResumeCount test and the IGP block.

Attempts (5 in all):

1. `if (type == 1) {...} else if (type == 2)`.
2. `switch (type)`: 156 B, the type 2 block comes first.
3. `if (type != 1) { if (type == 2) ...; return; }`: same bytes as 1.
4. `type == 1 && (count > 1 || ResumeCount > 0)`, then `else if`: same bytes
   as 1.
5. An earlier pool draft with a `switch` and a named tag array.

## Block-order analysis (r19-less; forms 2 and 4 recompiled unchanged)

The type 2 block must reach a frequency of 2000 to be placed in the second round, right after the main path.
In the `else if` forms it has 1504.

With the `switch`, all three edges are 33% and the order of the other blocks is retail's. The type 2 block
(3333) is then kept in line by the triangle rule, because twice its frequency is above that of the branch
around it (71% of 7100 = 5041). With four outgoing edges it would have 2500: 2 * 2500 is below 5041 and 2500 is above 2000,
which gives retail's order for all blocks. The listing has only the compares with 1 and 2, so
a fourth case would have to disappear after the profile pass. No natural source for that was found, and the last
attempt is unused.
