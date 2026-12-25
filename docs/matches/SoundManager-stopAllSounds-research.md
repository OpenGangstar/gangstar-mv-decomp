# SoundManager::stopAllSounds (0x36fb0c, 124 bytes)

## Update 2026-12-25 (r30-w8): matched

The form of round 29 is exact in `tu-sound-manager`, now that `playEx` (0x370558) is matched in the same file. This visit used five attempts
on the arrangement of the copy helper `copyTrivial`; all three functions (`stop`, `stopAllSounds`, `playEx`) depend on it.

The helper must stay out of the early inlining, so it needs five or more calls in the file. The patch of round 29 reached that with the bodies of
`_M_fill_insert`, `_M_insert_overflow` and `_M_fill_insert_aux` of `std::vector<int, GameAllocator<int> >`. The unit rules refuse them: the retail copies
come from CustomSceneNodeAnimator.cpp and ours had other code. The committed form has five calls: `erase`, `eraseFirst` and two in `insertOverflow` of the
sound list, and one in the range `erase` of the integer vector's `resize`. `resize` equals the retail copy (0x2dccec, 38 bytes); it is STLport code, listed in
`foreign_comdats` and not credited. `_M_fill_insert` stays an external function. That `stopAllSounds` had its own `eraseFirst` in the
original source is an assumption; `erase(begin())` gives the same code once the count is reached in another way.

| Form | Result |
| --- | --- |
| no `playEx`, helper with `last - first` written out | `stopAllSounds` 120 of 124 bytes, `stop` 208 of 216 |
| `extern template` for the integer vector, inline members | the three functions exact, but both constructors inline `resize` (1000 of 912 bytes) |
| the same with a noinline `resize` | GCC drops the bodies before inlining; the three functions differ |
| no integer vector bodies, helper with the size written out twice or three times (two forms) | inlined early; the three functions differ |
| `eraseFirst` and the exact `resize` | the whole unit exact |

The history below is from before the match. The candidate files it names were removed (see Git history).

## Round 29 (r29-w8), 2026-12-25: exact code, blocked by the unit rules

[SoundManagerStopAllSounds.patch](SoundManagerStopAllSounds.patch) applies to `src/game/audio/SoundManager.cpp`. Compiled with
the flags of `tu-sound-manager`, both `stopAllSounds` and `SoundManager::stop` (0x36f650, 216 bytes) have the instructions,
registers and branches of retail, by an instruction comparison with calls and literals masked. The linked check
(`tryunit`) was not run, so neither function counts as matched.

Two causes:

1. The mode test is an if chain with an empty arm: `if (mode == 0) {...} else if (mode == 1) {} else if (mode == 2) {...}`. GCC keeps
   the empty compare. The earlier notes said that it would be removed; that is wrong.
2. The copy helper of STLport (`bytes ? memmove(...) + bytes : result`) must not be inlined by the *early* inliner. When it is inlined
   later, it brings the branch probability of its own body, 39% for the memmove, where the call heuristic gives 29%. Its blocks also
   go to the end of the function. That gives retail's loop here and the separate memmove block in `stop`.

The early inliner of GCC 4.4 inlines a function when `callers * growth - size <= 0`. The helper has size 19 and a call to it costs 15, so growth is
4. With up to four calls in the file it is inlined early, and with five or more it is not. The dump of `einline2` says
`Not inlining: code size would grow by 4 insns`. In this file the calls are: one in the vector's `erase`, two in `_M_insert_overflow` of the
looping-sound vector (used only by `playEx`) and three from `vector<int>::resize` (used by the constructors).

| # | Form | stopAllSounds | stop |
| --- | --- | --- | --- |
| a | if chain, size test written inside `erase` | one block out of place | - |
| b | the same with the copy helper | same as a | - |
| c | b with `stop` (saved body) in the file | same as a | 8 bytes, as before |
| d | c with one more call of the helper | same as a | same as c |
| e | c with the full `vector<int>::resize` (four calls) | same as a | same as c |
| f | e with the saved `playEx` (six calls), the patch | exact | exact |

What blocks it: the fifth call needs `playEx` in the unit. An unmatched function may stand in a unit as an open extra, but only when it is
compiled at its retail size, and `playEx` has 672 of 680 bytes. Next steps, either one:

- bring `playEx` to 680 bytes; it does not have to match otherwise. Then list it in `extra_definitions` and `open_extras`;
- or write the helper so that its size is at least 21, for example with `last - first` written out at each use. Then the four calls without `playEx` should be
  enough. This follows from the formula and was not compiled.

Attempts: 6 in this visit, at the limit. Several other functions of the unit differ at object level between the patched and the
current source. Calls to functions that are now defined in the file explain at least part of that; it has to be checked with `tryunit`.

## Earlier research

Source: `SoundManagerStopAllSounds.cpp` (unit `sound-manager-stop-all-sounds`,
GOT generic, removed from config).

obj_size 124 = retail, non_reloc_diff 82. There are two differences:

1. Retail tests `mode` in the order 0, 1, 2. `mode == 1` branches straight
   to the shared `paused = true` tail. A plain switch drops case 1. An if
   chain with `mode == 1 -> paused = true` keeps the compare in that order,
   but the case gets its own block.
2. Mode 2 is an STLport-style `vector::erase(begin())` loop (memmove of
   `[pos+1, finish)`, then `--finish`). Retail lays it out as a do-while
   with one copy of the `pos+1 != finish` test. GCC duplicates that header
   into the back edge. Tried: an explicit do-while, a `copyTrivial` helper
   returning `memmove(...)+n`, and `empty()`, `begin() != end()` or
   `end() != begin()` as the loop condition.

BRIEF suggests trying `-fno-tree-ch` for the loop next.

Round 19 retry: I added `-fno-tree-ch` to the switch and if-chain variants, with
`empty()` written as `!(start != finish)` and as `begin() != end()`. With
`-fno-tree-ch` GCC branches into a test at the bottom of the loop (`b .L15`
to `cmp`). Retail instead checks once, then runs a do-while whose back
edge is `cmp end, begin; bne`. The `mode == 1` compare still gets its own
block. Still a near match.

Round 21 (saved form recompiled unchanged, no new attempt): retail compares the mode with 0, 1 and 2 in a row. GCC tests the
middle value of a three-case switch first, so this is an if chain, or a switch that lost its order. The branch for 1 must still have
been a separate block when the RTL was made. An empty branch is removed before that. No source form was found.

Free recheck 2026-12-25 (not counted), `SoundManager::stopAllSounds` (0x36fb0c): `SoundManagerStopAllSounds.cpp` in today's `tu-sound-manager`: 124/124, 82 differing bytes.
