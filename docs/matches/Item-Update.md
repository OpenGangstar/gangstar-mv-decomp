# Item::Update(int) bounded research

Candidate 2's exact LF source is preserved at `nonmatching/meta/ItemUpdate.cpp`.
The original compiler input was `src/game/meta/ItemUpdate.cpp`, producing
`item-update.o`. The preserved source has no active verification unit.
Game-code, data, dependency and completion credit are zero.

## Provenance and comparison

Miami Thumb value 0x3226d1 selects 272 bytes with SHA-256
94e5e8086cd759b1b0b9bb3bfa2872a0b2a936eff60e4703715240fc319a9a5e.
The [pinned WCH reference] is matched at 0x2fc749 and covers 264 bytes.
It shares the mangled name and supplies an algorithm lead. Miami's guard,
kind and timing are independently verified. The function database records
exact WCH Git blobs and the retail extent hash.

GCC 4.4.0 used these flags for all three material candidates.

```text
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing
```

The 13 frozen native dependencies pass the default external-call validator.
The original objects pass relocation-class checks. The diagnostic reference
matches the selected retail bytes, with the required Thumb mapping and no
relocations. The percentages compare unresolved originals against that
retail reference. Complete linked verification is absent.

| Candidate | Source shape | Selected bytes | Raw objdiff | GCC stderr bytes |
| --- | --- | ---: | --- | ---: |
| 1 | Original visibility order, unchanged host retry | 272 | Unavailable | 605 |
| 2 | Hidden/show branch first | 272 | 90.85345% each side | 0 |
| 3 | Explicit failure return before show | 272 | 90.85345% each side | 0 |

The initial GCC invocation exited 1 with 2,462 stderr bytes from a Cygwin
fork failure and no object. One unchanged invocation, with a separate output
path, generated candidate 1. Candidates 2 and 3 produced byte-identical
full ELFs and selected slices. The raw comparison used candidate 2.

| Evidence | SHA-256 |
| --- | --- |
| Candidate 1 source | 363502971b2f9262f99494bc87eea58ce7eaf11576e740b213435b1b11030f2b |
| Candidate 1 original ELF | 4a5007e5d3cc9a328b2594aa06781c0eac9841f5984ef5de0f797524adf1872d |
| Candidate 1 selected bytes | cbb0b0ace8108f8d191655d4ec6d46b146f16456a14e1263f36370d0f15abe0e |
| Candidate 2 source | 5625936fcd21bc6d645ac416880d0f48e235a69c6db6d06d01f986747e0796e1 |
| Candidate 2 original ELF | 9e887cb1c171d7157f99431118aedf9aeaf598767e19363226d1c310598a26f6 |
| Candidate 2 selected bytes | 842ee61228487decde075ad9473f492a57e2d30da9c6be46d51354d11c0ac7be |
| Candidate 3 source | 212a1773505568d6e02e2f82483d3340f58cfd98a006ed44e2b6cee982f41350 |
| Candidate 3 original ELF | 9e887cb1c171d7157f99431118aedf9aeaf598767e19363226d1c310598a26f6 |
| Candidate 3 selected bytes | 842ee61228487decde075ad9473f492a57e2d30da9c6be46d51354d11c0ac7be |
| Retail reference object | f96838e869987ed41fc828b1c1f82b3ead0411e98bec069cf1931566d59e61be |
| Raw comparison JSON 1 | f1d07a6ccbc02caad55e4a04fdd7d4c56119fe5d23f1926f8b9f84091b6aea5d |

## Remaining differences

1. The earliest differing nonrelocation byte is +0x1a. The ordered less-or-equal
   helper is in place at +0x9a, but the candidate show call is at +0x106 and the
   retail show call is at +0xa4. The greater-than and hide sites also remain shifted.
2. Both candidates keep the 272-byte extent, two virtual dispatch roles, and
   25,000,000.0f literal at +268. Eleven of 19 direct call sites agree in identity
   and offset. The explicit return in candidate 3 preserves the same compiler result.
3. Ghidra's graph covers 160 bytes. Full live memory and the retained listing
   pin the real 272-byte extent. Complete class declarations, enum names and
   translation-unit ownership remain unresolved.

[pinned WCH reference]: https://github.com/OpenGangstar/gangstar-wch-decomp/blob/69988911f45f44aa0abe5305ed57be7161e1d984/src/game/meta/Item.cpp#L280
