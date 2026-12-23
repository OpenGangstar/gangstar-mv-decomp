# SoundManager::playEx (0x370558, 680 B)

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
