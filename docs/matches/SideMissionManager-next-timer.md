# SideMissionManager::setNextMissionTimer

The Miami Thumb entry is 0x2e42d9. Its complete 40-byte extent is
[0x2e42d8, 0x2e4300), SHA-256
b929b66d70d905f3266a0da4eba941e1c4004852dae3c8896ee2399660f0e1ac.
It has 32 instruction bytes followed by two four-byte literals.
The deployed method sets the shared timer to 2000 plus the signed
remainder of lrand48() divided by 1000. Both direct callers are in
SideMissionManager::update, at 0x2e457e and 0x2e45b8. Update subtracts
elapsed time and isMissionAvailable checks the signed result against zero.

The preserved WCH matched ELF independently reproduces its 40-byte
same-symbol body at 0x3477ed. The implementation follows
SideMissionManager.cpp and SideMissionManager.h at WCH commit
69988911f45f44aa0abe5305ed57be7161e1d984. Miami and WCH agree on the 24
instruction bytes outside the two branch encodings. Fresh primary Miami
Ghidra and the pinned retail ELF establish the Miami expression, branch
locations and static timer storage. The isolated class declaration covers
only this static method and timer. [Reference MIT notice](../../src/game/rendering/WCH-LICENSE.txt)

The exact GCC 4.4.0 source SHA-256 is
db47c6625be603903c4dcadff99a29a1715f9fc312b03dc337570906bae641e3.
The original 1,260-byte object SHA-256 is
dfd62bfdfecbc4cac6bd79694fd63b3dc1f501bf9ed9c02a194593f805136480.
Its four canonical REL fields are THM_CALL at +4 and +18 with implicit
addend −4, GOTPC at +32 with addend 16, and GOT_BREL at +36 with addend
zero. All 24 other bytes match retail. The first wrapper stopped on
three Cygwin forked-child heap failures even though GCC recovered and
returned zero. The original 1,815-byte stderr, stopped terminal, and
unchanged object passed separate read-only review after Windows Job
quiescence. The continuation receipt SHA-256 is
510200ad9ed402a29eaf56f23d1a2fb738f7013ed4678e80d9219a7c1bd3b796.

The private ordinary GNU shared link reproduced all 40 original-address
bytes. The map assigns all 40 to the original .text function section in
side-mission-next-timer.o. The full ELF hashes to
dc4d2b79d8ee5a018b716ae314ace5bd8579398fedabfd74308a248e444aabb4
and the independently reviewed map hashes to
6de3636751eeb666df4f71dc8e4a8777debfaf53e5f397d80e47595cdb8b0e98.
The verifier decodes the Thumb BLX instructions at +4 and +18 with a
word-aligned PC. They reach lrand48 at ARM PLT 0x27f1c8 and
__aeabi_idivmod at ARM PLT 0x27ed30. Each measured slot joins the
loader's R_ARM_JUMP_SLOT to the original undefined dynamic import.

The selected GOT address is 0x674d68. Its anonymous R_ARM_RELATIVE
points to the original four-byte writable NOBITS timer at 0xaa586c,
which remains a typed absolute identity in the linked image.
No LOAD segment supplies replacement storage. The verifier checks the
14,000-byte GOT, 3,656-byte PLT, 3,497 GOT relocations, 3,194 named
bindings, 310 imports, 303 seed veneer paths, and the exact program
headers and complete file-backed LOAD bytes. This covers the executable
padding before the PLT as well as the named sections.

Raw Objdiff rejected unsupported implicit ARM relocation 25 on the
untouched object, so raw scores are null. The linked and retail views
scored 100% on both sides. The actual linked report SHA-256 is
39b4c06dc262ee20704c67004264bf26a38458d67774b391ccaa143e90b49d1e.
The independent actual diagnostic receipt hashes to
fa6adf80ae2c1055873183fe2b99a19b22937593f3f7bfa0873238ed080f1b87.
These scores supplement the original-address ELF and map proof.

## Production profile

The dedicated profile checks the exact source, compilation flags,
original relocations, typed NOBITS ownership, DSO order, and context
rendering. It verifies the original and linked artifacts both with a
supplied retail image and with the pinned record for retail-free replay.
Only the selected 40 game-code bytes are eligible for credit after the
production gates. The timer storage, imports, and context seeds earn
zero credit. The full 155-unit retail record and rebuild passed, as did
installed replay with retail-file opens forbidden. The original 1,260-byte
object and normal ELF remain byte-identical to the reviewed private artifacts.
See the [cohort checkpoint](../MATCHES.md#callback-and-cleanup-production-checkpoint)
for the report and remaining publication gates.

