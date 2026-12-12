# SlideControl::processTouch(long) first compiler result

**C1 is unmatched.** GCC 4.4.0 emitted 696 bytes for the selected
function. Miami retail has 668. This checkpoint preserves the first of
six available source attempts. It adds no unit, game code or data credit.
There was no Miami link or Objdiff run, so there is no Objdiff score.

## Evidence and scope

Miami symbol 46888, `_ZN12SlideControl12processTouchEl`, has Thumb entry
`0x2be241`. The half-open file-backed address range is
`[0x2be240, 0x2be4dc)`. The mapping symbols separate 648 instruction
bytes from the 20-byte literal pool at `0x2be4c8`. The complete function
SHA-256 is `c9e8bb15cd0a0d362b81eb6a9e53040a326a833c19b38fc5d12d54084eeeb589`.
The [retail listing](../../../asm/ui/002be241__ZN12SlideControl12processTouchEl_850d5d307956.s)
and [earlier research](../../../docs/matches/SlideControl-processTouch-research.md)
document the control flow and partial layout.

Fresh read-only Ghidra MCP queries covered both games. Each program used
a `0x10000` image bias. Miami memory matched the pinned retail function
across all 668 bytes. Ghidra recovered 588 instruction bytes and treated
the first `__aeabi_fsub` as nonreturning. Independent Thumb decoding
recovered the missing 60 bytes at retail `[0x2be2c4, 0x2be300)`, including
seven calls in the absolute-coordinate path. The recovered graph lists
30 calls. The complete decode has 35 direct calls and two virtual calls.
The primary SlideControl vtable references the odd entry through slot
`+40` from its address point. An ARM thunk adjusts the receiver by eight
bytes before entering the same function.

The WCH reference is
[gangstar-wch-decomp at 69988911](https://github.com/OpenGangstar/gangstar-wch-decomp/tree/69988911f45f44aa0abe5305ed57be7161e1d984).
The source comment lists the adapted files. The
[MIT notice](../../../src/game/rendering/WCH-LICENSE.txt) applies.
WCH MCP memory and the existing `sdk-startup-slidecontrol` linked symbol
both matched WCH retail across 668 bytes at Thumb `0x32b665`. Its
Ghidra body covered 598 bytes. WCH was not rebuilt for this comparison.
Miami adds screen scaling, uses singleton slots and checks visibility
again after dispatch. Field names, complete inheritance, unused virtual
signatures, exceptional floating-point behavior and signed overflow
remain uncertain. The declarations are isolated ABI views.

## Reproducing the C1 object probe

Use the configured ARM EABI GCC 4.4.0 driver. This command preserves the
recorded argument order with workspace paths replaced by basenames.
Use a fresh scratch directory and restore the input as described below.

```sh
arm-eabi-gcc -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -fno-rtti -c SlideControl.cpp -o SlideControl.o
```

The published source uses LF throughout. The actual C1 input used CRLF
only on lines 80 and 166, counted from one. Both source hashes are in
[evidence.json](evidence.json). Before compiling, run the following
Python in the scratch directory on a fresh copy of the published file.
It restores both line endings and checks the original compiler input
hash before writing the scratch copy.

~~~python
from hashlib import sha256
from pathlib import Path

source = Path("SlideControl.cpp")
lines = source.read_bytes().splitlines(keepends=True)
for number in (80, 166):
    lines[number - 1] = lines[number - 1].removesuffix(b"\n") + b"\r\n"
original = b"".join(lines)
if sha256(original).hexdigest() != "1490117a63337398217a985c3ab77b948a527c0243be4d8edcde67da5b1c7655":
    raise ValueError("Unexpected C1 source")
source.write_bytes(original)
~~~

The reconstructed file was checked byte for byte against the original
compiler input. The observed whole object
SHA-256 was `d3a0f7ce7d8082f0896aea3fd572f09772e79e6016a5b364d4d8744bdffcb301`.

## Comparison

Compare from the first even byte of each selected span without shifting
instructions. The object section has 676 Thumb-mapped bytes including
alignment and 20 bytes of literals. The final 28 object bytes have no
same-offset retail counterpart.

| Diagnostic | Equal bytes | Compared bytes |
| --- | ---: | ---: |
| Raw common span, offsets 0 through 667 | 34 | 668 |
| Offsets fixed in both spans | 31 | 402 |

For the second row, exclude the union of the validated four-byte
relocation fields in the object and the independently identified direct
calls and five literal roles in retail. The object has 38 direct calls
and five literal relocations. Retail has 35 direct calls and five literal
roles. Only one role agrees in both identity and offset. The counts
measure same-offset agreement before linking. They give no similarity
score or verified matching coverage.

The first difference is at offset 2. C1 saves r8 through r10 and uses
72 stack bytes including saved registers. Retail also saves r11 and uses
80 bytes. C1 initializes the two scale outputs before getting the
application instance. Retail initializes them after that call. C1 also
propagates direction constants where retail reloads the direction bytes.

## Next single experiment

C1 computes separate positive and negative vertical ratios. Retail
branches from `0x2be438` to `0x2be3c8` to share the unclamped calculation.
The duplicate path adds two `__aeabi_i2f` calls and one `__aeabi_fdiv`.
C2 is pending. Keep the flags fixed and join only the vertical ratio
calculation after selecting sign, magnitude and limit. Preserve the
signed output and clamp. Check the entire new object, its 35 expected
direct calls and all literal roles before considering a link. Stop after
three distinct forms yield identical unmatched bytes or at six attempts.
