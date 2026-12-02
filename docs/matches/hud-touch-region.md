# HUD touch-region copy and update

These two individually verified functions extend the existing partial
`src/game/hud/HudElement.cpp` storage view. They add 30 game code bytes.

| Symbol | Thumb value | Size |
| --- | --- | ---: |
| `_ZN10HudElement14getTouchRegionEv` | `0x2ba8b9` | 18 |
| `_ZN10HudElement13SetElemRegionEffff` | `0x2ba8cd` | 12 |

## Actual analysis and ABI

Before editing source, live Ghidra MCP supplied each complete function's
metadata, decompilation, disassembly, machine bytes, callers/callees,
incoming references and outgoing references from every instruction.
The local capture is `build/touch-region-mcp.json`. The program hash equals
the pinned retail SHA-256, and Ghidra addresses add `0x10000` to retail.

The getter's nine Thumb instructions copy words from object offsets
16/20/24/28 into result offsets 0/4/8/12. The hidden result pointer is in
r0, and this is in r1. There are no calls, global accesses, literal pools,
jump tables, string references or indirect dispatches. The setter's six
Thumb instructions store its four float arguments in the same fields.
The first three arguments follow this in r1/r2/r3; the fourth is on the
stack. The getter is nonconst in Miami's mangled symbol, unlike WCH's
const-qualified counterpart. The implementation preserves that difference.

Both incoming-reference results contain only the exported entry point;
there are no identified direct callers. This does not exclude virtual or
indirect callers that Ghidra has not resolved. The getter's initial
Ghidra signature, `undefined getTouchRegion(void)`, misses the result and
object pointer convention; its decompiler renders the actual copy as
untyped word stores. Disassembly and ABI observations take precedence.
Confirmed ABI and field observations were synchronized through MCP as
disassembly comments at both entries and read back successfully. No
unverified return-type name or complete class prototype was installed.

Four returned floats are consistent with the setter's encoded parameter
types and WCH's rectangle return. The local `HudTouchRegion` aggregate
models that observed 16-byte return only. It does not establish the
original rectangle class, coordinate meanings, complete object extent,
virtual hierarchy or return-type name. The existing class prefix remains
an isolated verification view. No namespace or complete engine type is
invented to obtain a symbol match.

## Reference and compiler verification

WCH reference commit `69988911f45f44aa0abe5305ed57be7161e1d984`,
`src/game/hud/HudElement.cpp`, supplies the four-coordinate copy/update
logic. Its getter constructs an `irr::core::rect<float>`; this candidate
expresses the same observed copy with a provisional aggregate and explicit
coordinate assignments. No upstream geometry implementation is copied.
The existing WCH MIT notice remains in
`src/game/rendering/WCH-LICENSE.txt`.

The cross-game comparison identifies an exact 18-byte WCH getter body
despite its const-qualification difference, and exact 12-byte setter bytes
with the same mangled symbol. Each Miami target is independently checked.
The first ordinary C++ compile produced both expected instruction sequences
with the existing unit settings, without changing existing verified bodies:

```text
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
-mtune=xscale
```

Both symbols are added to `hud-element-flags` in
`config/android-arm.json`. The normal verifier checks complete symbol size,
Thumb mode, relocation freedom, raw object bytes, linked placement and
linked bytes against the pinned retail image. Section alignment padding
after the 18-byte getter is outside its symbol and earns no credit.
The functions have no dependencies requiring external bindings.

Reproduce with the established toolchain and local retail input:

```sh
python -m tools record
python -m tools catalogue
python -m tools progress
python -m tools build
build/objdiff-cli.exe report generate -p . -o build/hud-touch-region-objdiff.json
```

The recorded evidence pins both target hashes. Game totals become
73 of 8,045 functions and 1,120 of 918,742 code bytes; game data remains
zero matched bytes. The three retained ASprite research candidates and
GOT infrastructure contribute no matching credit.

```text
OK _ZN10HudElement14getTouchRegionEv: 18 bytes at 0x2ba8b9 (compiled and linked)
SHA256 f0edec67440c45e49f5114b84c97646a49d53bab233f895494d72f422cd6e3a9
OK _ZN10HudElement13SetElemRegionEffff: 12 bytes at 0x2ba8cd (compiled and linked)
SHA256 cb78cad0a2cd859ba02683ba811d6a463a90a10767a49b6749eab062a0f42614
```

Objdiff 3.8.1 reports 100 percent for both complete raw object functions.
The normal retail verifier separately confirms the full linked bytes.
