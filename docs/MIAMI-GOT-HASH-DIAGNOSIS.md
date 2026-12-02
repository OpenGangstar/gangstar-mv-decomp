# Miami GOT hash growth and real dependency experiment

A normal GNU ld2.19 shared link now reproduces the entire14,000-byte GOT,
3,656-byte PLT, all3,497 GOT relocation identities, all310 dynamic import
identities, and both44-byte AnimObject constructor bodies exactly. This
is a bounded infrastructure experiment, not an integrated verification
unit or new source/data credit. Existing failed experiments are preserved.

## Reproducible read-only diagnosis

From the preserved worker1 worktree, run:

```text
python build/got-research/simulate_hash.py
```

The simulator reads the actual raw `.symtab` order from candidate5's
`global-seed.o`, `import-seed.o`, `constructor.o`, and `context.o`, plus
the recovered3,194-slot reference inventory. It models32-bit GNU BFD
hashing, head insertion, growth above3/4 occupancy, grouped rehash of
identical full hash values, and traversal. It invokes no compiler/linker.

Official GNU binutils2.19 sources establish the model:

* [bfd/hash.c](https://gnu.googlesource.com/binutils-gdb/+/refs/tags/binutils-2_19/bfd/hash.c)
  defines the hash, default4,051 buckets, resize and traversal behavior.
  Growth goes4,051 to32,749 at3,039 unique names, then65,521 at24,562.
* [bfd/elf32-arm.c](https://gnu.googlesource.com/binutils-gdb/+/refs/tags/binutils-2_19/bfd/elf32-arm.c)
  allocates global PLT/GOT offsets in one hash traversal at line10111;
  `allocate_dynrelocs` assigns each referenced global's next GOT offset.
* [bfd/elflink.c](https://gnu.googlesource.com/binutils-gdb/+/refs/tags/binutils-2_19/bfd/elflink.c)
  processes dynamic input symbols and can omit unreferenced DSO symbols
  from the final output table. A final retail symbol inventory therefore
  need not contain every name that participated in its linker hash table.

The input hash manifest is `build/got-research/hash-simulation-inputs.json`.
It records paths, lengths, SHA-256 hashes and official source URLs.
The ARM source was independently downloaded from the official tag, hash
`e6ee560c7b9860317d1d7cc659245372b62860c88fba03e084bf707231459210`.
All upstream source copies remain ignored local research inputs.

The baseline simulation predicts the exact14 wrong GOT word offsets seen
in the actual candidate5 link, including all seven adjacent pair swaps.
It ends at65,521 buckets after26,634 distinct names. Simulating all24
whole-object permutations gives14 mismatches in every case, so merely
putting the existing context object first cannot solve this discrepancy.
The complete24-case output is `build/got-research/hash-simulation.json`.
This is a model consistent with observed results, not instrumentation of
the original linker or recovery of its original input order.

## Real dependency inventory and general hypothesis

Miami's actual DT_NEEDED sequence is libc, GLESv2, GLESv1_CM, libstdc++,
libm, libdl, liblog, each with its `.so` suffix. The corresponding genuine
Android NDKr4b API8 ARM shared libraries already exist under
`games/gangstar-wch/toolchain/android-ndk-r4b/build/platforms/android-8/arch-arm/usr/lib`.
These are real dependency files, not synthetic symbol or slot containers.
This experiment does not identify the original game's exact platform
library versions or NDK release.

Their dynamic symbol inventories contain1,676 unique public names,
including1,342 names absent from the four candidate5 objects. Only11 of
those dependency names are themselves among the3,194 GOT reference names.
`build/got-research/dso-inventory.json` records each file's hash and complete
symbol order. The companion `dso-hash-simulation.json` records the cases.
Adding DSOs before or after unchanged objects still predicts14 failures.

A general partition changes growth timing: first declare all context
names outside the complete GOT-reference set, then process the genuine
DSOs in actual DT_NEEDED order, then the ordinary reference objects and
remaining GOT context. This crosses the24,562-name growth threshold before
new GOT references enter. The model predicts zero GOT-order mismatches.
The partition uses every reference uniformly, with no named pair, slot,
offset or byte-value exception. It is one reproducible insertion sequence,
not evidence that the original linker used this sequence.

## One authorized real link

Preparation without any toolchain launch is:

```text
python build/got-research/real_dso_probe.py --prepare
```

The coordinator then granted one linker gate. The actual command was:

```text
python build/got-research/real_dso_probe.py
```

The runner creates two metadata-only assembly objects from candidate5's
actual symbol records, partitioned by membership in the full GOT-name set:
23,434 early names and3,194 late names. Both preserve exact name, binding,
type, visibility, value, size and order. Undefined imports receive only
declarations, with no address/value assignment. Both objects allocate
zero bytes, verified from their actual ELF section tables.

GNU as assembles these declarations normally. GNU ld links with
`-shared -Bsymbolic`, the measured section placements, and these inputs:

```text
early-context.o
libc.so libGLESv2.so libGLESv1_CM.so libstdc++.so libm.so libdl.so liblog.so
candidate5/global-seed.o candidate5/import-seed.o candidate5/constructor.o
late-context.o
```

The three compiler-produced objects are reused unchanged. There are no
per-pair rules, dummy symbols, padding reservations, copied GOT/PLT payloads,
or compiler/linker output patches. Real imports remain loader identities.

The terminal exit code was0. In `build/got-research/candidate-6-real-dsos/`,
`commands.json` records all three exact executable/argument arrays,
`input-hashes.json` pins all16 source/object/script/dependency inputs,
and `output-hashes.json` identifies the resulting artifacts. All input
hashes were independently rechecked after the link and remained unchanged.
The complete terminal log is `build/got-research/candidate-6-real-dsos.log`.

## Exact results and proof boundary

| Artifact | Address | Bytes | SHA-256 |
| --- | --- | ---: | --- |
| GOT | `0x673b88` | 14,000 | `b68aebebfe3e5dc915cc6a914273606dddb9e6632b8cd465e59077dff27fc44a` |
| PLT | `0x27e3c8` | 3,656 | `ca5d74670217f37bc5cd76485fd6da2d380b3eaeca64ffeb2b98f80798b34604` |
| AnimObject C1 | Thumb `0x363041` | 44 | `5116d88311100b0d94c488b058c605939f46cfc7922f0e0791066fbe21e726fb` |
| AnimObject C2 | Thumb `0x36306d` | 44 | `61b5cbdc53eb98fc62f4ee6dc84c50cf32184c8fab14407e18e08e8555b752cb` |

All raw extents equal their pinned retail counterparts. All3,497
overlapping GOT relocations are entirely within the GOT and normalize
exactly by address, type, REL/addend form, width, section/table and referenced
symbol identity. Counts are3,187 RELATIVE23,303 JUMP_SLOT22 and7 GLOB_DAT21.
All310 dynamic import symbols also match exact name, value, size, binding,
type, visibility and undefined status. Both constructor spans are free of
dynamic relocations. The generated image is ET_DYN and its GOT origin is
`0x673b88`. `final-report.json` preserves these results and empty mismatch
lists. No entire ELF or `.dynamic` payload match is claimed.

The vtable remains externally pinned context; it was not reconstructed or
allocated by this constructor unit. Generated GOT/PLT tables, seed functions
and absolute declarations earn zero game/data credit. Production adoption
still requires a reviewed explicit ET_DYN/GOT verification mode, immutable
context/dependency pins, negative fixtures, existing-match preservation,
and independent full repository gates. No shared tooling/configuration,
Ghidra state, registry or match credit was changed by this experiment.

## EABI and production follow-up

Candidate 6's byte-context result used linked flags `0x04000002`, while the
retail image uses `0x05000002`. Strict production review caught this difference.
GNU as defaults had given its zero-allocation metadata objects EABI4 flags.
Candidate 7 reassembled both metadata sources normally with `-meabi=5` and
relinked without changing source bytes, slot order or ELF headers afterward.
The resulting flags are `0x05000002`; the complete GOT, PLT, relocation/import
identities and both constructors remain byte-exact.

The reviewed [production profile](matches/AnimObject-constructors.md) now
regenerates context from pinned inputs or recorded symbol metadata and checks
these exact ABI flags. Historical experiments above remain separate from the
selected-function matching evidence and receive no independent credit.
