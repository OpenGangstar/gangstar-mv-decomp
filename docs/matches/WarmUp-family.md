# Item, NPC and Vehicle WarmUp

| Method | Miami Thumb address | Bytes | Miami pool category | WCH pool category |
| --- | --- | ---: | ---: | ---: |
| `Item::WarmUp` | `0x3227f5` | 52 | 2 | 2 |
| `NPC::WarmUp` | `0x326571` | 52 | 9 | 6 |
| `Vehicle::WarmUp` | `0x348a09` | 52 | 17 | 19 |

The original-address private GNU shared link reproduces all 156 selected
bytes. Each map entry assigns all 52 bytes to its original compiler input
section at the retail address, with the literal pool at +44. The full linked
ELF SHA-256 is
`7cce497da3d4a800724b16175c6cf3021281afc7bf7684e759c7bdfc9f87ac05`.
The private native terminal SHA-256 is
`48b113900a77753f8d6cf88c77bef6f9e0d0e53362861a7b863f024a21675cb9`.
The independent linked proof SHA-256 is
`b32fa323a3e69f6fd5bf306eb96654d6dbc544a7df00b5e8cdaf6c3b9997c08a`.

Each method calls `LevelObject::WarmUp` before the unsigned object-type
lookup at +36. A pool ID of `0xff` skips the operation. A non-sentinel ID
gets `SceneNodeManager`, reloads the type and pool ID, then calls `manage`
with the original `this` pointer and the observed Miami category.
Fresh Ghidra reads agree with all selected ELF bytes and the original
primary virtual slot at address point +64. The isolated declarations
cover the qualified base call and fields these methods use. Complete class
layouts and cross-unit declaration compatibility remain unresolved.
The ignored `manage` return type follows the WCH reference.

The source adapts the matched Item, NPC and Vehicle implementations from
WCH commit `69988911f45f44aa0abe5305ed57be7161e1d984`. Each preserved WCH
linked ELF independently matches its complete WCH retail extent. The Miami
installed unit preserves the original source bytes and flags. Its
source SHA-256 is
`c3562887a857d5fba508e490da02a2bd0cfc838684160dfcb88d45faaab6ced3`.
[Reference MIT notice](../../src/game/world/WCH-LICENSE.txt)

The 1,860-byte original GCC object contains only the three nonempty
allocated code sections. The intact five original REL words per method
are THM_CALL at +6/+26/+38, BASE_PREL at +44, and GOT_BREL at +48.
All 96 bytes outside those words match retail. The first wrapper stopped
on two recovered Cygwin fork failures after GCC exited zero. A separate
read-only audit accepted the unchanged original ELF and retained the
original terminal record and diagnostics.

The GOT literals resolve origin `0x673b88` and slot `0x6759fc`. The latter
has an anonymous `R_ARM_RELATIVE` and resolves the actual initialized
256-byte mutable `LevelObject::s_nodePoolID` at `0x6773f8`. Setup and Load
write to this table. The isolated link preserves its typed absolute
identity and leaves storage to the existing data unit. The verified
context covers the complete GOT and PLT, 3,497 GOT relocations, 310
GOT-backed dynamic imports, 3,194 global GOT joins and 303 import veneer
paths in the uncredited seeds. [Existing data proof](LevelObject-node-pool-ids-data.md)

Raw Objdiff exited 1 on `Unsupported ARM implicit relocation 25`. Its score
is `null`. The two independently extracted byte-preserving linked and
retail views scored 100% on both sides for all three methods. The ordinary
linked ELF supplies the original-address proof.

## Local production verification

The closed production profile verifies the three symbols together. The full
152-unit retail record and rebuild produced byte-identical reports at
SHA-256 `d933c4fb38961059b7e53acd7194ff8842f58e4fa00ce76105310ffa4c6dbb22`.
The installed retail-free replay verified the four functions in this
cohort in 13 successful captured calls, with retail-image access forbidden.
The original WarmUp object and linked ELF match the private, record, rebuild
and installed replay artifacts byte for byte. The 1,860-byte object SHA-256
is `0d38c4933e0a55210b83bc4db32d4d220ea82afb33c82d11f1d1efe5ca2f86dd`.

The three functions contribute 156 game-code bytes. The shared source has
one compiler unit and three report groups, one in each method's original
area. The cohort report preserves all 8,045 unique identities, all 215
previously matched owners and all 150 predecessor specifications and
evidence records. Only the three WarmUp methods and the separately verified
RenderFX destructor change owners. The cohort totals are 219 matched
functions, 22,918 code bytes, 256 stored data bytes, 444 report groups and
zero complete units. The table and other context add zero credit.

The local suite passed 651 tests with zero skips and 28 successful captured
native helper calls. Ten fresh Ghidra responses confirmed the three target
extents against retail. The three comments were read back after updating
them, and the tentative signatures remained unchanged. The annotation
receipt SHA-256 is
`eb13e0f10ab1a68de26999a7085b48e3e7b26316ebdfa31b8428f9a9b1dd5092`.
Clean-clone and exact-commit CI are pending publication gates.
