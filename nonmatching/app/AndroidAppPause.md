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
