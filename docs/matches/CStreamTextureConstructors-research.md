# CStreamTexture constructors (0x2e0828 and 0x2e0e1c, 1524 B each)

## Update 2026-12-25: matched (r29-w5, attempts 9 to 11)

`CStreamTexture::CStreamTexture` C1 (0x2e0828) and C2 (0x2e0e1c), 1524 bytes each, are in `src/game/rendering/CStreamTexture.cpp`, unit
`tu-cstream-texture`. The whole unit is EXACT (24 functions). The local clone of `_M_insert_overflow` (0x2e0458, 148 bytes, STLport code) is a
`verified` local extra and gets no credit.

- Attempt 9: the constructors of attempt 8 on the unit as it is since setPoolMaterial was matched, with its STLport classes (`std::allocator<T>::deallocate` and
  `std::__node_alloc::deallocate`). C1 is equal, and GCC now compiles C1 before C2. The order of compilation comes from the call graph nodes of the late inline copies of
  `string::operator=(const char*)`. With the real STLport classes they are inlined in the order C1, C1, C2, C2, and the newest copy belongs to C2. C2 still differs in 26
  bytes, all from the format table.
- Attempt 10: the unit with `-fno-data-sections`. The named strings then share a section and an anchor, which retail does not have (1528 bytes).
- Attempt 11: the same with a section of its own for each named string, as in Application.cpp and Moto.cpp. Both constructors are equal.

The evidence for `-fno-data-sections` is C2's access to its ATC format table: retail reaches it at offset 8 from C1's table, through one section anchor. The unit's variables then
form one `.bss` section of 48 bytes at 0xaa575c. The file defines them in that order. `g_temp` (0xaa5770) is not used by a function of this file; its type is assumed to be `int`.

The patches and the source of the earlier forms are removed. Everything below is history.


The source was the whole `tu-cstream-texture` source with the constructor added (removed, see the file history). The unit needs `-fstack-protector` for it; the unit's other functions still measured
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

## Round 22 (r22-x4): C1 matches as an object, the unit cannot select it

The user allowed one further compile, of the text in rollout/r21/ask-2/0x2e0828.md: the saved form with `glf::VJoinPath` and `JoinPath`
returning nothing. It was integrated into `src/game/rendering/CStreamTexture.cpp` with the unit's own `vHalf`, the definition of
`gStreamedTextures` and the vector's constructor and destructor declarations, and built in `tu-cstream-texture` with `-fstack-protector`. The
source and the configuration tried are in `CStreamTextureConstructors-attempt7.patch`.

- C1 0x2e0828: 1524 of 1524 bytes, no difference outside the relocation fields.
- C2 0x2e0e1c: 1524 of 1524 bytes, 26 different (the anchor of the two format tables, as before).
- The unit's other functions, including the static initializer, keep their object bytes.

The linked verification refuses the unit, so C1 is not selected:

1. "extra-only bindings are allowed only on legacy units, not in miami_tu_v1: _ZNSaIP14CStreamTextureE8allocateEjRj, memmove". Only
   `growStreamedTextures`, the stand-in for the local clone 0x2e0458, calls these two. A stand-in may do that only as a `verified` local
   extra, that is with retail's bytes. It has the right size and two differences: retail loads the end of storage before the test of the old start
   (0x4e to 0x52), and computes `newStart + length` before the three stores (0x6a to 0x70).
2. Not reached, but expected: C2 is an uncredited open extra and the only user of its format table. Retail's C2 reaches that table through
   the anchor at 0x5bb59c, ours through its own section at 0x5bb5a4, and the check wants the same literal in both.

Next step (needs a new permission, not compiled): in `_M_insert_overflow`, release the old storage through an inline function that takes pointer
and count and tests the pointer itself, and store the three members through STLport's `_M_set(start, finish, end)`. That addresses both differences in
point 1. Point 2 needs C2 itself or a verifier rule for a table reached through a shared anchor.

Attempts so far: 7 (shared by C1 and C2).

## Round 24 (r24-d3): diagnosis, no new form compiled

Attempt 7 was compiled again unchanged with the result above. Attempts stay at 7.

- Clone 0x2e0458: a `deallocate` that tests the pointer itself takes the count as an argument, so the end of storage is loaded before the test. `_M_set(start, finish,
  newStart + length)` works the sum out before the stores; the matched `SideMission::getCheckpoints` has this text. Both together should give retail's 148 bytes.
- C2: we compile C2 before C1, retail the other way round. The inline dump lists the late copies of `std::string::operator=(const char*)` as C1, C2, C1, C2. The last one
  reuses the original node, so the newest copy belongs to C1, and its owner is compiled last. An inline function used once per constructor and inlined late (C2 first,
  as `~basic_string` is in the destructors) would reverse that. Which one it is in retail is not known.

Full text and configuration: `rollout/r21/proposals-4/0x2e0828.md`: clone medium to high, C2 is not expected to match.

## Round 25 (r25-x4): attempt 8, the clone matches and C1 no longer does

The user allowed one further compile, of the text in `rollout/r21/ask-4/0x2e0828.md`: attempt 7 with `StlAllocator::release` and `vector::_M_set`
in `_M_insert_overflow`. It was compiled in `tu-cstream-texture` with `-fstack-protector` and then taken out again.
`CStreamTextureConstructors-attempt8.patch` holds the change; apply it after `CStreamTextureConstructors-attempt7.patch`. The two zero digests in its
configuration part are placeholders.

| Function | Address | Size | Bytes that differ outside relocation fields |
| --- | --- | --- | --- |
| clone `_M_insert_overflow` (`growStreamedTextures`) | 0x2e0458 | 148 of 148 | 0 (attempt 7: two differences) |
| C1 | 0x2e0828 | 1524 of 1524 | 9, at +0x4bc to +0x4c3 and +0x4c6 (attempt 7: 0) |
| C2 | 0x2e0e1c | 1524 of 1524 | 26, as before |

- The prediction for the clone was right in both points.
- C1 changed although its own text did not. The difference is the entry of the PVRTC level loop, where the zeros and the copy of r5 are set up:
  retail has `movs r7, #0; adds r3, r5, #0; str r0, [r4, #100]; movs r6, #0; mov sl, r7; adds r5, r7, #0`, this form has
  `adds r3, r5, #0; movs r6, #0; movs r7, #0; str r0, [r4, #100]; mov sl, r7; adds r5, r6, #0`. C2 keeps retail's order there.
  A likely cause is that the new declarations move the declaration UIDs, by which GCC orders PHI nodes (BRIEF.md, round 19). That was not checked.
- The other selected functions of the unit keep their object bytes. The static initializer was not compared at object level.
- The linked verification stops before it reaches C1: "generic GOT: `_ZN14CStreamTextureC2E...`: retail's own function does not refer to
  .rodata.CSWTCH.63". This is point 2 of round 22: retail's C2 reaches its format table through the anchor at 0x5bb59c, ours through its own section at
  0x5bb5a4. So C1 cannot be selected in this unit while C2 is an open extra in this form, even when C1 is equal.

Attempts so far: 8 (shared by C1 and C2).
