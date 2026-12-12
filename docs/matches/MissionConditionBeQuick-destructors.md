# MissionConditionBeQuick destructors

The proposed Miami match covers three Thumb entries.

| Destructor | Address | Selected bytes |
| --- | --- | ---: |
| Complete object D1 | 0x2e5aad | 56 |
| Base object D2 | 0x2e5ae5 | 56 |
| Deleting D0 | 0x2e5c1d | 18 |

D1 and D2 each contain 42 bytes of destructor code, a two-byte Thumb alignment instruction, and three four-byte literals. They set the derived vtable address point, clear the menu timer through MenuManager using slot 16, and restore the IMissionCondition address point. Fresh read-only Miami Ghidra evidence covers all seven D0 instructions. The ELF identifies one straight-line body that calls D1 and then the defined Thumb scalar delete at 0x281425. The owned vtable at 0x647438 references D0 through its 0x647444 slot. The next two bytes after D0's symbol are the retained Thumb alignment instruction c046.

The source is adapted from Gangstar West Coast Hustle commit 69988911f45f44aa0abe5305ed57be7161e1d984. WCH aliases D1 and D2 at 0x336d85 and uses a 60-byte body with timer slot 15. WCH D0 is a separate 64-byte body at 0x336d45. It inlines the vptr and timer cleanup before a BLX to the ARM PLT entry for scalar delete. The WCH D0 extent matches the pinned reconstructed ordinary ELF and its map. The WCH Ghidra listener was unavailable when checked. Pinned WCH retail, committed source and retained build artifacts establish the historical reference. [WCH MIT notice](../../src/game/missions/WCH-LICENSE.txt)

The C++ declares the observed receiver and ABI roles, including the eight-byte target class size. The complete MenuManager layout, broader mission object model, and unrelated virtual signatures remain outside the evidence. Ghidra's recovered receiver value on return does not establish a C++ source-level destructor return type.

The retained GCC 4.4.0 object has SHA-256 80a55dc29b6acd0f378b5329d9051b449dff7b8f70692aeaaffdc4aafb34929d. The first-object receipt flagged the additional D0 and vtable allocations for ownership review. The continuation accounted for all four allocations and all 17 relocations in that same object. The ordinary link preserved all 164 original allocation bytes. The entire ordinary ELF has SHA-256 480d3a6aee8a02a074e4d2dfb4627c106c84ae89e6382f0fd94d9fa8ae575555. Independent normal verification is recorded by receipt a3963f020486528ec16d9ee4d87554ef1d6deb6120fc84d9892c56fc39bf8031.

Objdiff 3.8.1 rejected the original object with unsupported ARM implicit relocation 25 before emitting a report or any symbol scores. The three-body diagnostic reuses that whole-object result. The separate linked view produced 100.0% on both sides for each destructor, with 53 rows covering all 130 selected bytes on each side. The two physical diagnostic inputs each retain 132 allocated bytes including the two-byte D0 tail. The vtable is outside both diagnostic inputs. The actual bilateral report has SHA-256 5761f977a58add6a8e212f7ae81dc383fe8a557ebc748cc28ea3af8b3b66c8f6. Independent replay of the combined reference, view and report is recorded by receipt 996a30db52283af99c7ea9caa583791edb448182cbc19c39bb811340a33967c4.

The ordinary GOT harness preserves the owner sections, runtime relocations, loader bytes, and typed context recorded by this profile. ABS helpers and 303 seed veneers support the check. The targeted inherited CollisionMesh symbol resolves to SysV bucket 14492 in both pinned retail and the ordinary ELF when indexing .dynsym including its null entry. Complete runtime equivalence remains outside this evidence.

The 28-byte vtable, its four-byte alignment tail, and D0's two-byte tail remain uncredited. The proposed production gate selects 130 code bytes and assigns zero data bytes, dependency bytes, or complete-unit credit.
