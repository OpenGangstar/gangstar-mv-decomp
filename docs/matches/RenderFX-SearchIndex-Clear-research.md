# RenderFX::SearchIndex::Clear research

Miami Thumb symbol `_ZN8RenderFX11SearchIndex5ClearEv` at `0x3b2649`
contains 118 code bytes. Ghidra MCP memory, all 57 instruction starts,
both calls, and the retained retail listing agree. The source uses two
native Thumb helpers, with no literal data, GOT access, or virtual call.
The observations describe the consumed storage prefixes.

The matched WCH counterpart at `0x3ee721` contains 180 selected bytes. Its iterator
algorithm is the source lead from `src/game/rendering/menufx.cpp` and
`RenderFX.h` at commit `69988911f45f44aa0abe5305ed57be7161e1d984`.
Miami uses an eight-byte hash table header, 32-byte buckets and a list
pointer at bucket offset 28. Native hash storage, constructors,
destructors and Init corroborate those fields. A bucket is empty if
its chain word is -2 or its hash word is 0xffffffff. Miami calls
`gameswf::destruct` for the list and `gameswf::hash::clear` for the hash.
The WCH version uses delete and long calls.

Both objects use the same eleven established ARM GNU flags, contain 118
selected bytes, and have the same two-byte alignment suffix outside the
symbol. Both contain two canonical call relocations to the verified
native targets.

| Source probe | Destruct call offset | Hash-clear call offset | Differing bytes | Raw objdiff |
| --- | ---: | ---: | ---: | ---: |
| WCH-style iterator, adapted for Miami | 0x26 | 0x34 | 57 | 71.40351% |
| Explicit post-destruction mask exit | 0x20 | 0x2e | 95 | 64.45614% |
| Retail | 0x48 | 0x22 | â€” | â€” |

The first probe is preserved in `nonmatching/rendering/RenderFXSearchIndexClear.cpp`. Its advance tail agrees
with retail from offset 0x54 through the end of the symbol. The principal
remaining difference is block layout. Retail branches to destruction
past the shared hash-clear exit. Both compiled probes put destruction
first. The second probe also changes register allocation and removes
the shared null-table retest on one path.

Raw comparisons used an independent, relocation-free and byte-exact
118-byte retail reference with Thumb mapping at offset zero. The bounded
first pass closes after two C++ probes with zero matching credit.


## Artifact provenance

To recompile the archived first source with GCC 4.4.0:

```sh
mkdir -p build
arm-eabi-gcc -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -c nonmatching/rendering/RenderFXSearchIndexClear.cpp -o build/renderfx-search-index-clear-research.o
```

This command produces an unresolved object and adds no active unit.

The pinned Miami selected SHA-256 is `62e45fae654d2052a7b3341421fbb7d3940e7beb189e694e1d140e5030d57071`. The selected WCH body SHA-256 is `8563087de4d0de5328e21a62fd3ea17fe9c595280345385c3cd45253e13feb3c`. The verified first LF source SHA-256 is `c30d4d772f5cf3ab38d7b74ae1213501f5311973eadb1f83584c3e074dcb7a2e` with Git blob `6f1ea40ef9ff257dcae5d2485e3c3f5e9efefa54`. The second LF source SHA-256 is `73611019ec4c1f0bd915d6b20104616105179ea2da64395a85d43e803e12524e`. Both original compiler invocations exited zero with empty streams and used GCC 4.4.0 flags `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`.

| Probe | Original ELF SHA-256 | Selected symbol SHA-256 | Raw objdiff report SHA-256 |
| --- | --- | --- | --- |
| 1 | `93c64639af5c550f87636a859a0776803e5ea419a19f2880e1f50a5b1b5d7bd6` | `ce90c6120943061c7c1166b2f69a64f0d45cd444d460d2a797905f5c09762c7e` | `a1da6949d35dc1a062b1119b895e0faa7ce30a58a6e0150b26e913464b95ed33` |
| 2 | `78b55a8807305bf1362038eb4f96ee77f32dbf36e9658a8048966d40acdcc929` | `abebc98c15f84c61ea68af2bf65735c4465110a8f3192e8211ff8b28cc2c6e1e` | `72dc09cca950760df1507df5c4aee0789a4fb9d63e8d805a0bd8e90679cff778` |

The raw diagnostic used three GNU reference-only and two actual objdiff commands. All five succeeded with empty streams. The normalized reference has SHA-256 `a62a8f9af9274bd70d4491d5c10b15cbc43372c98bd7e553128779ba460d1177`, Thumb mapping at +0, the complete 118 selected retail bytes and no relocations in its ELF. The two alignment bytes `c046` follow the selected extent. Both raw scores in the table are exact on the left and right. Linked matching was unresolved. The preserved source adds no active unit and earns zero function, code, data, dependency or complete-unit credit.

The archived C++ intentionally retains its exact verified LF compiler input, including one blank line at EOF. Its recorded source hash and Git blob include that line.
