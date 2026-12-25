# SoundManager::playEx (0x370558, 680 bytes)

## Update 2026-12-25 (r30-w8): matched

All 680 bytes are exact in `tu-sound-manager`. This visit used four attempts (7 to 10), ten in total. What was missing:

1. The gate. The native functions return nothing (as in West Coast Hustle, and `CallStaticVoidMethod` in Miami's own JNI file), so
   `playEx` returns a value only for `return -1;` and the other paths run off the end of the function. Without a merged return value GCC's
   negative-return prediction does not apply, and `if (!gUseSounds || soundsBlocked) return -1;` gives retail's block order. This explains the
   gate that rounds 14 to 29 could not explain.
2. A constructor `LoopingSound(int, int, int)`, so that the values are read before the first store.
3. A `found` flag. The search loop sets it and breaks, the insertion follows under `if (!found)`, and after the store to `SOUND_PITCH` the same flag
   chooses between `nativeSetPitch` and the log with `nativePlaySound`. GCC threads the jumps, which gives retail's two copies of the store.
4. The declaration `extern short SOUND_FILES_PRIORITY[1736];` with its bound (retail's object has 3472 bytes). With `[]` the code had 660 bytes and
   another register assignment; the bound alone brought it to 680 exact bytes.

| Attempt | Form | Size | Differing bytes |
| --- | --- | --- | --- |
| 7 | inline gate predicate, constructor | 660 | 529 |
| 8 | void natives, early `return -1`, constructor, `goto` | 644 | 515 |
| 9 | 8 with the `found` flag | 660 | 515 |
| 10 | 9 with the array bound | 680 | 0 |

The history below is from before the match. The candidate files it names were removed (see Git history).

Symbol: `_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE`. Status: nonmatching after 3 attempts (round 14, got-tools-v3.2, standard Miami GOT flags).

Reconstructed from retail. WCH only forwards to `nativePlaySoundBig`; the Miami version does much more:
- `gUseSounds` / `soundsBlocked` (+573) gate that returns -1.
- `SOUND_FILES_PRIORITY[id] == 0`: record `SOUND_STARTED_TIME[id]`, then call `nativePlaySoundBig(id, 50.0f, loop)`.
- Ids above 1612 use sound banks. `banks[12][2]` at +644 holds each bank's first and last id; `currentBank` is at +640. When the id is outside the current bank, the code unloads the current bank, finds the bank that holds the id, and loads it.
- Looped sounds with `Sound_Lengths[id] > 0` are tracked in an STLport `vector<LoopedSound*>` at +8 that uses the `CustomAlloc(unsigned)`/`CustomFree(p, 0)` allocator. If the sound is already tracked, the code sets `SOUND_PITCH` and calls `nativeSetPitch(id, 0, pitch)`. Otherwise it inserts the sound and logs "Inserting:%d %d %l".
- `SOUND_PITCH[id] = pitch`, log "PLAYEX:%d" via `appDebugLog("SOUNDS-VV", ...)`, then return `nativePlaySound(id, SOUND_FILES_PRIORITY[id], 50.0f, pitch)`.
- The current time is at +20.

Results:
- Attempt 1: 632/680 B.
- Attempt 2 (kept): 672/680 B, 519 non-relocation diffs. The banks must be `int[12][2]`; with a `{first, last}` struct GCC folds the `last` address differently from retail.
- Attempt 3: two separate early returns for the gate. Identical output to attempt 2.

Remaining difference: register allocation. Retail keeps the GOT base in r8, `id` in sl, `loop` in r9 and `this` in r6. GCC uses r4, r6, r7 and r5 for them, which adds live-range copies around the bank loops. The block order also differs: retail places the -1 return after both gate tests. The first difference is at +0xc (the GOT base register). The 8-byte size gap was not located.

## Attempts 4 and 5 (5 of 6 used)

Compiled on their own with the flags of `tu-sound-manager`; nothing was linked.

- Attempt 4: early return for the gate, a `begin()`/`end()` loop, a by-reference maximum in the
  vector growth, and `-finline-limit=72`: 600/680 B, 309 aligned differences
  (insertions and deletions included). With that limit GCC no longer inlines the vector growth, which retail
  has inline. The flag is wrong for this source form.
- Attempt 5: the same vector shape with the normal flags and the nested gate: 672/680 B, 310
  differing. The register assignment is still that of attempt 2: GOT base r4, `this` r5, `id`
  r6 and `loop` r7, against r8, r6, sl and r9 in retail.

## Analysis without a new attempt (still 5 of 6 used)

From the tree dumps of attempt 2, compiled again unchanged:

- The gate is the likely root of the allocation difference. Both conditions jump straight to the -1 of the
  return value, and GCC then gives the first test 96% towards the -1 return. The body starts at
  frequency 244 of 10000, while its loops keep about 730 to 870. Values set at the entry (GOT base, `this`,
  `id`, `loop`) therefore get the low registers. Retail has them in high registers.
- In retail the first test jumps over the second one to the -1 return, and the second test falls into it.
  So the second test must be likely after the first.
- Unrelated small functions with 20 gate forms (inline predicates, nested tests, a result variable, `goto`,
  `switch`, one shared or two separate returns) all put the -1 return after the first test. An inline
  predicate `!a || b` does remove the 96% (both tests become 50%), but not the wrong block order.
- Independent of the gate: retail reads `Sound_Lengths[id]` and the time before the first store into the
  new object. That points to a constructor, `new LoopedSound(id, Sound_Lengths[id], currentTime)`.

No form explains the block order, so the last attempt was not used. A sixth form should combine the
constructor with a gate that gives retail's order.

## Round 21 (r21-d21)

The analysis above was read again without a compile. The gate order is unexplained, so the last attempt was
not used (5 of 6). The names in the exact unit are `LoopingSound`, `looping`, `soundsBlocked` and `musicTracks`.

Free recheck 2026-12-25 (not counted), `SoundManager::playEx` (0x370558): `SoundManagerPlayEx.cpp` in today's `tu-sound-manager`: 672/680, 519 differing bytes.

## Round 29 (r29-w8), no compile, still 5 of 6

The 96% towards the -1 return probably comes from GCC's negative-return prediction. It marks the block that supplies the -1 as
unlikely. Here the -1 comes straight from the second test, so the second test itself is marked as unlikely. If the -1 had a block of its
own, that block would be marked instead, and then the body would follow the second test directly, which is not retail's
order either. Retail's order therefore needs a gate for which neither prediction applies and the second test still prefers the -1.
The forms listed above cover the known ways to write it, so the last attempt stays unused.

Later in the same round the saved body was compiled inside `SoundManager.cpp` with the shared vector helpers, as part of the work on
`stopAllSounds` (`../SoundManagerStopAllSounds.md`): 672 of 680 bytes again. Counted as attempt 6 of 6. Reaching 680 bytes would
be useful even without a match, because `stop` and `stopAllSounds` become exact with this function in the unit.
