# TouchScreenWin32 boundary getters

Reference source is gangstar-wch-decomp commit
69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/input/TouchScreenWin32.h. All four reference catalogue entries
are matched. License is retained in src/game/rendering/WCH-LICENSE.txt.

Ghidra MCP on port 8084 reports the pinned Miami SHA-256
ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21.
It loads the image at 0x10000, so repository instruction addresses are
translated by adding 0x10000. Its ARM:LE:32:v8 language selection is an
analysis setting. The retail symbols and instructions establish Thumb
mode for this family.

| Method | Retail symbol | Ghidra body range |
| --- | --- | --- |
| getLeftBound | 0x3682d9 | 0x3782d8 through 0x3782db |
| getRightBound | 0x3682dd | 0x3782dc through 0x3782df |
| getTopBound | 0x3682e1 | 0x3782e0 through 0x3782e3 |
| getBottomBound | 0x3682e5 | 0x3782e4 through 0x3782e7 |

MCP disassembly and memory reads show four bytes for each function,
returning zero. MCP reports no direct callers or callees, and only the
external entry-point incoming reference. Each instruction has no outgoing
cross-reference. The bodies have no global, string, field, jump-table or
stack references, and require two-byte instruction alignment.

The reference headers declare these as virtual const members returning
short. Miami's weak symbol bindings are preserved. The isolated class
declaration does not reconstruct inheritance or vtable layout. Missing
incoming data references in Ghidra do not prove absence of indirect calls.
Ghidra's default undefined return and __stdcall label remain unconfirmed.
The short return follows the reference provisionally, as the constant
body alone cannot distinguish all integer return types.

Confirmed body/address observations and type uncertainty were synchronized
back to Ghidra as EOL comments through MCP. No inferred types were promoted
to confirmed signatures.

GCC 4.4.0 ARMv5TE Thumb flags are recorded in android-arm.json. Record and
build independently verify object and linked bytes against the retail
image. The summary is:

```text
Verified 9/8045 game functions, 38/918742 code bytes, 0/67236 data bytes
```

The family adds sixteen bytes and preserves all existing matches. Original
assembly remains tracked. Full units, data and original unwind metadata
remain incomplete.

Objdiff CLI 3.8.1 reports 100.0 percent for each of the four functions.
