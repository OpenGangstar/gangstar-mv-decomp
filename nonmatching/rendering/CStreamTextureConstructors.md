# CStreamTexture constructors (nonmatching)

Source: [CStreamTextureConstructors.cpp](CStreamTextureConstructors.cpp), the whole `tu-cstream-texture` source
with the constructor added. The unit needs `-fstack-protector` for it; the unit's other functions still measured
without a difference.

| Symbol | Address | Size | Result (`tryunit --measure`) |
| --- | --- | --- | --- |
| `_ZN14CStreamTextureC1E...` | 0x2e0828 | 1524 | 1524 B, `non_reloc_diff=6` |
| `_ZN14CStreamTextureC2E...` | 0x2e0e1c | 1524 | 1524 B, `non_reloc_diff=32` |

Two differences are left:

- In both, the `glf::VJoinPath` call sets r0 (the buffer) at 0x474, before `lsls r1, r1, #3` and `movs r2, #2`.
  This source sets it after them.
- Retail keeps the two ATC format tables (`CSWTCH`, 0x5bb59c and 0x5bb5a4) in one `.rodata` section and reaches
  them through one section anchor: C1 at +0, C2 at +8. With `-fdata-sections` each table has its own section, so
  C2 has the C1 form. With `-fno-data-sections` the anchor appears, but C1 gets +8 and C2 gets +0
  (`non_reloc_diff=32` for both).

Six attempts, and what they settled:

- The `_M_insert_overflow` clone (0x2e0458, 148 B) is inlined unless a noinline wrapper calls it. The wrapper
  also has 148 B, but it differs from the clone in more than relocation fields, so it is not a verified extra.
- `file` as `CGlfReadFile*` instead of `IReadFile*` gives retail's register for the file pointer.
- The PVRTC pixel type as a switch, not as if/else, gives the retail block order.
- The TGA header must not hold a character array of 8 bytes or more, or stack protection moves it to another slot.
- `VJoinPath` called directly or through an inline helper, and the raw directory as a named array or as a string
  literal, all give the same order for r0.

Next step: find what makes GCC emit C1 before C2 with `-fno-data-sections`, and the source form of the path join.
The strings need named sections, because setPoolMaterial's strings lie between them and the source path.

## r21-d19: diagnosis and proposal (no new form compiled)

The saved form was recompiled unchanged with `-fstack-protector`: C1 1524/1524 with 6 bytes different, C2 1524/1524 with 32.

- The 6 bytes (both constructors) are the order of the three arguments of `glf::VJoinPath`. The retail function returns nothing (0x514024 and
  0x513f2c set no result), and the saved form declares `char*`. With a `void` callee the scheduler sets r0 first, as in retail.
  Proposal of round 21, high confidence for C1: `0x2e0828.md`.
- The rest of C2: retail keeps both ATC format tables under one anchor, C1's at +0 and C2's at +8. Ours has them the other way round, because C2
  is emitted first. GCC emits in the reverse of the call graph postorder, which starts from the newest nodes. In the `cgraph` dump the newest nodes are the
  inline copies of `std::string::operator=(const char*)`, and the newest of all belongs to C1. For retail's order it must belong to C2. No source
  form for that was found.

Attempts stay at 6.
