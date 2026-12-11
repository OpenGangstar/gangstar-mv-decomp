# CarSounds::UnregisterCallbacks

The selected Miami Thumb function is `_ZN9CarSounds19UnregisterCallbacksEv` at `0x36a3dd`. Its 44-byte extent contains 36 bytes of instructions and eight bytes of literals. The retail SHA-256 of that complete extent is `ff28d5c233d2441de1632db3c3274881c376b9b27d30958d4ff607c7bf0798f6`.

The source follows [West Coast Hustle's unregister implementation and callback declaration](https://github.com/OpenGangstar/gangstar-wch-decomp/blob/69988911f45f44aa0abe5305ed57be7161e1d984/src/game/vehicles/CarSounds.cpp#L670). The Miami function constructs a local callback set, assigns it to `CarSounds::s_SoundCallbacks`, then destroys the temporary. The Miami constructor stores five pointers at offsets 0, 4, 8, 12 and 16. The callback signatures follow the WCH declaration and Miami callback symbols. The shared declaration in `src/game/audio/CarSoundCallbacks.h` is partial and the source signatures are inferred.

## Original-address verification

The unit uses GCC 4.4.0 and the registered ARMv5TE Thumb PIC flags. Its private reference object has five original REL entries. At offsets `0x0a`, `0x16` and `0x1c`, the calls resolve to the original Thumb constructor at `0x36a245`, the separately verified assignment at `0x36a289`, and the destructor at `0x36a285`. The pool words at `0x24` and `0x28` resolve the GOT origin and the callbacks slot at `0x6769f0`. The slot's `R_ARM_RELATIVE` entry points to the 20-byte object at `0xaa9454` in the retail writable zero-fill segment.

The dedicated context profile regenerates the fixed-order GOT inputs, then links the original compiler output at the original address. Its gates check all 44 bytes, sole input contribution, three helper calls, the GOT and PLT, dynamic relocations and table pointers, and the exact program headers and complete file-backed LOAD spans. The harness binds the callback object to an absolute symbol without allocating replacement storage. This unit owns the unregister routine only. The helpers and callback storage are external evidence.

The private ordinary link matched all 44 retail bytes. Raw Objdiff reported an unsupported implicit ARM relocation of type 25, so it produced no score. The byte-preserving linked Objdiff views scored 100% on both sides. Those comparisons used the standalone analysis source before the callback declaration moved into a shared header. The production build checks the refactored unit against the same original compiler ELF and verifies the existing assignment through its separate unit.

## Local production verification

The shared-header production source passed the full 155-unit retail record and rebuild. Its entire 1,312-byte original object remains `b90b997ed76b956c21b6d0750ad40379e013f49ba89c68d6f7b65e5d00ad07a2`, and its complete normal ELF remains `09e369fce685db74b0409f224d87155db20ba4d21211027965dd6985a092614f`, identical to the independently reviewed private artifacts. The separate assignment unit preserves its complete 944-byte object at `a173f070c8c4bb1ef1bd44de2e69cd0d85a630355bb4c7f3e59b8cd2328c9b92` and all 22 selected bytes.

Installed replay of this routine, the assignment and the other two cleanup targets passed with retail-file opens forbidden. This function adds 44 game-code bytes; callbacks, helpers and storage add none. See the [cohort checkpoint](../MATCHES.md#callback-and-cleanup-production-checkpoint) for the report and publication gates.
