# StreamReader string helpers

The isolated GCC object and the stock original-address link match all
three selected Miami Thumb functions in
`libGangster2.so` (SHA-256
`ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21`).

| Function | Thumb value | Selected bytes | SHA-256 |
| --- | ---: | ---: | --- |
| `StreamReader::readString` | `0x2817e5` | 112 | `280476113bd8c1ef643a4bad053f66b3615a6ccf8005436e7db4e4caef9ae405` |
| `StreamReader::writeString` | `0x281855` | 50 | `d90788c3132f2c78dde3417cfcc546d795376eb0efc61521f0ae2cf3a89e014e` |
| `StreamReader::readStringEx` | `0x281889` | 34 | `bd62de353186ccbb2b5359a39e6a7e6578d496bae52a34b241d1ae70342bfe05` |

## Source and observed ABI

The [reconstruction](../../src/game/persistence/StreamReaderStrings.cpp)
adapts `src/game/persistence/StreamReader.cpp`, `StreamReader.h` and
`IStreamBase.h` from West Coast Hustle commit
`69988911f45f44aa0abe5305ed57be7161e1d984`. The retained WCH GCC 4.2.1
linked bodies match their own retail spans, respectively 128, 58 and 32
bytes. The WCH provenance manifest pins the six source, configuration and
license Git blobs, the compiler original, linked ELF, map and retail image.
WCH Ghidra was unavailable during capture. The Miami instruction and ELF
evidence establish the Miami addresses and lengths.
[WCH license](../../src/game/rendering/WCH-LICENSE.txt)

Miami passes the stream in r0, the string pointer in r1 and the unsigned
64-bit length or capacity in r2:r3. The virtual calls load the stream vptr
through r0. This register use and the WCH declarations support static
methods and correct the implicit receiver shown by Ghidra's
`__thiscall` signature. Relative to the vtable address point after its
two header words, `IFileStreamGlf` has read in slot 5 (+0x14) and write in
slot 6 (+0x18). The source models only that seven-slot interface prefix.
The uppercase `FileStream::Read` API is separate from this virtual read.

`readString` reads a four-byte unsigned prefix, limits the payload read to
the smaller of the prefix and unsigned `capacity - 1`, writes a terminating
zero and returns whether capacity exceeded the prefix. That subtraction
wraps at zero capacity. The method ignores the return values of both reads.
`writeString` writes the low 32 bits as a four-byte prefix, passes the
complete 64-bit payload length to write and returns true. `readStringEx`
compares the 64-bit count returned by read with the requested length. The
`bool` spelling follows WCH and the observed 0/1 return in r0. The mangled
names do not encode these return types. The capture includes entry and
instruction references. It does not establish caller handling of zero
capacity or failed reads, the complete class layouts, or the original
translation-unit, exception or unwind metadata.

## Compiler object and verification status

The first GCC 4.4.0 invocation used the following flags and finished with
exit zero, empty stdout and stderr, a signalled driver and zero active
processes in its Windows Job.

```text
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
-mtune=xscale -fno-strict-aliasing
```

The untouched 1,548-byte object contains three distinct Thumb sections and
zero relocations. All 196 selected bytes match retail. The write and
explicit-length read sections each contain two additional alignment bytes
(`c0 46`) outside the named symbol. Both halfwords also match retail. The
four padding bytes, vtables and virtual callee bodies earn zero credit.

The stock GNU link used the unchanged GCC object as its only input to the
repository's default linker script. It produced a 3,244-byte ARM EABI5
executable and placed the three Thumb selections at their retail addresses.
The three sections contribute 196 selected bytes and four compiler alignment
bytes. The read-only executable LOAD covers virtual addresses
`0x281000` through `0x2818ac` (exclusive), including the ELF headers and
zero-filled space before the first section. The read/write GNU stack header
has zero file and memory extents. The ELF has no other nonempty allocations
and no relocations. The linker exited zero with empty streams, a signalled
driver and zero active Job processes. The independent review verified all 44
protected inputs and all six retained outputs.

## Actual Objdiff comparisons

Objdiff compared the untouched GCC object and the unmodified stock linked
executable against the same retail reference object. Every function scored
100% on both sides of both comparisons. The reports cover all 196 selected
bytes per side in 98 Thumb instruction rows, split 56 for `readString`, 25
for `writeString` and 17 for `readStringEx`. The independent review checked
reciprocal symbol pairing, whole instruction coverage, operand and opcode
records, and the direct branch destinations.

The first diagnostic runner stopped after the raw command completed. The
report uses protobuf's omitted default for ADC opcode zero at
`readString+0x2c`. The original also has a fourth `$t` mapping symbol in
its empty default `.text` section. The corrected verifier checked both
against the exact instruction and section ownership. It read the retained
raw report and reused the same retail reference object. The continuation ran
only the remaining linked Objdiff command. The original `STOPPED` receipt,
raw report and reference artifacts were preserved.

The pair spent one assembler call, four objcopy calls and two Objdiff calls.
All seven drivers signalled with zero active processes in their Windows Jobs.
The prior run preserved 100 protected inputs and 31 outputs. The continuation
preserved 140 protected inputs and seven outputs.

The raw report is 46,989 bytes and the linked report is 47,334 bytes.
The V8 cohort diagnostics audit verified that the production compiler
object and linked executable are byte-identical to the files used in
those two comparisons. This binds the prior reports to the production
artifacts. No StreamReader Objdiff command ran in the V8 cohort.

## Production V8 record

The 173-unit retail record passed with 250 verification symbols. It
preserved all 170 predecessor units and added six functions totaling
448 game-code bytes. The registered StreamReader unit contributes only
its three selected functions, totaling 196 bytes. The four alignment bytes
outside those functions earn zero credit. The local catalogue reports
247 matched functions and 27,430 matched game-code bytes (2.99%).

The record reproduced `StreamReaderStrings.cpp` at the pinned source
hash and both complete artifacts from the original comparisons.

| Production artifact or receipt | Bytes | SHA-256 |
| --- | ---: | --- |
| `StreamReaderStrings.cpp` | 2,141 | `f01c175381793740ef5006f16b96c0799b2dc5b54faabd80e351175d8ae6b29d` |
| `stream-reader-strings.o` | 1,548 | `2587f8c5da77f3cb2612c624326e01c8b094b6fc2433c90783905f0dc0db5f7d` |
| `stream-reader-strings.elf` | 3,244 | `68c83d1e81540a7dfc58dd218b1e138fea95f3fad180449b3fac58ffe59041db` |
| V8 `terminal.json` | 1,393,426 | `5fb6893d4a0e6f6e35b78da74a9524d686dd4514263d1db7faabcc0b8c3d2035` |
| `record-generated.json` | 1,656,109 | `a0d4de9b97a7c06f534b08e2277e23a1bda50741789afe7f4b94a33503beb512` |
| `report.json` | 2,739,520 | `464013c2f6d04c00ce982f1454667eecf9b0f47ddc4fec4ff135dd6e08d08e99` |
| `independent-string-hud-persistence-record-v8-v2-review.json` | 327,101 | `08abff2639253eae953271843ffc7649fa83d31ec8c297877b77a33f20c919ea` |
| `independent-diagnostics-review.json` | 12,711 | `3db4e67bd5d5be575275ff83bd099ab7b2418733a7b4caf394bfcced95c3c845` |

The full regression suite passed all 756 tests with zero skips. The canonical
173-unit retail rebuild passed with unchanged recorded evidence and report
SHA-256 `464013c2f6d04c00ce982f1454667eecf9b0f47ddc4fec4ff135dd6e08d08e99`.
Its independent review is
`3d8e0b660d74571dae4110a124981617fd8d7770f291b772b0cd1b9fddfe3680`.
The installed replay passed with `retail=None`, reproducing all three cohort
compiler objects and ordinary linked images byte-for-byte. Its terminal receipt
is `f739c219ea1cbf5548b16c941d763db88e2d1da4344f1ecbbb765fec31f65ee1` and
its independent review is
`95aee12148b240e40f35a3d4a704c8ecfab6e41fe317dddf4be66b8f8a5c1eab`.
The guard covers Python opens and recognized explicit native path operands;
it does not claim an operating-system filesystem sandbox. Clean-clone
verification and exact-commit CI remain pending.

To reproduce with the configured toolchain and your pinned Miami library:

```sh
python -m tools --baselib path/to/libGangster2.so build
objdiff-cli diff -p . -u stream-reader-strings -o build/android-arm/stream-reader-strings.diff.json
```

The registered Objdiff unit compares the original compiler object with
the generated reference. The build verifies the normal linked bytes at
their original addresses.

## Ghidra comments

The three Miami function-entry comments now record the static ABI and
observed behavior, with qualifiers for inferred types and partial layouts.
Readback confirmed that the previous comment text was preserved. Function
types and signatures were left unchanged. The readback verifies the open
Ghidra project state. A project save was not verified.

## Retained evidence

Paths in this table are relative to the ignored
`build/stream-reader-research-20261211/` directory.

| Local artifact | SHA-256 |
| --- | --- |
| `complete-context-mcp.json` | `d206d7527fc84d88a6fcced097ae88ae8e77e83029cfb0d89d471c9956d5b974` |
| `primary-mcp-v1.json` | `4deb4f5b10e2dc2c43115821a02d2b9167d0ca8afc1b534504c2e5b00e7d0fb2` |
| `related-mcp-v1.json` | `66db7e4180f1bdd4d5fab90397cd6ec1d9b1650128cbe43999651556f8057e33` |
| `retail-vtables-v2.json` | `26e4bd7fd66bb1c4d9d409d08cc97bb45407779cf381145a7097cae53d062935` |
| `restarted-mcp-confirmation.json` | `97cfa3c5d1cbe2683d0bbc083b8d2eca3bc470ec9fa1d130dc89ee3c76429193` |
| `wch-provenance.json` | `5982696d8eba34497a1ebf55fc6de524dacf3a89f5d9445fb0afedaf24569e9c` |
| `wch-mcp-availability.json` | `9b25e8544796f56080cb60c3d7f0b6ac53eb81e557398840eeca90c2eac57e9a` |
| `candidate-1/StreamReaderStrings.cpp` | `f01c175381793740ef5006f16b96c0799b2dc5b54faabd80e351175d8ae6b29d` |
| `candidate-1/native-output/stream-reader-strings.o` | `2587f8c5da77f3cb2612c624326e01c8b094b6fc2433c90783905f0dc0db5f7d` |
| `candidate-1/native-output/terminal.json` | `1648f82dee82f1eb86b0d6619e82122c608859b24f7ddd42a56e23db53617684` |
| `first-object-pure-audit.json` | `6afb15df6d30e6006058c9460688e894f4dcc8189eda153dfcbf6f66282f59e1` |
| `normal-link-v1/independent-original-audit.json` | `eb2dec4ba201ea8e35298561610700edef569bb975b1b701b79bff243445f937` |
| `normal-link-v2/native-output/stream-reader-strings.elf` | `68c83d1e81540a7dfc58dd218b1e138fea95f3fad180449b3fac58ffe59041db` |
| `normal-link-v2/native-output/terminal.json` | `88f5ee4184d116937957d02b1491acb94984cc047d2732d28d39abfe8f6348f1` |
| `normal-link-v2/native-output/linked-proof.json` | `b62cfc392ed4a3cbe487b206ca9e754730e97a3e788e89c7d56a1d266cd7d45b` |
| `normal-link-v2/actual-link-review.json` | `fbdea7dbab14ba95a92adf6286f184200b95c65472e195a1aa9ee0a10387932b` |
| `confirmed-ghidra-comments.json` | `225ad821f3792fdd7a29811d2e97c5f15d5a1709fa997d69e41cf723a1880d68` |
| `actual-objdiff-plan/v2/native-output/objdiff-raw.json` | `77c1c14e0913542f8fe18d3150ae448f9e14bc1d5c4380752e162e1582e2da19` |
| `actual-objdiff-plan/v2/native-output/terminal.json` | `88954a42fdbf59bb0e3221c84835d2979377ef0c102ef8b049ebbd5ceeca2532` |
| `actual-objdiff-plan/v2/continuation-v1/actual-raw-review.json` | `aeb0fed35b2a8ba9e03535fdd61e75f8161998ff0a3094440d74e101b3c9bd82` |
| `actual-objdiff-plan/v2/continuation-v1/native-output/objdiff-linked.json` | `653fefae7b3824592a82c5c007e6b1d3f094870dda1cc61ca64f1cf36a9fc147` |
| `actual-objdiff-plan/v2/continuation-v1/native-output/terminal.json` | `ce35f57892b4cadd38ecdb648cef494c078da6a734d80a22af0d7bef2f3704b4` |
| `actual-objdiff-plan/v2/continuation-v1/independent-actual-pair-review.json` | `d10e1d8fb4402b6a6f1e033734e8cf0a76db42cc543d25a312e25563ff3850af` |
