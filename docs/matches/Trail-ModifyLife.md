# Trail lifetime scaling research

Status: complete selected82-byte function verified by canonical original
relocation checks and exact normal linked retail bytes. All context earns
zero data/dependency credit.

Selected pending game/world method is GLOBAL/default Thumb
`_ZN5Trail10ModifyLifeEf`, address0x2e1cc5, full82-byte extent, SHA256
708fec075ea9b988d276f59b22745ef9121a672d4ecf8154734a2c20e27ba01d.
Fresh actual Ghidra MCP captured all82 bytes/38 instructions, all outgoing
instruction references and complete call/caller/xref/decompilation context.
Memory equals the independently read pinned retail ELF. There are three
static call sites, all ARM PLT imports, and no computed calls, GOT/global
loads, literal pools or effective relocations in this selected body.

The source adapts the matched WCH Trail.cpp:83-90 at pinned commit
69988911f45f44aa0abe5305ed57be7161e1d984. Its matched game/world counterpart
is Thumb0x348491/82. Exact pinned source/header/config SHA256 values are
retained in build/trail-modify-life/wch-source-pins.json; working copies
were independently checked equal to those commit blobs. MIT notice is
retained in src/game/world/WCH-LICENSE.txt. WCH's GCC4.2.1/xscale/PIC
configuration is an algorithm/flags reference; it is not original Miami
compiler provenance. The initial proposal uses the established Miami
GCC4.4.0 Thumb/O2/xscale baseline without additional speculative flags.

The method sets activePointCount at this+44 to zero. It visits successive
28-byte TrailPoint records from the pointer at this+36 while the signed
count at this+16 permits and each signed remainingLife at record+24 is
positive. It scales that current integer life by the float factor, converts
the result back to signed int, stores it, and increments activePointCount.
There is no test of the newly scaled value before incrementing, and no
clamp, saturation, null check, extra allocation or count normalization is
introduced. The for-loop rereads relevant fields as normal C++ accesses. Its signed
nonpositive-life stop is expressed as an early break inside the loop,
logically equivalent to WCH's short-circuit loop condition.
The raw instructions pass incoming float bits in r1, preserve them in r8,
convert life with i2f in r0, multiply with the scale in r1, and call f2iz.
Ghidra's phantom s0 parameters/extraouts are not adopted as ABI evidence.

Each complete12-byte ARM PLT stub was freshly captured and independently
validated with the existing production decoder and JUMP_SLOT/import checks:
i2f0x27ed90ÃƒÂ¢Ã¢â‚¬Â Ã¢â‚¬â„¢GOT0x673ed0, fmul0x27f18cÃƒÂ¢Ã¢â‚¬Â Ã¢â‚¬â„¢0x674024,
f2iz0x27e994ÃƒÂ¢Ã¢â‚¬Â Ã¢â‚¬â„¢0x673d7c. The exact three-field-plus-plt_got bindings are in
proposed-units.json and retail-proof.json. This is existing default call
support; no new defined-ARM, GOT caller, local-string or NOBITS profile is
required. All runtime/PLT/GOT context earns zero credit.

Fresh related full MCP captures include both constructors100, Init136,
AddPoint378 and Update264. Init records count+16 and pointer+36, allocates
count*28 and initializes seven words per record. AddPoint independently
copies all seven words at stride28, writes two three-coordinate vector
prefixes at record0/12 and life at24, and increments activePointCount44.
The selected signed comparisons and i2f/f2iz establish signed life/count
use. Constructor stores cover every word in the declared Trail prefix.
The original vtable at0x6472f8/16 is separately captured; only its observed
virtual-destructor pair is declared, with no destructor/vtable definition.
No directly named caller is reported by MCP; export/entrypoint presence is
not recast as a proven dynamic usage path.

TrailPoint's two float triplets are an ordinary storage view based on the
actual vector-reference signature and related transfers. Unaccessed prefix
field names follow WCH semantics as provisional labels, not independently
proved complete Miami type declarations. unknown40 remains unspecified.
The partial class ends at activePointCount; real constructor accesses later
fields, so sizeof(Trail) and allocation-ready/full-header compatibility are
explicitly not established. No shared header, inheritance/ODR completeness,
original class metadata ownership or runtime-game validation follows.

Own source: src/game/world/TrailModifyLife.cpp. Fresh selected, related,
data/GOT/vtable MCP and capture drivers live in build/trail-modify-life.
retail-proof.json/proposed-units.json/verify_candidate.py are isolated
proposals; candidate-4-early-break contains the successful complete evidence.
Previous HUD source/artifacts are unchanged. Compiler gate released after
all verification/report processes became terminal.


## Bounded terminal proof

Four meaningful hypotheses were compiled under the serialized gate:

| Candidate | Difference | Size/result |
| --- | --- | --- |
| 1 | WCH loop, default strict alias optimization |94, size failure |
| 2 | Add pinned WCH -fno-strict-aliasing |82, differing induction/register choices |
| 3 | Disable induction variable optimization to diagnose candidate2 |84, size failure |
| 4 | Return to candidate2 flags, move the positive-life stop into an equivalent early break |82, complete normal-linked exact |

Strict alias optimization in candidate1 cached count/pointer fields and
sank activePointCount stores, unlike retail. The reference's explicit
-fno-strict-aliasing restored actual reload/store behavior. Candidate2
still advanced the byte induction before obtaining the next record,
whereas retail carries a one-record-ahead offset and advances it after
loading. Disabling the induction pass did not solve this. Expressing the
same signed life condition as `if (points[i].remainingLife <= 0) break;`
provided the ordinary loop form that reproduced all selected instructions.
No source padding, manual register constraint, volatile/barrier, forced
instruction, helper implementation or output rewriting was introduced.
Candidate2's Cygwin internal fork retry warning is preserved; no manual
retry was required and all four candidate commands emitted valid objects.

```text
OK _ZN5Trail10ModifyLifeEf: 82 bytes at 0x2e1cc5 (object relocations validated; linked bytes exact)
```

Original object canonical REL10 calls are at offsets46/52/56 to i2f/fmul/
f2iz, each complete original Thumb BL with implicit addend-4 and the pinned
undefined import metadata. The production original-object validator accepts
all roles, and normal GNU ld resolves them without compiler-output changes.
Raw object bytes therefore differ from retail at the unresolved calls:
raw symbol SHA2565a40bcb5239cd3ddf7e6ce90712fed0a61dd327643eb6a036729d2d8bfe1835e.
Real objdiff3.8.1 reports95.26316% raw and100% linked. Raw percentage is
diagnostic; there is no false raw byte-equality claim. Complete normal-linked
SHA256 is the exact82-byte retail708fec... pin above, with no relocation left.

The original object's only sized definition is this GLOBAL82-byte method;
its only nonempty allocated section is84 bytes, including natural c046
alignment bytes after the symbol. Those two bytes and all absolute binding
metadata receive no credit. No vtable/RTTI/data/BSS/helper payload exists.
Original object SHA25615763efda3e9a86ef75f327e3a2745ff62736296516137b921b11ad0a48c929f;
normal linked ELF SHA25614190985399b82806eae9e5b1c0002710da9d80178d41b248edf3eb4cbeda25a;
source canonical LF SHA2561308f719013b37a0ead698ca5cf0ab6f306ae2ca20f0fc8df2e96e443b1e9114.

candidate-4-early-break retains source snapshot, exact flags/proposed-units,
retail records, comparison.json, complete-object-proof.json, original base/
objects/ELF/reference artifacts and both actual objdiff reports. The group
candidate-summary.json records flags/source and symbol hashes for all four.
Only82 selected game-code bytes are proposed; none of the three borrowed
runtime helpers or their PLT/GOT context count toward game progress.


Production full-retail record verifies this function among 139/8,045
functions and 7,074/918,742 code bytes. Confirmed signed fields, stride,
loop behavior and ABI facts were appended through live Ghidra MCP and read
back. Original full-project regression, retail rebuild, clean-clone and CI
gates are recorded by the coordinator when executed.


Coordinator validation: all 300 tests pass with required ARM comparison
fixtures. Full retail rebuild passes at 139/8,045 functions, 7,074/918,742
code bytes and zero game-data bytes. Repository and generated-progress
checks pass. Independent original-object, linked-byte and provenance review
found no actionable issues. Retail-free clean-clone and CI are publication
gates and are reported separately when executed.
