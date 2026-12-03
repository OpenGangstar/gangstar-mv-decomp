# MenuFX::IsStateInStack verified match

The selected game function at Miami Thumb 0x3b0b6d was pending and unclaimed by address or symbol when captured in the 126-unit, 219-row integration. Live address 0x3c0b6c covers the complete 50-byte function and all 25 instruction starts. Ghidra memory, retained listing and pinned retail ELF agree. There is one external entry-point reference, no attributed caller, no calls in the body, no local literal and no relocation. The ordinary default unit omits external bindings.

The function loads the signed stack size at MenuFX+280 and returns false if the size is nonpositive. Only then does it load the element array at +276. It checks index zero first, then increments an integer index and bounds it against the original count. Each entry is a four-byte State pointer, compared for identity with the argument. The Thumb instructions return 0 or 1. A null argument is allowed by the comparison, and array storage is needed only for positive counts.

The complete 104-byte MenuFX C2 constructor confirms word initialization at +276, +280 and +284, with a subsequent byte at +288. Its Ghidra function graph covers 94 bytes and the pinned full ELF/live-memory read includes the remaining bytes. The complete 28-byte native GetCurrentState independently uses +280 as a signed count and +276 as a pointer array, indexing the last pointer at four-byte stride. The candidate describes only the consumed two-word prefix.

Pinned WCH config/functions.tsv lists a unique same-mangled matched game helper at 0x3ecac5, 48 Thumb bytes. Its complete ELF bytes and Git provenance were checked. WCH src/game/rendering/menufx.cpp:762 supplies the readable pointer-membership loop. The two-byte size difference is measured and the source remains a candidate until compilation.

## Original and normal verification

The first two source probes retained the default flags and emitted 50 and 56 selected bytes. They measured 80.0% and 37.52% on both sides respectively in the original raw comparisons. The earlier source attempts, exact inactive source and receipts remain preserved in the separate research record.

The third compiler invocation used the original C1 source bytes at the original path with only `-fno-ivopts` added. [GCC 4.4.0 documents](https://gcc.gnu.org/onlinedocs/gcc-4.4.0/gcc/Optimize-Options.html#index-fivopts) this option for its tree induction-variable pass. The resulting 996-byte ELF restores the stable-base scaled-index loop and reproduces all selected 50 Thumb bytes. GCC printed three internal Cygwin child-fork diagnostics before returning zero with the expected original. This measured per-unit setting does not establish the shipping flags.

The default no-binding link places the selected bytes at 0x3b0b6c, with Thumb entry at 0x3b0b6d. A two-byte alignment NOP `c046` is outside the symbol at 0x3b0b9e. The complete loaded section is therefore 52 bytes, of which only 50 are selected for credit. The whole original, normal and independent reference ELFs have zero relocations. Raw and linked objdiff both scored **100.0% on both sides**. All six normal diagnostic commands exited zero with empty streams.

| Artifact | SHA-256 |
| --- | --- |
| Compiler ELF | `7774c0571d1afa6351e9fb3eee04c47c3d9dc33245b4406bf6687cd5d34dda9f` |
| Normal linked ELF | `12524ec0fc20d68fba5b4a367683acb5dbc1231a041a993bebbb0349f742e5b8` |
| Independent retail reference | `005d7c78d0a4762c27c5d230420c353fe7ef0ec040c0872484275488be7af13e` |

To reproduce the original object from the repository root, set `ARM_EABI_GCC` to the pinned ARM GCC 4.4.0 executable and make its runtime DLLs available on `PATH`.

```sh
mkdir -p build
"$ARM_EABI_GCC" -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -fno-ivopts -c src/game/ui/MenuFXIsStateInStack.cpp -o build/menufx-is-state-in-stack.o
```

The coordinator full 131-unit retail record and rebuild pass. An independent six-command replay without loading retail reproduces both original and normal linked containers. Only the selected 50 bytes contribute code credit; exterior alignment and dependencies receive none. Clean-clone and publication results are recorded in the pull request.

## WCH Git provenance

All entries are from `69988911f45f44aa0abe5305ed57be7161e1d984`.

| Relative path | Git blob | SHA-256 |
| --- | --- | --- |
| `config/functions.tsv` | `914b980d90c56e53668dc27190ba6476e1e9a932` | `47fa40285d96ca8f515d0b718f15ea3c13dcdced48e9f67ce6090adf81e69603` |
| `config/matches/renderfx-animation.json` | `0b221087763b7a581ab2cf2c8cf84a11b0d3064e` | `b9068dc67335e0299550ef5fa01fa15b2e359dea36fbb32e4fc6e34a38b5ffde` |
| `src/game/rendering/menufx.cpp` | `d325dd177a4493333c4cd7456ff1dc316652ac80` | `c88f444a5feacfcf61b15ef0c6ed57b5f8572a39e1d686b1945b5df5ae6a8a4f` |
| `src/game/rendering/RenderFX.h` | `c42af178c0bed5eb05f1aa6d70487c07d062098b` | `95ba719b6a69f0e381f4f036f3b70ac1ba1c6be1cd48a6f701f11a49b2dc41ba` |
