# Vehicle door queries

The default `vehicle-door-queries` unit covers two Thumb leaf functions in
`src/game/vehicles/VehicleDoorQueries.cpp`. Both receive the Vehicle pointer
in r0 and the left-door selector in r1. Neither requires a relocation.

| Method | Thumb entry | Full size | Private raw / linked Objdiff |
| --- | --- | ---: | --- |
| `isDoorOpened(bool) const` | `0x346359` | 28 | 100% / 100% |
| `isDoorOpening(bool) const` | `0x346375` | 24 | 100% / 100% |

Miami and WCH Ghidra captures agree with their respective retail extents.
WCH commit `69988911f45f44aa0abe5305ed57be7161e1d984`,
`src/game/vehicles/Vehicle.cpp` lines 346–354, supplies the opened predicate
and the related closed selector. The opening query adapts that selector
to Miami's distinct state bytes. The WCH notice is in
`src/game/world/WCH-LICENSE.txt`.

The opened query inverts the closed byte at +0x3f4 or +0x3f5. The opening
query reads +0x3f8 or +0x3f9, also written by `Vehicle::openDoor`.
The respective primary dispatch offsets are +380 and +384.
The byte accesses support the partial view. Boolean types, the complete
class layout and runtime behavior remain unverified.

The first GCC 4.4.0 attempt used the registered Vehicle accessor flags.
One Cygwin child failed heap allocation and the driver recovered internally.
The original object and ordinary linked ELF reproduced both complete spans
at their respective comparison offsets. The first includes a four-byte
literal after 24 instruction bytes. The second includes a two-byte alignment
instruction after 18 bytes and a four-byte literal. All nine link, stock
reference and comparison commands exited zero. Objdiff measured both
directions independently against the same stock reference.

| Private artifact | SHA-256 |
| --- | --- |
| C++ input | `71fad1c677778ad3384e9b5ffc753a173fc0d862f12d3aebf18afd76482a9546` |
| Original object | `f5f696c8cd8eca05cac4ad1b4328c4da4f59756b3c2e6c21e00a8431709995a9` |
| Linked ELF | `a227f3da4839d40224740656871e8198bc6d37dabc976bc81daff0c7f2a5f1d3` |
| Stock reference | `59e6a015c7c5f7e407502470343dea4e517878b38b5b067e7a60742dd46533f9` |
| Raw report | `96ced65d719f0b376c5f57ed88e4e70b9d6364ccfb89b791175f2e322686efab` |
| Linked report | `6b8fa2b351607fae6a1036bcd1c320944f4f3bac59e714ef60103eb1d6051852` |

The repository source normalizes one final CRLF to LF. Its SHA-256 is
`a6a0de6bc7e7c3b7b1fdcb6bd412d285a9b7542b25c88cf406cafb4077d46d87`.
The registered LF source passed full retail record verification, the full
retail rebuild, and installed retail-free replay. Both complete functions
reproduced all 52 bytes. The private comparisons carry no separate credit.
Only the opened predicate has a direct WCH database counterpart. The opening
predicate remains an independently verified Miami implementation adapted
from a related selector. See the [cohort verification record](../../DECOMP_TASKS.md#cohort-185-local-record-and-validation-recovery).
