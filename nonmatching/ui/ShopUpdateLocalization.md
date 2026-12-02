# Widgets::Shop::UpdateLocalization research candidate

This candidate has not been compiled or verified. It earns zero matching
credit. The coordinator reserved the compiler gate during this research
assignment. No source outside this worker's isolated worktree was changed.

Reference source is gangstar-wch-decomp commit
69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/ui/MenuWidget.cpp. Its reconstructed implementation is matched
against a 332-byte WCH counterpart. The Miami symbol
_ZN7Widgets4Shop18UpdateLocalizationEv has a 336-byte Thumb extent
at symbol value 0x360e09. Similar names do not prove this transfer.

## MCP findings

Ghidra MCP retrieved exact instructions, all 336 memory bytes, function
boundaries, signature, decompiler guidance, call graph, incoming references
and outgoing references at every instruction. Ghidra's instruction body
is 304 bytes at 0x370e08 through 0x370f37. The retail-sized extent adds
32 literal bytes at repository 0x360f38 through 0x360f57.
Ghidra addresses are repository even addresses plus 0x10000.

The body uses a 128-byte local character buffer and a stack protector.
It retrieves Application's StringManager pointer at offset 0x179e0,
then iterates four 12-byte Shop items. Each item starts at object+20
with textId/value/flags at offsets0/4/8. The RenderFX pointer is at
Shop+8 and availabilityTextId is at Shop+72. The existing Shop::Reset
storage view is preserved in the candidate. Shop's constructor, Reset
and SetAvailabilityText were separately inspected through MCP.

Item bit2 controls visibility. For visible items, the method updates
name and formatted price, sets enabled from bit0, and uses empty text
for availability when availabilityTextId==-1 or item bit1 is set.
It calls getString for the remaining localized IDs. It performs no
virtual dispatch in this body. Full Shop/Application/RenderFX layouts
remain unresolved. The candidate's recovered Application pointer access
is explicit rather than inventing a complete storage prefix.

Ghidra's SetEnabled decompilation loses a bool argument because its
current signature is incomplete. The instructions pass RenderFX in r0,
name in r1 and the masked flag in r2, matching the WCH declaration.
The candidate follows those instructions. No speculative Ghidra types
or signatures were written.

The target is Thumb, has local branch edges but no jump table, uses
word-aligned pointers/fields/literals and two-byte-aligned instructions.
Its calls use Thumb targets and ARM PLT interworking. Stack placement
must retain the compiler's ABI alignment. Original complete types,
exception metadata, register allocation and all compiler flags remain
unverified.

## Required linked dependencies

| Dependency | Retail linked target | Mode |
| --- | --- | --- |
| Application::GetInstance | 0x282409 | Thumb symbol |
| StringManager::getString(int) const | 0x366971 | Thumb symbol |
| StringManager::formatAmount(int,bool,bool) const | 0x365f79 | Thumb symbol |
| RenderFX::SetVisible(char const*,bool) | 0x3b1935 | Thumb symbol |
| RenderFX::SetText(char const*,char const*,bool) | 0x3b19d9 | Thumb symbol |
| RenderFX::SetEnabled(char const*,bool) | 0x3b3729 | Thumb symbol |
| sprintf | 0x27eee0 | ARM PLT entry |
| __stack_chk_fail | 0x27e850 | ARM PLT entry |

There are fifteen direct call sites in total. MCP reports no direct
caller of this function, which does not rule out virtual dispatch to it.

| Local data | Retail address |
| --- | --- |
| widgetShop.btnItem%d | 0x5c44c8 |
| widgetShop.btnItem%d.txtName | 0x5c44e0 |
| widgetShop.btnItem%d.txtPrice | 0x5c4500 |
| widgetShop.btnItem%d.txtAvailability | 0x5c4520 |
| empty text | 0x5fb19c |
| GOT origin | 0x673b88 |
| __stack_chk_guard GOT slot | 0x676a50 |

MCP memory reads verified the four format strings and empty text. The
GOT guard slot is origin+0x2ec8. Its raw retail bytes are zero and its
dynamic relocation is R_ARM_GLOB_DAT (type21) against undefined
__stack_chk_guard. Ghidra's relocated external placeholder at 0xaf3418
is analysis state and must not be used as a retail linked address.

The eight target literal words are the GOT-origin displacement, guard
GOT offset, Application field offset, four format offsets and empty-text
offset. The source emits ordinary external calls and named constants.
No machine-code sequences, padding, patched outputs or assembly fallbacks
are used.

## Verification work required

The current Miami verifier calls assert_relocation_free on compiled
objects before linking. A normal external-call/PIC candidate requires
unresolved call and address/GOT relocations. The exact emitted object
relocation types must be inspected after a compiler gate is granted.
They have not been inferred as verified output here.

The coordinator must provide a scoped, relocation-aware linked harness
that binds the listed call symbols, preserves ARM/Thumb interworking,
places each local string and GOT reference correctly, then compares the
linked 336-byte retail extent. Stack protection is required by the
observed target; -fstack-protector with the established GCC4.4.0 flags
is an evidence-based first experiment. The WCH -mtune=xscale setting is
also a reference to evaluate, not an established Miami result.

The candidate includes the current Reset definition so its 32-byte
match can be checked during future compilation. It is not added to
android-arm.json or objdiff.json and adds no match credit.

Local raw evidence:

- build/shop-localization-mcp.json
- build/shop-localization-data.json
- build/shop-localization-related.json
