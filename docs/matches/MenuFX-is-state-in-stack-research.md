# MenuFX::IsStateInStack research

The selected game function is pending at Miami Thumb 0x3b0b6d and unclaimed by address or symbol in the 126-unit, 219-row integration. Live address 0x3c0b6c covers the complete 50-byte function and all 25 instruction starts. Ghidra memory, retained listing and pinned retail ELF agree. There is one external entry-point reference, no attributed caller, no calls in the body, no local literal and no relocation. The ordinary default unit omits external bindings.

The function loads the signed stack size at MenuFX+280 and returns false if the size is nonpositive. Only then does it load the element array at +276. It checks index zero first, then increments an integer index and bounds it against the original count. Each entry is a four-byte State pointer, compared for identity with the argument. The Thumb instructions return 0 or 1. A null argument is allowed by the comparison, and array storage is needed only for positive counts.

The complete 104-byte MenuFX C2 constructor confirms word initialization at +276, +280 and +284, with a subsequent byte at +288. Its Ghidra function graph covers 94 bytes and the pinned full ELF/live-memory read includes the remaining bytes. The complete 28-byte native GetCurrentState independently uses +280 as a signed count and +276 as a pointer array, indexing the last pointer at four-byte stride. The candidate describes only the consumed two-word prefix.

Pinned WCH config/functions.tsv lists a unique same-mangled matched game helper at 0x3ecac5, 48 Thumb bytes. Its complete ELF bytes and Git provenance were checked. WCH src/game/rendering/menufx.cpp:762 supplies the readable pointer-membership loop. The two-byte size difference is measured and the source remains a candidate until compilation.

## Original objects and raw comparison

Both single GCC 4.4.0 invocations exited zero under the same eleven default flags. C1 had empty streams and emitted 50 selected bytes. Its sixteen byte differences are in the loop setup and body: the original advances a pointer, whereas retail uses a stable base and a scaled index. C2 explicitly split the first read from the recurrence. It retained the pointer induction, added a single-element check, and emitted 56 selected bytes. Both preserve the signed positive count guard, ordered pointer identity checks and boolean return. C2 stderr contains one internal Cygwin fork diagnostic. The parent completed with a pristine object, with no external compiler retry.

Three GNU commands produced the independent 50-byte retail reference. Each reference stage had zero whole-ELF relocations. The section's exterior halfword `c046` is outside the selected symbol and uncredited. The final reference SHA-256 is `005d7c78d0a4762c27c5d230420c353fe7ef0ec040c0872484275488be7af13e`. Two actual objdiff invocations scored **80.0% on both sides for C1** and **37.52% on both sides for C2**. All five raw diagnostic commands exited zero with empty streams.

C1 is the inactive archive at `nonmatching/ui/MenuFXIsStateInStack.cpp` (Git blob `5e104bc07f57fdd641ff67f5487c80adcb48a838`). The actual C1 compiler input was `src/game/ui/MenuFXIsStateInStack.cpp` with identical LF bytes. Both actual sources and tool evidence remain preserved.

| Candidate | Selected bytes | LF source SHA-256 | Original ELF SHA-256 | Raw report SHA-256 |
| --- | ---: | --- | --- | --- |
| 1 | 50 | `0edc80957d7f3a7889bd1f57ad8453da8110283bf84f3f863fbc93acad7cb0ca` | `a94fd31f1217539d97dfa23587f9c0f8d9be6c6fccdb5c4eb52aa45357c33dd6` | `6039ca03d29ae12c53844ec590b6b83e454bc632d14a06be081228f8dfedd4f2` |
| 2 | 56 | `5cdbc3be969a8c7c29515259c3aae30fa869971f1752df569209a042c22aa380` | `7866a2c0d7fe859ec3353c5eb07afd58bbf5a70af59ef3029f4b0b55c69ae80d` | `aa90d97333589ff12ad92f49ff13eee99b6b0be85f86e597c6e6ded053a4527c` |

To compile the archived source from the repository root, set `ARM_EABI_GCC` to the pinned legacy ARM GCC 4.4.0 executable and make its runtime DLLs available on `PATH`.

```sh
mkdir -p build
"$ARM_EABI_GCC" -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -c nonmatching/ui/MenuFXIsStateInStack.cpp -o build/menufx-is-state-in-stack.o
```

Linked and production verification were unattempted. The research archive contributes zero game, data, dependency, or complete-unit credit.

## WCH Git provenance

All entries are from `69988911f45f44aa0abe5305ed57be7161e1d984`.

| Relative path | Git blob | SHA-256 |
| --- | --- | --- |
| `config/functions.tsv` | `914b980d90c56e53668dc27190ba6476e1e9a932` | `47fa40285d96ca8f515d0b718f15ea3c13dcdced48e9f67ce6090adf81e69603` |
| `config/matches/renderfx-animation.json` | `0b221087763b7a581ab2cf2c8cf84a11b0d3064e` | `b9068dc67335e0299550ef5fa01fa15b2e359dea36fbb32e4fc6e34a38b5ffde` |
| `src/game/rendering/menufx.cpp` | `d325dd177a4493333c4cd7456ff1dc316652ac80` | `c88f444a5feacfcf61b15ef0c6ed57b5f8572a39e1d686b1945b5df5ae6a8a4f` |
| `src/game/rendering/RenderFX.h` | `c42af178c0bed5eb05f1aa6d70487c07d062098b` | `95ba719b6a69f0e381f4f036f3b70ac1ba1c6be1cd48a6f701f11a49b2dc41ba` |
