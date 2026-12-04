# Inactive OptionGameSettings GotFocus research

Miami has 132 selected Thumb bytes at `0x35aa45`, SHA-256
`140ceda89f2716c69ee8c73c14f98864dd7d39a7f32bad177f49c8d77da420d6`.
Full live Ghidra evidence verifies all 57 instruction rows, nine direct call
positions and the primary focus vtable slot. WCH has the same matched symbol at
Thumb `0x2e8b75` for 158 bytes. The source lead is
`src/game/ui/MenuState.cpp:966` at WCH commit
`69988911f45f44aa0abe5305ed57be7161e1d984`, blob
`b3dd3048f14010327e6b804a5927d6ace2bc2718`, with the retained WCH MIT notice.
The source uses only the proven MenuManager table at +488, its signed
count at +492, and unadjusted inherited receiver views. Complete original
class definitions, typedefs and original compiler options remain unproved.

Miami keeps page count 2 and invokes the discarded cheats-unlocked query only
when the game-loaded query is nonzero. Its widget indices are 1, 18 and 28.
Both lookups and setup evidence retain the signed count checks and actual null
fallback, while the C++ source models valid installed UI storage.

| Probe | Selected bytes | Canonical call sites | Tested change |
| --- | ---: | ---: | --- |
| C1 | 148 | 11 | WCH adaptation with established eleven flags |
| C2 | 134 | 9 | Same C1 source with `-fno-reorder-blocks` |
| C3 | 148 | 11 | Explicit guarded arrow-pointer materialization with C1 flags |
| C4 | 134 | 9 | Exact C3 source with the already exercised C2 options |

C4 keeps both observed improvements on the same original object. It retains
C2's single arrows-listener/load-query path and reproduces retail's positive-arm
load into r6 and r6-to-r0 copy. Relative to C2, only four bytes change in the
complete original ELF. Two reorder the independent zero writes on the null
edge, and two establish the native positive-arm register operations. The
section, symbol and relocation tables are identical.

The first retail difference is still +0x36. C4 compares before null
initialization, uses BGT to the positive load and an unconditional jump out of
the null arm. Retail initializes r6 earlier and uses BLE to a shared merge,
then copies to r0. C4 keeps the optional query inline, while retail reaches a
cold tail past the return and branches back. The nine canonical relocation
roles are correct and validated, but only the first four occupy retail
positions. Seventy-eight offsetwise byte differences remain after masking the
16 bytes of common canonical call sites. That count includes bytes displaced
by control-flow changes. C4's two-byte `c046` is exterior section padding and
is excluded.

C4 is preserved because it ties C2 in extent, call count and offsetwise
comparison, and adds exact native register opcodes within the arrow path.
No raw objdiff, normal link or production verification was performed for this
target. Match and data credit are zero. The original C4 ELF is
`191ce31a856452bfb2758790e98ee3f7e7752a05bca4ce21a7257825776b4711` and its selected body is
`ad4d75edac78dd1f8c2a94cb8f450c3eae708eb5825f9c3edf14980fc9e6aba0`.

For the same isolated GCC 4.4.0 probe, the exact option order is:

```text
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -fno-reorder-blocks
```

The preserved source is byte-identical to the actual C3-input pathname compiled
for C4. The private machine handoff pins the exact absolute argv and toolchain,
the compiler original, all four artifact sets and the WCH provenance.
