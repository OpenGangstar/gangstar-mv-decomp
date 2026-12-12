# MissionConditionProtectCar destructors

The three Miami Thumb functions use one ordinary C++ destructor. The original compiler emitted separate D1 and D2 bodies. Both save the receiver, install the derived vptr, call the HUD method through the current HUD pointer, restore the base vptr and return the receiver. D0 calls D1 before operator delete. The return register does not establish a C++ destructor return type.

| Entry | Role | Bytes | Linked Objdiff left / right |
| --- | --- | ---: | --- |
| 0x2e6319 | D1 | 56 | 100% / 100% |
| 0x2e6365 | D2 | 56 | 100% / 100% |
| 0x2e6351 | D0 | 18 | 100% / 100% |

The WCH reference is revision 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/missions/MissionConditionProtectCar.cpp and IMissionCondition.h. Its shared D1/D2 extent uses Application and the HUD pointer at +76. Its deleting destructor inlines cleanup. The WCH analyzer ends at the delete call, but the linked and retail spans retain the epilogue. Miami instead uses the HUD singleton directly. The observed constructor stores support a 12-byte projection containing a vehicle pointer at +4 and the failure cause at +8. Complete layouts, source-level visibility, precise return types and exception metadata remain unresolved. [WCH MIT notice](../../src/game/missions/WCH-LICENSE.txt)

The first GCC 4.4.0 compiler object has SHA-256 66cdf20c0f06b3b747a2c89362b1c908b5e1d4533125e4b18e9aa6394de8670a. Of 130 code bytes, 82 fixed bytes match directly. All 28 raw differences lie in 12 relocation fields. Ordinary linking reproduced all 164 allocated bytes. The linked ELF has SHA-256 947591d8ae92dac3e172ea6f54b1cb995bf1fd5fdbca250ece073db46f0a4f4d.

The original object failed raw Objdiff with unsupported ARM implicit relocation 25, exit 1 and no score. The separate stock reference and linked diagnostic view retained 132 allocated bytes each. The actual linked report has SHA-256 17c2844b685d9224d478b1eb286df253a7800c67a610a47cc2c62aff206d2d8f. Bilateral verification covered 45 Thumb rows and eight literal words per side. The D0 tail of two bytes lies outside the symbol. The 28-byte vtable, its four-byte tail, the base table, helpers, GOT, PLT and all synthetic metadata receive no credit.

The HUD GOT slot at 0x67702c refers to four bytes of NOBITS storage at 0xaa4fe4. The verification harness represents this with a typed absolute binding. It supplies no retail payload or evidence about runtime pointer values. The derived and base vtable slots at 0x67576c and 0x675aa4 point to 0x647498 and 0x647418. Their address points are eight bytes later. The harness checks original ownership, loader bytes and dynamic relocations within the profile. Whole-library or runtime equivalence remains outside this proof.

These original results describe the private compiler object. The production source normalizes one trailing CRLF to LF and has SHA-256 7116006fc94bd4cd2a592da467b231e865d4cae7629678db480051140f718e19. Fresh production compilation, normal linking, retail recording, Objdiff comparison, full rebuild and retail-free replay subsequently reproduced the whole artifacts and all 130 selected bytes. The retained private artifacts remain comparison provenance. See [cohort 191 validation](../MATCHES.md#cohort-191-local-record-and-focused-comparison).
