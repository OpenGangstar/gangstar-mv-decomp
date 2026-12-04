# Path::Load research

Miami's `Path::Load(Structs::Path const&, glitch::collada::CColladaFactory*)`
is the 124-byte Thumb function at `0x327455` in the Android retail
`libGangster2.so`. Its selected span begins at `0x327454` and has
SHA-256 `fcc398d3a540abd7934ada6c69b4e6ae7e4e8295f1017909198efccee242b734`.
The retail image has SHA-256
`ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21`.
The private original-address link verifies the complete 124-byte retail span.
This research carries zero match credit.

The source adapts the matched WCH `Path::Load` at Thumb address
`0x300bc5`, 200 bytes, from
`src/game/world/Path.cpp` at WCH commit
`69988911f45f44aa0abe5305ed57be7161e1d984`. The adaptation retains the
top-tested signed triple loop and uses Miami's serialized layout and
calling behavior. The WCH MIT notice is retained at
`src/game/world/WCH-LICENSE.txt`. The partial Irrlicht 1.4.2
`vector3d` interface carries its origin and altered-source notice.

The observed Miami caller supplies the factory parameter in r2. The
method ignores it and passes a null factory to `LevelObject::Load`.
The serialized record holds the signed count at +64 and an array
pointer at +68. Each iteration reads that pointer, converts components
in Y/Z/X order, and passes the nontrivial by-value vector through an
invisible pointer to its X/Y/Z stack words. The method tests the updated
signed count after `addWaypoint` and re-reads the pointer for
unconditional `delete[]`. The isolated declarations express the observed
zero base adjustment and field offsets. Full class definitions and the
original translation unit remain unverified.

C1 grouped the loads behind one adjusted pointer and produced a
122-byte symbol. C2 restored independent indexed X addressing and
reached 124 bytes with the seven call offsets aligned. Its twelve
remaining byte differences were the r5/r6 assignment and the reversed
operand order and condition of the signed loop latch. C3 restores the
WCH top-tested loop and retains the C2 indexed body. Its untouched
1,460-byte private compiler object has SHA-256
`f1598f2060c212671ae55e33e56d9f22901d89c05f16a3494ec256a71093a86d`.
It matches all 96 nonrelocated positions and has seven original
`R_ARM_THM_CALL` REL records with implicit addend -4. The 124-byte
symbol fills the Thumb-only input section. The private object was
compiled before the license path in the source comment was adjusted
for placement in this repository. A production compile is still due
after admission.

| Selected offsets | Binding | Retail destination |
| --- | --- | --- |
| +20 | `LevelObject::Load`, Thumb BL | `0x2a1ec9` |
| +44, +52, +62 | `__aeabi_i2f`, ARM PLT BLX | `0x27ed90`, PLT GOT `0x673ed0` |
| +78 | `Path::addWaypoint`, Thumb BL | `0x327299` |
| +92 | `__aeabi_idiv`, ARM PLT BLX | `0x27e7fc`, PLT GOT `0x673cf4` |
| +106 | `operator delete[]`, Thumb BL | `0x281419` |

The pending standard external-call link uses the real Thumb and PLT
addresses as zero-size function metadata. It must prove all 124
file-backed bytes at the original address, one map contribution from
the untouched Path input section, and all seven final direct call
destinations and instruction states. Raw and linked Objdiff results
are diagnostic. The original compiler and linked images supply the
byte evidence.

## Completed private original-address verification

The untouched C3 object linked at `0x327454` with one 124-byte input contribution, typed zero-allocation bindings, all seven original call destinations and exact retail bytes. The linked ELF SHA-256 is `226c9dad9f557ac15d8d131352210c36adef303f3304c919c638d4190dc8970b`. The linked span SHA-256 remains `fcc398d3a540abd7934ada6c69b4e6ae7e4e8295f1017909198efccee242b734`. Actual Objdiff scores are 95.36364% on both raw sides and 100% on both linked sides.

The original diagnostic wrapper stopped after five successful commands because it expected EABI5 on the independently assembled reference. The authentic default assembler emits EABI4 for that comparison object. A separate continuation verified its complete Thumb bytes, section, symbol and mapping, preserved all three binaries, and ran only the two outstanding Objdiff commands. Neither the compiler original nor its linked image was modified. Canonical installed-source production verification remains pending.

## Installed production checkpoint

The installed source passed the full retail record and rebuild, the fresh
installed verifier replay with `retail=None`, and the actual linked Objdiff
comparison. Original compiler objects and linked images were preserved
through diagnostics. The cohort report SHA-256 is
`9f76162942e0af2afcce752e3f30f1df2f9e51f07b348ed61fe0660f8e97de66`;
the evidence SHA-256 is
`c6967651c6571f751528c05e36982703b2788c8094487747272220e0318e45fb`.
The [closing checkpoint](../MATCHES.md#closing-research-checkpoint) records
the common gates and the separately preserved uncredited research.
Exact-commit clean-clone and CI acceptance are pending at this local checkpoint.

Local game-code credit is 124 bytes. The fresh retail-free replay proof
SHA-256 is `12fa45918bda9d3a6a2205c2bd8cce7b1fedaa3580cc9a466a9bfb5a00e65db1`; all four native commands passed
on the first attempt, and its three generated artifacts equal the accepted
production artifacts byte for byte. Data, dependency and complete-unit
credit remain zero.
