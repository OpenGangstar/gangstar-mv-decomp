# Weapon scene-resource cleanup

The Miami unit selects three Thumb destructor bodies from the combat code.
The compiler emits the complete and base destructors separately. The deleting
destructor calls the complete destructor, then scalar delete.

| ABI name | Entry | Selected bytes | Linked Objdiff rows per side |
| --- | --- | ---: | ---: |
| _ZN6WeaponD1Ev | 0x2c76f1 | 140 | 66 |
| _ZN6WeaponD2Ev | 0x2c7791 | 140 | 66 |
| _ZN6WeaponD0Ev | 0x2c777d | 18 | 7 |

## Source and uncertainty

The [C++ file](../../src/game/combat/WeaponDestructors.cpp) adapts the cleanup
pattern from WCH Weapon.cpp and Weapon.h at commit
69988911f45f44aa0abe5305ed57be7161e1d984 under the
[MIT notice](../../src/game/world/WCH-LICENSE.txt). WCH shares the two
nondeleting bodies and performs cleanup inside its deleting body. Miami uses
separate bodies, a different virtual remove slot and a call to dropAllInOne.

Miami removes three scene nodes, drops the secondary node, then deletes and
clears the pointers at offsets 0x7c, 0x84 and 0x80 in that order. LevelObject
base destruction follows. Constructor, load and allocation sites support the
observed field offsets and 0xa4 total size. The declarations model only this
use. The inherited prefix, unused virtual return types, unrelated field names
and full class hierarchy remain uncertain.

## Evidence and limits

The [context](../../config/android-arm-weapon-destructors-context.json) binds
the original object, both metadata inputs, two seeds, seven Android libraries
through the shared GOT profile, and the full linked image. At the original
addresses the ordinary link resolves six calls, two GOT base literals and two
table references. The GOT cell at 0x676da0 points to 0x6440b8. The table
contains an eight-byte header followed by 53 Thumb pointers. Its D1 and D0
entries are at offsets 20 and 24.

Raw Objdiff rejected implicit ARM relocation 25 and emitted no score. The
linked diagnostic view and stock retail reference measured 100 percent in
both directions for each selection. Each side contains 135 instruction rows
and four literal rows. The two literals at the end of each nondeleting body
are inside the symbol. The D0 alignment halfword lies outside its 18 bytes.

Only the 298 selected code bytes qualify. The 220-byte table, four trailing
table bytes, two D0 alignment bytes, external bindings and all loader and
seed material receive no credit.

Fresh production compilation, normal linking, retail recording, full rebuild
and retail-free replay reproduced the complete products and all 298 selected
bytes. The declaration and metadata uncertainties above remain unchanged. See
[cohort 191 validation](../MATCHES.md#cohort-191-local-record-and-focused-comparison).
