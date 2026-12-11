# Widgets::Achievements::UpdateLocalization

The Miami Thumb function at `0x36045d` spans 540 bytes, SHA-256
`385c93eb1d8aed6938ec18695b456980cb4c2975846c79e3f49033307bb76a5b`.
The 484 instruction bytes contain 217 instructions. Fourteen literal words
occupy the last 56 bytes. The Achievements vtable references the function
through its +32 slot. The body contains 15 direct Thumb calls and ten BLX
calls to ARM PLT entries.

## Behavior and provenance

The reconstruction adapts `src/game/ui/MenuWidget.cpp`, lines 2101Ã¢â‚¬â€œ2140,
at West Coast Hustle commit `69988911f45f44aa0abe5305ed57be7161e1d984`.
That source blob is `0eef2062e75f7db4da101309318720a8f277f74a`.
Its retained WCH linked body at Thumb `0x2ee489` equals all 500 WCH retail
bytes, SHA-256 `d49a4f4aa94369122baa001924b879a68c7d1647f3ca69476fab12222aafee18`.
Twenty-four of the 25 direct call roles agree in order. Miami uses the
four-argument `RenderFX::InvokeASCallback` overload with a null argument
pointer and zero argument count. WCH uses the two-argument overload.

The method updates four achievement rows. It wraps the signed row index by
the achievement count plus two. A populated row looks up the title and
description IDs, formats the description when flag 2 is set, updates the
icon and invokes the layout callback. An empty row clears both text fields
and hides the icon. The selected code reads RenderFX at +8, the first entry
at +20, the ID array at +44 and the count at +140. It reads the title and
description IDs and flags from the 28-byte achievement record at +16, +12 and
+20, respectively. Application +0x179e0 supplies the string manager.
These are partial ABI views. A void return is consistent with the observed
body, the callback slot and WCH. [Source](../../src/game/ui/AchievementsUpdateLocalization.cpp) Ã‚Â· [WCH MIT notice](../../src/game/rendering/WCH-LICENSE.txt)

## Original compiler object

The private GCC 4.4.0 invocation exited zero with clean streams after its
Windows Job reached zero active processes. The 4,124-byte original object
has SHA-256 `4d1f39391154ac2e3a83d14ad76c2d889b0940f3fa00e72633eee1affa7fbb7f`.
All 392 bytes outside the 37 canonical REL words agree with Miami. The
relocations cover 25 calls, one GOT-base reference, two GOT slots and nine
local strings. The strings occupy 304 bytes including 17 compiler alignment
bytes. The private source hash is
`166d94fea92e4e69bd0adb8648a804d2e3afefbf0a21c5a14bb2d3642b25a7d4`.
The tracked source preserves the original basename and tokens. Removing one
trailing blank CRLF gives SHA-256
`a07590a5da410ef5febc12e9532a46971eafc5b56add52c68762d5af7b572627`.

## Normal link

The retained 4,424,844-byte linked ELF has SHA-256
`198d36aca50b8a0915090fcb3eeeaf353da14b53d41688dd106ceeaa3ab6dafa`.
The map, SHA-256
`1c31e4c4ffeaee101418e8331b5448fcc1b84078271247c28ad3aa536a221a1e`,
attributes the function and nine read-only sections solely to the original
object. Seven file-backed LOADs preserve the selected code, 300-byte
string range at `0x5c4240`, and four-byte empty string extent at `0x5fb19c`.
The loader proof covers the complete 14,000-byte GOT, 3,656-byte PLT,
3,497 dynamic relocations, 310 imports and 3,194 GOT joins. It verifies all
303 seeded import paths. The singleton at `0xaa54b8` is existing NOBITS
storage referenced through its retail GOT slot.

The original AS and LD stages both completed. Their postflight stopped
because the caller omitted the pinned retail descriptor and zero-credit
fields required by the standard GOT verifier. The pure continuation restored
both fields and validated the original ELF and map. It kept the stop receipt
and performed no additional native operations.
[Verification context](../../config/android-arm-achievements-localization-context.json)

## Production record

The 170-unit retail record passed and reproduced the full 4,124-byte
compiler object and 4,424,844-byte normal ELF. The record receipt SHA-256
is `49975294d75b6bbc51e884bce3c9441c925b5f1a9f95113e3a9f5c7b175c2726`.
The preservation proof SHA-256 is
`8dc52d4bcf02775c6344ca4ac4ee289b51c32738562d99325bd66a9ac5499fe9`.
The report SHA-256 is
`94f236341319d643ef40770e9aa040e714f5e6b42dc1dc910de36f2454bd731d`.
The full retail rebuild and retail-denied replay both passed with byte-identical
compiler objects and normal ELFs. See the shared
[cohort validation](../MATCHES.md#stream-and-interface-reuse-families) for the
complete local verification record.

## Objdiff diagnostics

Objdiff 3.8.1 exited 1 on the original compiler object with
`Unsupported ARM implicit relocation 25`. It emitted no report and both
raw scores are null. The retained raw stderr SHA-256 is
`d15c74ca7acb406bc893c591be7d5ea771d8bcbfeafdb589bb07943a770b8610`.

The official production view and stock retail target preserve all 540
selected bytes. The linked diagnostic scored 100% on both sides across
231 rows per side, including 217 Thumb instructions and 14 literal
words. The linked report SHA-256 is
`ba23d6ebed034dfb2c5cecc83c05478e11273f4ba8c93452f58bb7caa386a8e4`.
The diagnostic proof SHA-256 is
`09f5aaa2ad93681e2da8e68a9e18f46505b2053ffd357a3298508a8e7eaf5ea3`.
The independent audit SHA-256 is
`ad3fcd39f403d2c94c4dace447a2b509dd907ef67b420095daa78a54b6d8109e`.
Both Objdiff processes exited with zero active Job processes.
Only the selected view was submitted for linked comparison.

The verification scope is the 540-byte selected function. The separate
304 read-only bytes earn zero data credit. Dependencies, seed payloads and
complete units earn zero credit.
