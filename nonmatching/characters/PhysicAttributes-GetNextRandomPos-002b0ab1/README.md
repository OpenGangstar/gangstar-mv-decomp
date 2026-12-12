# PhysicAttributes::GetNextRandomPos at 0x2b0ab1

[Candidate C2](PhysicAttributesGetNextRandomPos.cpp) is parked after two
of six source attempts. The Miami Thumb function remains pending with
zero matching credit. Neither candidate was linked or run. There is no
Objdiff score. [Evidence](evidence.json) records both source and object
hashes, the section extents and the seven changed object bytes.

The [retail listing](../../../asm/characters/002b0ab1__ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE_529458ddba3f.s)
covers symbol 57825, `_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE`.
Its 1,874 bytes start at `0x2b0ab0`, with the Thumb bit cleared.

## Reproduce the objects

Use the [configured Android NDK r4b toolchain](../../../docs/BUILDING.md#toolchain)
with GCC 4.4.0 on PATH. From the repository root, keep the LF input and
basename intact. The basename is present in the ELF file symbol.

```sh
mkdir -p build
arm-eabi-gcc -O2 -march=armv5te -mthumb -fPIC \
  -ffunction-sections -fdata-sections -fno-exceptions \
  -fno-unwind-tables -fno-asynchronous-unwind-tables \
  -mtune=xscale -fno-strict-aliasing -c \
  nonmatching/characters/PhysicAttributes-GetNextRandomPos-002b0ab1/PhysicAttributesGetNextRandomPos.cpp \
  -o build/PhysicAttributesGetNextRandomPos.o
```

For C1, use a separate scratch directory with the same input basename.
Reverse the six `static_cast<unsigned int>(operand)` expressions to
`operand` and check the C1 source hash before using the same flags.
Preserve both outputs separately. Each recorded driver invocation exited
zero. Cygwin recovered from four internal fork failures on C1 and three on
C2. Those recoveries occurred inside the two invocations.

## What changed

Both objects are 4,560 bytes. Each contains one 1,896-byte Thumb function
in its own section. Compare the entire section to the first 1,874 bytes
of the retail symbol at identical offsets, including pools. Both have
1,810 differing positions and 22 extra bytes. This raw count includes
296 differences inside compiler relocation sites. It is sensitive to
instruction scheduling and unresolved addresses.

C1 used ordinary integer promotions. C2 shifts unsigned operands to
extract the upper three neighbor bits and the lane count. All six
arithmetic shifts changed to logical shifts at the corresponding retail
operations. The pre-existing logical shift at object offset `+0x474`
was left alone. At `+0x750`, the equality comparison also changed from
`cmp r1, r2` to `cmp r2, r1`, as at retail `+0x734`. The other 4,553
object bytes are identical. C2 preserves the better-supported extraction
types. The raw mismatch positions and section layout did not improve.

Each object has 63 Thumb call relocations, 13 GOT references to eight
globals and one GOT base relocation. Their counts by destination agree
with the retail consumers. The offsets and ordering still differ. Both
objects have 92 literal bytes and 1,804 Thumb-mapped bytes, including
four bytes of alignment before the pools. Retail has 92 literal bytes
and 1,782 Thumb bytes. The first difference at `+0x0c` concerns GOT setup
and frame allocation. Block placement, registers and floating-point
conversion order remain unresolved.

## Source and uncertainty

The edge scans and lane selection adapt the WCH
[PhysicAttributes implementation](https://github.com/OpenGangstar/gangstar-wch-decomp/blob/69988911f45f44aa0abe5305ed57be7161e1d984/src/game/characters/PhysicAttributes.cpp#L1279-L1417)
under the [MIT notice](../../../src/game/rendering/WCH-LICENSE.txt).
The retained WCH linked function agrees with its 1,748-byte retail span.
The [WCH vector header and Irrlicht notice](https://github.com/OpenGangstar/gangstar-wch-decomp/blob/69988911f45f44aa0abe5305ed57be7161e1d984/src/game/core/Vector3.h#L1-L33)
provide ABI context. The candidate declares a local three-float value
view with a nontrivial copy constructor. It does not include the WCH
header or its vector arithmetic.

Live Ghidra reads with image bias `0x10000` agreed with both full retail
symbols. The Miami function graph omitted 502 instruction bytes, including
40 calls. ELF mapping symbols and a full Thumb decode account for those
gaps. The two calls in `Character::setRandomDestination` supply the hidden
result in r0, the instance in r1, the slot and mode in r2 and r3, and a
pointer to the by-value vector on the stack.

Miami uses a record pointer at instance offset `0x30` and stride `0xd0`.
Neighbor words pack the triangle index and buffer into 13 and three bits.
Signed XYZ triples occupy six bytes, with X and Y scaled by four. These
arrays replace WCH mesh calls. A signed guard at instance offset `0x38`
controls the intersection flag and receives 5000. Its units, full layouts,
original helper declarations and runtime behavior remain unverified.

Before another attempt, compare how independent Miami callers of the
heightmap arrays convert the edge origin relative to the two multiplies.
Retail converts each base component first, while C2 converts it afterward.
Look for evidence of a shared unpacking helper or value temporary that
explains this order and the reload after lane clamping. Keep the candidate
parked until that evidence supports another source change.
