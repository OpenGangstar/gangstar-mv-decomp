# SafeDeleteArray<SoundManager::SoundInfo> (nonmatching)

| Symbol | Address | Size | Source |
| --- | --- | --- | --- |
| `_Z15SafeDeleteArrayIN12SoundManager9SoundInfoEEvRPT_` | 0x36f975 | 60 | [SafeDeleteArraySoundInfo.cpp](SafeDeleteArraySoundInfo.cpp) |

Flags: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -fno-ivopts`. Zero match credit.

The vox::DataHandle instantiation of the same template matches. It was the `safe-delete-array`
unit, which needed `-fno-ivopts` and the body `delete[] array; array = 0;`. It now lives
in the `tu-sound-manager` unit (src/game/audio/SoundManager.cpp). There it matches without
`-fno-ivopts`, using the body `if (array) delete[] array; array = 0;`, with the store done
even for null.

For this instantiation, retail keeps the element pointer (`p - 56`) and passes `p + 16` to
`vox::DataHandle::~DataHandle`. Its loop compares the base against the previous element.
Every form tried folds the call argument into `previous - 40` and rotates the loop the
other way, so the size differs.

Attempts: 6. All 6 are used.
1. if-guarded template.
2. Instantiation order swapped.
3. Explicit `~SoundInfo() {}`.
4. `-fno-ivopts`.
5. Template without the if guard.
6. Its own unit with `~SoundInfo() {}` and `-fno-ivopts`.

Hypothesis: SoundInfo has a non-trivial member layout or base that stops the fold, for
example a DataHandle base class or another member with a destructor.
