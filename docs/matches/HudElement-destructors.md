# HudElement destructors

| Selected symbol | Mode | Retail symbol value | Bytes |
| --- | --- | --- | ---: |
| _ZN10HudElementD2Ev | Thumb | 0x2ba845 | 48 |
| _ZThn4_N10HudElementD1Ev | ARM | 0x2ba874 | 20 |
| _ZN10HudElementD1Ev | Thumb | 0x2ba889 | 48 |
| _ZThn4_N10HudElementD0Ev | ARM | 0x2bab90 | 20 |
| _ZN10HudElementD0Ev | Thumb | 0x2baba5 | 18 |

D1 and D2 are separate Thumb bodies, differing at their PC-relative GOT literal. Each stores the HudElement touchable address point at object offset 8 and the drawable and updatable interface address points at offsets 4 and 0. D0 calls D1 before scalar delete. Each ARM thunk subtracts 4 from the object pointer and dispatches to its matching odd Thumb entry.

The candidate adapts HudElement.cpp and FrameInterfaces.h at gangstar-wch-decomp commit 69988911f45f44aa0abe5305ed57be7161e1d984. The upstream MIT notice is beside the source. The retained WCH build has a shared 56-byte D1/D2 body and a 68-byte deleting destructor with inlined teardown. WCH Ghidra did not answer the single read-only request. The WCH comparison uses the pinned source, retail and retained artifacts. The Miami Ghidra and ELF audit covered 416 read-only replies and 18 functions. Manager allocation establishes 88 bytes of storage. The declared types, virtual signatures and remaining fields are partial. Treat the verifier as isolated translation-unit evidence. Whole-program declaration compatibility remains outside this proof.

## Ordinary GCC and link evidence

GCC 4.4 used the same 11 ordered ordinary Miami ARM flags as HitWarning. The Job signalled with no live processes and returned zero. The actual 1,208-byte stderr contains two verified recovered Cygwin heap/fork traces. Stdout and the stackdump are empty. The capture’s strict STOPPED receipt remains intact. A pure continuation and independent original audit validate the unchanged 5,460-byte ELF object, including 55 RELs.

The original owns all 12 allocations totaling 452 bytes. The five selected sections contain 154 code bytes and two bytes of D0 padding. The 124-byte strong HudElement vtable sits in a 128-byte section with its six ABI header words and 25 pointer roles. The four weak interface destructor bodies occupy 112 bytes. The two weak interface vtables occupy 56 section bytes, including eight zero tail bytes. The six weak definitions retain their actual COMDAT associations in the compiler input, and stock GNU LD retains their allocated contents at their retail addresses. The normal link verifies all 33 owned table relocations, comprising 29 relative and four named ABS32 pure-virtual relocations, plus the 3,497 GOT/PLT roles and 303 seed import paths. Only the five selected symbol spans are candidates for code credit.

## Objdiff evidence

Objdiff 3.8.1, using unarm 2.1.0, refused implicit relocation 25, R_ARM_BASE_PREL/GOTPC, while loading the original object. Six original REL sites use that kind. The raw attempt emitted no report and both raw scores are null. The stock linked diagnostic selected the five code symbols, preserved the ARM, Thumb and data mapping markers and retained D0’s unscored two-byte tail. The actual report scored every function 100% on both sides and covered 154 bytes in 57 rows per side. The left input was the retail reference and the right input was the linked view. Objcopy emitted six expected empty-LOAD warnings while making that view. The three vtables and weak bodies remain covered by the normal-link evidence.

| Retained artifact | SHA-256 |
| --- | --- |
| Original GCC object | 27bfef04f4f085dcecd347948c782735e85826718af5d4d49c1d7e1a675e9a87 |
| Preserved compiler STOPPED terminal | ca5f3c0f27c3bfeaba60c84a68545a7a7a490dc0271a51ffadff2849063bf104 |
| Pure compiler continuation | ea7f13903cb624edc2a66c00d3a4fed07d8fbdbc1fb89f0237b7ddcf8ded90e0 |
| Independent compiler audit | 8755541497b029e991b6175f46a040115f889f86771475b70c4ba889075e9c7a |
| Ordinary linked ELF | eeec3b61ab055d451d18b263a84922082028044e30e9f41785a9a7a96ade4407 |
| Independent normal-link audit | 68bebf9f615d0118f8fb9647d414988a94b66f52819fadc2f2e5b411b63e61aa |
| Actual linked Objdiff report | ce87919c63469bda8b96792031d57df80f9a604de41aed3481544227ef1f3553 |
| Actual left/right row byte provenance | 44f3e4b4b7e0e42e9e13158e7252f7b7ff20e3de66a0bb4f68790fad9eba41a9 |
| Independent actual Objdiff audit | ea7ae84aafb31a48d1c726eb1f9d4c456e0bb1101c7fa79d6debac99f37db717 |
| Research-only Ghidra comment readback | 40d1e456ccca081c3911c7ffbe5d7dcb312e62acbc5be498ebbbb78071cfd899 |

The dedicated production profile passed its focused gate, the full retail record and rebuild, all 772 regression tests without skips, and the installed retail-free replay. Independent review verified the complete compiler artifacts and all five selected extents. The local production record credits 154 game-code bytes; the vtables, weak companions, alignment tails and context remain uncredited. See the shared [production checkpoint](../MATCHES.md#hud-widget-and-weapon-reuse-checkpoint) for exact gate evidence and the clean-clone and CI publication requirements.
