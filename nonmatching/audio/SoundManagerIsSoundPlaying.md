# SoundManager::isSoundPlaying (0x36ee80, 88 B): near match

Source: `SoundManagerIsSoundPlaying.cpp` (unit `sound-manager-is-sound-playing`,
GOT generic, removed from config).

obj_size 88 = retail, non_reloc_diff 56, first diff +0x5. Logic and
block contents are the same. GCC moves `this` to r2 and preloads
`r0 = 0` for the `!gUseSounds` return before the branch. Retail keeps
`this` in r0 (it loads `time` with `ldr r0,[r0,#20]`) and emits a separate
`movs r0,#0; b` block after the native call. Tried: an early return, a
nested `if (gUseSounds)`, a `result` variable, a bool return type, separate
`!= -1` / `<` tests, and `return gUseSounds && helper(...)` with an inline
helper taking `time` by value or by reference. None removes the hoist.

2026-12-23 retry in the `tu-sound-manager` flags (`-fstack-protector`), five
more forms: a nested if with a shared result, a single result variable, native
branch first, an if/else ladder with separate returns (all int) and a bool
return. The four int forms give the same 56 differing bytes as before; the bool
form is 92 bytes.
