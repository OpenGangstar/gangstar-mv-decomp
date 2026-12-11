# Item::grabSceneNode(int, void***)

The private GCC 4.4.0 object reproduces the complete 240-byte Miami
function after a normal link at the original address. The linked
Objdiff report scored 100.0% on both sides. The production unit uses
the existing external Thumb-call verifier with one ARM PLT binding.

## Retail identity and dispatch

The selected game/meta Thumb symbol is `_ZN4Item13grabSceneNodeEiPPPv`
at `0x322965`. Its executable span is `[0x322964, 0x322a54)` and its
SHA-256 is
`2205ec77ff3ac8d9f4c604c5abda131f8cab4793e8dd838068078a5597a0f8af`.
The pinned retail ELF SHA-256 is
`ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21`.
At Ghidra image base `0x10000`, the live read at `0x332964` and all
112 decoded Thumb instructions agree with the ELF bytes. The selected
extent has one Thumb mapping, no literal pool, no static string, and
no overlapping ELF relocation.

The usual ARM EABI member call receives `this` in r0. Both explicit
arguments are ignored. The method calls the qualified Transformation
overload with ID 2 and a local parameter output. It saves the root
scene node from Item+0x10. The returned parameter bundle supplies an
attached node pointer and an int pool ID at offsets +0 and +4. Item
stores the pointer at +0x5c and narrows the pool ID to a signed halfword
at +0x62. It then requests the billboard from the manager with a null
owner, ID 0 and a null parameter output. The manager's ISceneNode
result is stored unchanged at +0x4c.

The call to animate starts playback, uses attachment to select looping,
and selects the callback path when GetMetatype returns `0x21`. The loop
argument uses the attached pointer observed before the GetMetatype call.
The callback path disables looping and installs onDropAnimationFinished.
Item rereads the attachment after animation. If present, it copies the
attached scale to the billboard, adds the root and attached position
vectors, and updates the billboard's absolute position with false. The
machine code reads the position of the root first and adds components
in Y, Z, X order. The method returns the saved root on both paths.

Ghidra reports no direct callers. Item's constructor sets the primary
vptr to `_ZTV4Item + 8`, and the slot at that address, `0x64ec18`, is
an R_ARM_RELATIVE reference to the selected method. ISceneNode and
CustomBillboardSceneNode primary address points are `0x655d34` and
`0x64568c`. Their observed slots agree for getScale, setScale,
getPosition, setPosition and updateAbsolutePosition at +0x90, +0x94,
+0xa0, +0xa4 and +0xb8. Runtime receivers can use different derived
tables. The [source](../../src/game/meta/ItemGrabSceneNode.cpp) models
the consumed layout and declarations. Complete engine and gameplay
class definitions, unused method signatures, translation-unit ownership
and the original name of metatype 0x21 remain unresolved.

## WCH source provenance

The matched WCH implementation is Item.cpp lines 417–433 at
`69988911f45f44aa0abe5305ed57be7161e1d984`. The source blob is
`001ee6948ca3d4b8a71527adf5cbbc62cc104d33` and the raw file SHA-256
is `8e27f0523d51a71579d63b04313e22c5e51ec440604fa255f2c1f3797dec0038`.
The complete 218-byte WCH Thumb selection at `0x2fcbdd` independently
equals the native WCH `.item_grab` selection. Both hash to
`9590ac2ea9ad0947271d07828b72694f499b6ccdfe36d03251f86e04bb9c4d76`.
The linked WCH ELF SHA-256 is
`44dd62e0c248ac6d4c46c9aa62b8cce06f37b9f862cbcbb674614873d6f1f754`.
The WCH MCP endpoint was unavailable. The retail image, existing linked
ELF and exact source provide the WCH proof. [Pinned WCH implementation](https://github.com/OpenGangstar/gangstar-wch-decomp/blob/69988911f45f44aa0abe5305ed57be7161e1d984/src/game/meta/Item.cpp#L417-L433)

WCH and Miami share the base acquisition, parameter bundle, second pool
grab and vector update. WCH subtracts 100 bytes from a nonnull returned
scene pointer, passes three true arguments to animate and applies
the transforms unconditionally. The Miami adaptation uses the observed
Glitch ABI, animation condition and attachment guard. The MIT source
notice and altered Irrlicht vector notice are preserved. [WCH license](../../src/game/world/WCH-LICENSE.txt)

## Private compiler, link and Objdiff evidence

The canonical LF source SHA-256 is
`01c98e193eb9b9d19600b3cf5cefaf47553d2b74c0e00ca214b186c34f7bc715`.
The compiler ran once using the following flags.

```text
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
-mtune=xscale -fno-strict-aliasing
```

GCC exited zero after four recovered Cygwin fork failures with Win32
error 487. The original object has one allocated function section,
240 bytes and eight canonical R_ARM_THM_CALL entries with addend -4.
All 208 bytes outside the call relocation words agree with the retail
selection. The assembler produced zero-byte absolute bindings. The
normal linker resolved the five defined Thumb calls and three calls to
the ARM `__aeabi_fadd` PLT entry at `0x27efdc`. The PLT entry resolves
through GOT slot `0x673f94`. The normal GNU map attributes the entire
selected section to the unchanged compiler object. The result retains
no relocations and reproduces every selected byte.

Raw Objdiff exited zero and scored 98.16964% on both sides. The complete
112-instruction comparison identifies five differences between symbolic
and resolved BL arguments at +0x18, +0x2a, +0x36, +0x40 and +0x56. Three
raw BL placeholders compare with retail BLX at +0xa0, +0xac and +0xbc.
Linked Objdiff exited zero and scored 100.0% on both sides with no
differing rows. All five diagnostic operations exited zero without
retries. The prior private compiler diagnostic remains separately
recorded.

| Private artifact | SHA-256 |
| --- | --- |
| Miami MCP capture | 31de369291153a02a16afe5a82ca8c504a39c5f17862f4e3786d045696234c85 |
| Retail and WCH context | 41d9c3522e03ec8f2a3ab9d71924736e82791ee6a96421e41d84553419c2b5c6 |
| Original compiler object | ee06325771b0f26e41afb13dbbedb5e62b1d6d437f91e5bdbaa3f42b8f8942e7 |
| Original-object audit | 216393f16c3d18bcf043d513cf298550a7f9e8145e9bfd82ef9787a588212b92 |
| Original compiler receipt | b21a4610cf6a8575995877985773abe12ba0118448fecf768a6bbaca9547db53 |
| Normal linked ELF | ccb4256bf4440f31e8e5d078dec31624022111c5149f79736274c919384a04c7 |
| Normal GNU map | a78b94525e21549fff3b43a7c79464127cdbb1648a4f88fdec82feeb8a1e6e81 |
| Independent actual normal-link review | ab9352b11a15c922d71c76e7423dff8972952f410ebe20509d1def8695383bf7 |
| Retail reference object | 2b0b442877766025cd98fcb8ccab5a82120db4617be26aea7ccfa31e931a6cbe |
| Raw Objdiff report | ffb3572049155299a411673811634f467d62e2245a569c94f9f2f028eec3901e |
| Linked Objdiff report | 33db2dfe1963fa5d5e3de4e2796b59c866a7878f98836a6fbd5ec1538aae795b |
| Independent actual Objdiff review | aa6250fd4c6d9d4c5edf439c8cf3f5fbeee7d2f7f57f6de904852b304425941d |

## Local production verification

The 161-unit retail record and rebuild both passed. The record verified the selected 240-byte body through the existing mixed Thumb-call and ARM PLT verifier.
The complete 1,556-byte compiler object and 3,528-byte normal ELF equal their independently verified private counterparts. Their SHA-256 values are `ee06325771b0f26e41afb13dbbedb5e62b1d6d437f91e5bdbaa3f42b8f8942e7` and `ccb4256bf4440f31e8e5d078dec31624022111c5149f79736274c919384a04c7`, respectively.

The record and rebuild produced the same report, SHA-256 `bec06e5a11eb96ffce02f8f32708fe727bb2fe9a043d6589d9711235a748173c`. Retail-free replay forbade retail-file access, verified all four functions in 31 successful calls, and reproduced this unit's complete compiler object and normal ELF. The full suite passed 698 tests. Clean-clone verification and exact-commit CI remain pending. See the [world reuse checkpoint](../MATCHES.md#world-reuse-production-checkpoint) for the receipts.
