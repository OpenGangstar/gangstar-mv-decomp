# TargetMarker initialization

Reference source is gangstar-wch-decomp commit
69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/hud/TargetMarker.cpp and TargetMarker.h. The cross-game database
identifies the matched WCH function as an exact bytes_and_symbol
counterpart. Reference license remains in src/game/rendering/WCH-LICENSE.txt.

Ghidra MCP on port 8084 inspected the pinned Miami SHA-256
ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21.
The retail Thumb symbol is 0x2bf055. With Ghidra's 0x10000 image base,
its eight-byte body occupies 0x2cf054 through 0x2cf05b.
MCP retrieved its exact instructions and bytes, body boundaries,
decompiler guidance, signature, calls and references at each instruction.

The function stores its ASprite pointer and two int arguments into object
words at offsets 0, 4 and 8. It makes no calls and has no string, global,
jump-table, literal-pool, vtable or stack references. Instruction alignment
is two bytes and object stores expect four-byte alignment.
Two direct callers are the MiniMap constructors at Ghidra 0x2cbeb4 and
0x2cbf7c. No other incoming references beyond the external entry and those
two calls were reported.

Both related TargetMarker constructors were inspected at Ghidra
0x2cf024 and 0x2cf038. Their later fields differ from WCH: Miami writes
a true byte at offset 16, while WCH's enabled member follows its offset
fields. The transferred source therefore models only the three init words.
The complete class size, remaining fields, coordinate semantics and later
storage layout remain unresolved. The void return follows the reference,
while the parameter types are encoded in the original mangled symbol.

The configured target-marker-init unit uses the established GCC 4.4.0
ARMv5TE Thumb flags. The source has no assembly or output patching.
The original annotated listing is retained. This isolated body earns
eight game-code bytes and zero data or full-unit completion credit.

Both record and build report:

```text
OK _ZN12TargetMarker4initEP7ASpriteii: 8 bytes at 0x2bf055 (compiled and linked)
```

Objdiff CLI 3.8.1 reports 100.0 percent. All previously configured worktree
matches remain verified. Ghidra observations are retained locally in
build/targetmarker-mcp.json. No database writes were performed by this worker.
