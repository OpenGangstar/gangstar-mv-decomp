# GSCarRepairMenu draw2d

`GSCarRepairMenu::draw2d(StateMachine const*)` is a 128-byte Thumb function at
ELF value `0x299421`. The 57 modeled instructions occupy 124 bytes. The
compiler-owned word at +0x7c is `0x179bc`, the Application member offset.
Ghidra MCP and the pinned Miami image agree on the complete span, with SHA-256
`5e87476654911df6cc1ad7a14ef5b8a15b877a5f100915b7453b34d1fd91eb6b`.

Miami vtable address point `0x642928` stores the hook at +0x20.
`StateMachine::draw2d` reaches that slot through virtual dispatch. The hook reads
the signed fade fields at +4, +8 and +12 of the repair-menu state. Mode 2 uses
alpha 255. Mode 1 computes `255 + (-255 * remaining) / duration` and mode 3
computes `(255 * remaining) / duration`. A positive result draws a black,
screen-sized rectangle. Other modes and nonpositive results skip the draw.

Application's device pointer lives at +0x179bc. The device's +20 field
supplies the nonvirtual C2DDriver. The rectangle call passes B, G, R and A
as four bytes in r1, a const rectangle reference in r2 and a null
const rectangle pointer in r3. The helper's return type and unaccessed
portions of the isolated class declarations remain provisional.

| Call offset | Instruction | Native destination |
| --- | --- | --- |
| +0x1e | Thumb BL | Application::GetInstance, ELF value `0x282409` |
| +0x2c | Thumb BL | Application::GetScreenDimensions, ELF value `0x2836cd` |
| +0x50 | Thumb BL | C2DDriver::draw2DRectangle with const clip, ELF value `0x4682c9` |
| +0x5e | Thumb BLX | `__aeabi_idiv` ARM PLT at `0x27e7fc` |
| +0x76 | Thumb BLX | `__aeabi_idiv` ARM PLT at `0x27e7fc` |

Miami's ARM PLT entry has one `R_ARM_JUMP_SLOT` at GOT slot `0x673cf4`.
The selected span has no retail dynamic relocations. The original C2 object
contains exactly five canonical `R_ARM_THM_CALL` entries with implicit addend
-4 and matches all 108 bytes outside them. Its SHA-256 is
`3df22f9299b9b880470f2b5bcc2a672c24b37ba6f26be9734e971e59f6a5b1c1`. GNU ld placed
the untouched object at its original address with four typed zero-byte
absolute external declarations. The map attributes the complete selected
section and its literal to that compiler object. The normal link verifies
all 128 bytes, both mapping modes and all five call destinations.

## Reference and candidates

The matched WCH symbol is at `0x2e1571` and spans 136 bytes. The source adapts
`src/game/ui/GSCarRepairMenu.cpp:30` at commit
`69988911f45f44aa0abe5305ed57be7161e1d984` to the observed Miami device and
screen-dimension route. WCH `src/game/core/VideoDriver.h:64â€“65` explicitly
declares a const rectangle clip pointee. The WCH MIT license is retained in
[`src/game/rendering/WCH-LICENSE.txt`](../../src/game/rendering/WCH-LICENSE.txt).
The translation unit marks the altered Irrlicht color and rectangle excerpts
and carries their license notice.

The first C1 attempt failed during compiler host transport. The unchanged
C1 retry compiled and matched all 108 nonrelocated bytes but emitted
`PS5_` for the mutable clip pointer. C2 changed just that pointee to const,
matching the Miami `PS6_` mangling. The linked bytes already passed when
the first diagnostic wrapper stopped parsing a genuine raw objdiff report
because its empty `.text` row omitted the default size. The linked-only
continuation reused the recorded image and reference after independent
verification of the original run. The two real comparisons reported
97.67242% on both raw sides and 100% on both linked 128-byte sides.

The private linked ELF SHA-256 is
`eaad7dd6b56b12f5f061214881a24b104e906e62bd7a83006e211fe5bf1033f8`, and the linked
objdiff report SHA-256 is
`a00a0a0afe1f168d5f8f6070117f894466c4bb8d727dcb64cc1f22dee8727286`.
Canonical production replay is pending. The local proof adds no dashboard,
data, dependency or complete-unit credit.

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

Local game-code credit is 128 bytes. The fresh retail-free replay proof
SHA-256 is `bee6dfaec6792b6554392184ed94bf00124b2c8d13be9ac2d2053d48e4ca64fa`; all four native commands passed
on the first attempt, and its three generated artifacts equal the accepted
production artifacts byte for byte. Data, dependency and complete-unit
credit remain zero.
