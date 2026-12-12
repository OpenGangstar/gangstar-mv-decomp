# SoundFade constructors

Both Miami constructors take the object in r0 and write zero at offsets 8
and 4, in that order. They leave offset 0 untouched. The three-word view
follows the [Miami getters](SoundFade-getters.md). Field names and scalar
types remain provisional. The stores do not establish a complete layout.

| Symbol | Miami Thumb entry | Size | WCH Thumb entry |
| --- | --- | ---: | --- |
| `_ZN9SoundFadeC2Ev` | `0x36a2a1` | 8 | `0x34f1ed` |
| `_ZN9SoundFadeC1Ev` | `0x36a2a9` | 8 | `0x34f1ed` |

The WCH implementation comes from `src/game/vehicles/CarSounds.cpp` at
`69988911f45f44aa0abe5305ed57be7161e1d984`. Its two symbols alias one
body. The [reference license](../../src/game/rendering/WCH-LICENSE.txt)
is retained. Miami has two distinct bodies. Ghidra MCP shows two calls
from CarSounds::Init to C1 and no local call to C2.

The private GCC 4.4.0 run used the `soundfade-constructors` flags. Each
four-byte-aligned section contained `0023836043607047` without relocations.
Ordinary linking at `0x36a2a0` and `0x36a2a8` preserved all 16 bytes.
Objdiff 3.8.1 measured 100.0% on each side for each symbol in both the
raw and linked comparisons against the stock target. Each comparison
covered four instructions per symbol. The initial driver recovered from
three Cygwin child startup failures and exited successfully.

These initial measurements describe the private artifacts. The registered
LF source subsequently passed full retail record verification, the full
retail rebuild, and installed retail-free replay. Both distinct Miami
extents reproduced all 16 bytes. The database preserves the shared WCH
address and its reverse ambiguity; it does not collapse the Miami bodies.
The pair contributes no data or complete translation unit. See the
[cohort verification record](../../DECOMP_TASKS.md#cohort-185-local-record-and-validation-recovery).
