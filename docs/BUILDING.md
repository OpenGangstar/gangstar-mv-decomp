
# Build and verification

## Toolchain

The checked probe uses NDK r4b GNU GCC 4.4.0 and GNU binutils 2.19. It
matches with ARMv5TE Thumb flags on the ARMv7-A retail target. This proves
the selected compiler and flags for that probe. Other units need their
own verification, especially ARM-mode or VFP code.

On Linux x86-64, use the checksum-pinned installer in
`config/toolchain/setup-linux.sh`. It installs the ARM toolchain under
the directory you supply and prints its bin directory. The host must
support 32-bit Linux programs.

For Windows, extract [Google's NDK r4b Windows archive](https://dl.google.com/android/ndk/android-ndk-r4b-windows.zip)
(SHA-256 `b6b859e18efa560fa7c6c84e9f9b7c21de360dadb365be8f100d810147728ed4`).
Put `build/prebuilt/windows/arm-eabi-4.4.0/bin` on `PATH` along with
32-bit Cygwin's `cygwin1.dll`, `cygz.dll` and `cyggcc_s-1.dll`.
See the [reference project's runtime setup](https://github.com/OpenGangstar/gangstar-wch-decomp/blob/69988911f45f44aa0abe5305ed57be7161e1d984/docs/COMPILER-NOTES.md)
for archived runtime links. The 32-bit Cygwin driver can print transient
fork errors on modern Windows. Linux is the CI build environment.

Commands default to the `arm-eabi-` prefix for `gcc`, `as`, `ld`,
`objcopy` and `objdump`. Set `ARM_PREFIX` to a different executable
prefix or absolute prefix path if needed.

## Symbols, sections, and assembly

```sh
python -m tools configure
python -m tools disasm png_access_version_number
python -m tools fallback png_access_version_number
```

Generate the complete per-function annotated listing set with:

```sh
python -m tools disasm-all
python -m tools disasm-all --asm-root build/disasm-preview --limit 10
```

The default output is the ignored `asm/<area>/` directory, with a
`functions.tsv` index under `asm/`. Library components are placed under
`asm/libraries/<component>/`; unresolved functions use `asm/unassigned/`. Listings include original and
demangled names, symbol values and sizes, instruction modes, source-marker
evidence and objdump instruction lines. Bounded, address-qualified filenames
handle duplicate symbols and long C++ names on Windows. The symbol table
sets each function's instruction range, including aliases. Output includes
game and dependency functions. Gameplay-area labels and their evidence are
described in [Attribution](ATTRIBUTION.md). Generation requires `objdump` and `c++filt` from the
configured ARM toolchain. Rerunning updates generated files and the index,
and migrates unchanged, previously indexed `unassigned/` copies to their
assigned directories. Edited copies are preserved and counted in the output. Keep custom output paths
under ignored directories.

Use `--address 0x...` after the name when it is ambiguous. This takes
the ELF symbol value, including bit 0 for Thumb. Configuration writes
`files.tsv`, `symbols.tsv`, `functions.tsv` and `inventory.json` under
`build/android-arm/catalogue`. The files table is the ELF's `STT_FILE`
inventory. Local symbol rows record the preceding file marker where
available. That marker is evidence to cross-check before assigning
ownership. Global, weak and folded symbols need independent attribution.
The functions table groups symbols with the same start, size, instruction
mode and section index. Join its comma-separated `symbol_indices` to
`symbols.tsv` to see every name and binding for an extent. The
`local_file_markers` column lists the distinct file-marker indices
supplied by local members of that group. A single marker gives a lead
for reviewing its global aliases. An empty list gives no file evidence,
and multiple markers require resolving conflicting evidence. The table
does not assign ownership. Unsized entries remain visible in the symbol
table.

The retail `relocations.tsv` lists relocation virtual addresses, numeric
ARM types and referenced symbol-table indices. Its addend column holds
explicit RELA addends and is empty for REL entries, whose addends are
encoded in the relocated bytes. A rejected comparison names the first
overlapping relocation for inspection.

`sections/` holds file-backed allocatable sections. `.bss` is recorded by
address and size in the inventory. The fallback command reassembles a
symbol's retail bytes with their ARM mapping symbols and links the
result at its original virtual address. Treat it as an address-pinned
fallback. PC-relative dependencies still refer to the original layout.
Generated binary slices, assembly and objects stay in the ignored build
directory.

The verifier checks file-backed symbols in individual sections with
deterministic placement, and rejects relocations touching those symbols.
It does not verify relocated pointers or imports, whole-library linking,
or `.bss` placement yet. objdiff 3.8.1 supports the ARMv5TE probe objects
and rejects objects tagged ARMv7. The exact-byte verifier provides the
match decision.

## Progress and ByteMatch

Code coverage uses the size of `.text`. Data coverage uses `.rodata`,
`.init_array`, `.data.rel.ro` and `.data`. Padding, unnamed bytes and
dependencies stay in the denominators until a reviewed classification
supports a narrower view. Function coverage counts distinct sized
function extents. Assembly fallbacks earn zero credit.

The local progress file reports verified linked bytes at retail addresses.
Its scope is `retail_library_including_dependencies`, and the current
`verified_probe_functions` count describes the libpng compiler probe.
This count supplies no game-code completion claim. Build, record and CI
commands remove previous report and progress files before verification,
so a failed run cannot leave the preceding result available for upload.
The objdiff report reserves its complete fields for complete original
compilation units. It publishes one coverage bucket until attribution
supports original-unit reporting. CI rebuilds against expected hashes
recorded after a verified retail run. Only the report JSON is uploaded
under the `android-arm_report` artifact name. ByteMatch reads it from
successful default-branch pushes once the GitHub repository is registered.
See [ByteMatch setup](https://bytematch.dev/docs/getting-started).
