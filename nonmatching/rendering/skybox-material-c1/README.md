# CustomSkyBoxSceneNode material query

**Attempt 1 of 6.** GCC 4.4.0 emitted 20 bytes for `getMaterial(unsigned int)`.
Miami retail uses 18. The checkpoint earns zero new matching credit.
[Evidence](evidence.json) records the complete symbol spans, hashes, comparison
offsets, compiler arguments and Ghidra MCP capture provenance.

| Method | Miami Thumb entry | Retail bytes | C1 object bytes | Result |
| --- | --- | ---: | ---: | --- |
| `getType() const` | `0x2dcf05` | 8 | 8 | Existing weak definition preserved |
| `getBoundingBox() const` | `0x2dcf0d` | 8 | 8 | Raw object exact, linking pending |
| `getMaterial(unsigned int)` | `0x2dcf15` | 18 | 20 | Branch and constant formation differ |
| `getMaterialCount() const` | `0x2dcf29` | 4 | 4 | Raw object exact, linking pending |

## Why the material query differs

Both bodies return `this + 0x55c` for index zero and `this + 0x558` for
every nonzero index. Miami computes `0x558` by shifting 171 left three bits.
A nonzero index branches past the addition of four. C1 loads `0x55c` from
a literal and branches past a subtraction of four on zero. Its 16 instruction
bytes precede a four-byte literal at offset 16.

All 18 byte positions in the common span differ. C1 has two additional
bytes. Miami's symbol ends at `0x2dcf26` exclusive. The two-byte gap before
the next function belongs outside the comparison. The object has no
relocations, so the raw and fixed comparisons agree. No linked comparison
or Objdiff score exists for this checkpoint. The two newly exact getters
still require ordinary original-address linking and Objdiff review of their
12 bytes with the material section excluded.

## Evidence and limits

Read-only Ghidra MCP captures of both pinned games supplied disassembly,
memory, cross-references, calling conventions, related methods and relocated
virtual tables. Each image used a load bias of `0x10000`. The symbol values
above are ELF entries with the Thumb bit set. Memory comparisons start at
the corresponding even addresses. The complete Miami getter spans agree
with the pinned retail image.

The WCH implementation at commit `69988911f45f44aa0abe5305ed57be7161e1d984`
returns its sole material at offset `0x890` regardless of index. Its bounding
box is at `0x148`. Miami reports two materials and places the bounding box at
`0x540`. The three WCH reference bodies were checked against WCH retail
using an existing object. No WCH rebuild was performed.

Miami passes the object in r0 and the unsigned index in r1. It returns a
slot address without loading the slot. Four-byte spacing establishes neither
the material representation nor ownership. The unsigned storage words and
`void*` return model these addresses only. The bounding-box reference type
follows WCH, with `irr` adapted to `glitch`. The complete class layout and
original return types remain uncertain.

## Reproduce the compiler input

The [published C++](CustomSkyBoxSceneNode.cpp) uses LF on all 45 lines.
The actual C1 input used CRLF only on line 45. The published LF variant
has not been compiled. The following Python 3.11+ code runs from the
repository root and restores the original file in a fresh build directory.
The restored bytes were independently checked against the original input.

```python
from hashlib import sha256
from pathlib import Path

name = "CustomSkyBoxSceneNode.cpp"
source = Path("nonmatching/rendering/skybox-material-c1") / name
published = source.read_bytes()
assert sha256(published).hexdigest() == "cb74bf2cf7fdbde412be5eae457aff8e484fad96b01078ebbbd65abf7a630ee7"
assert published.count(b"\n") == 45 and published.endswith(b"\n")
original = published[:-1] + b"\r\n"
assert sha256(original).hexdigest() == "e9dcbf3c6bd15cab9b0afc7b10cd84d247673d423003811f0bc48b38e374b18b"
output = Path("build/skybox-material-c1")
output.mkdir(parents=True, exist_ok=False)
(output / name).write_bytes(original)
assert (output / name).read_bytes() == original
```

With Android NDK r4b's ARM EABI GCC 4.4.0 on PATH, compile the restored
input from the repository root. The paths below are local reproduction
paths. The original driver exited successfully and produced a 1,571-byte
object with SHA-256 `8878ffaa977a44b717940728272884678439f0ddd2469390035906bfe304052b`.

```sh
arm-eabi-gcc -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -c build/skybox-material-c1/CustomSkyBoxSceneNode.cpp -o build/skybox-material-c1/CustomSkyBoxSceneNode.o
```

## Next hypothesis

C2 is pending. Change only the material body to initialize a pointer to
the nonzero slot, override it for index zero, then return it. Keep all flags
and other definitions unchanged. Check whether the compiler now synthesizes
`0x558` and branches on nonzero, then compare all four complete spans.
Stop after six attempts, three materially different forms with identical
unmatched output, or exhaustion of supported changes.

The WCH source and header are identified in the evidence file. The source
comment refers to the [WCH MIT notice](../../../src/game/rendering/WCH-LICENSE.txt).
