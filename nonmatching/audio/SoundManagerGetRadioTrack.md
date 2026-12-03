# SoundManager::_getRadioTrack

This closed research pass preserves the original source with the highest measured raw score, candidate 2. The archive adds no active verification unit and earns zero code, data, dependency or complete-unit credit.

Miami retail Thumb `_ZN12SoundManager14_getRadioTrackEi` at `0x36eefd` covers 238 bytes with SHA-256 `1d3e59c0129ec31b319c44cced23676b34077ea37a6f786c114fc8f481b007ef`. Live Ghidra at `0x37eefc` covered all 110 instructions and audited all nine direct calls. Two external alignment bytes `c046` follow the selected symbol. The complete independent reference reproduced all selected bytes and its normalized Thumb object has SHA-256 `fda3d09b6332dce7b618e0ebc751b11213fb283ca216f5893e6412bf3f5501c4`. All three reference stages had zero relocations.

## Provenance and ABI

WCH's same-symbol Thumb function at `0x352e61` is recorded as a matched 192-byte function. Source lead `src/game/audio/SoundManager.cpp` line 377 and the field and helper declarations come from commit `69988911f45f44aa0abe5305ed57be7161e1d984`, joined to pinned WCH ELF SHA-256 `b322b642d365a34c48e140234b7ef4efd965d1e81acd2b95d9034e2f4386ea8a`. The [WCH MIT notice](../../src/game/world/WCH-LICENSE.txt) applies to the adapted source. WCH live Ghidra was unavailable.

Miami's constructor initializes the count at byte 580, the allocated four-byte-element array pointer at 584 and the previous-jingle byte at 588. It constructs the embedded radio at 604. The caller stores the returned track in its track field. The signed source remainder uses the two native `__aeabi_idivmod` ARM PLT calls. Five Thumb definitions supply the count reset, Glitch RNG and three selectors. The actual ad selector takes no station argument. The consumed layouts and return ABI are qualified observations, and the complete original class definitions remain unestablished.

## Original probes and measured raw results

| Candidate | Selected bytes | Raw objdiff, both sides | Change |
| --- | ---: | ---: | --- |
| 1 | 228 | 83.3% | Shared receiver before dispatch |
| 2 | 240 | 92.27273% | Receiver computed within each selection arm |
| 3 | 242 | 87.954544% | Guarded shift with explicit in-body next-index lifetime |

All three original objects passed the native binding/relocation validator with nine canonical call relocations and six genuine bindings. None matched exact retail offsets. The second candidate restored the complete 54-byte dispatch. After accounting for relocated calls and the five branch displacements affected by the shift extent, the lone instruction-region residual is the shift loop. Candidate 2 increments the carried index in the preheader and jumps past the duplicate increment on its first pass. Retail precomputes the source offset separately and reaches the increment inside the loop on every iteration. Candidate 3 kept the shortcut, used another count-offset register copy and reversed compare operands with the corresponding signed condition. It added two bytes relative to candidate 2. C2 and C3 retain 605- and 603-byte GCC stderr receipts from internal Cygwin child failures, and both top-level invocations completed successfully. The three-probe pass closed without exact original, linked or production proof.

The byte-identical C2 archive can be compiled from the repository root with GCC 4.4.0 from the configured Android NDK toolchain:

```sh
mkdir -p build
arm-eabi-gcc -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -c nonmatching/audio/SoundManagerGetRadioTrack.cpp -o build/sound-manager-get-radio-track.o
```

The original comparisons used the candidate-specific frozen source paths. Full hashes for all three source, container and selected-byte histories, actual raw reports, command receipts and the separate candidate 3 transformation are recorded in the preservation and database proposal.
