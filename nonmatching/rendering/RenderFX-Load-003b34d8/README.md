# RenderFX::Load (0x3b34d8, 312 B)

Symbol `_ZN8RenderFX4LoadEPKcPN7gameswf14player_contextE`. Status:
nonmatching, 6 of 6 source attempts used (five by legacy-b, one by r10-triage).
Flags: base GOT flags plus `-fstack-protector`.

Best: 304/312 bytes, non_reloc_diff 20. All code up to the tail is equal.

Miami vs WCH: stores the name in a tu_string member at +0x44 first;
`gameswf::player` is 224 bytes (`operator new(224, swf::MemHint 0)`);
tu_string is 20 bytes (heap form: flag -1 at +0, capacity +8, buffer +12,
freed by `gameswf::free_internal(buffer, capacity)`); the separator test is
signed (`ldrb; lsls; asrs`).

Remaining difference: after the heap-path free of `directory`, retail
tail-duplicates the 8-byte `workdir` heap check (bb-reorder copy) and falls
into the `workdir` free block. Ours branches back to the shared check and
places the `workdir` free block after the default-context block.
Tried without change or worse: inverted `c_str` condition (same bytes),
`__builtin_expect(heap, 0)` (292 B), `__builtin_expect(heap, 1)` (288 B).

Attempt 6 compiled the body inside `src/game/rendering/menufx.cpp` with the unit's `tu_string`:
264 bytes. That class reads the heap flag through `m_local.m_size`, so GCC folds the test of
`workdir` away; retail reads it as `m_heap.m_all_ones`, as the source here does. The destructor of
`directory` was also called instead of inlined.

## Why the check is not duplicated

The block reorder pass copies the `workdir` check only when the edge that leaves the free block of
`directory` has at least a tenth of the entry frequency. The dumps of the saved source give it 65 of
900, so 90 is needed. The early inliner puts the destructor into Load before branch prediction, and
the test then gets 13.7 percent. A destructor that is inlined later keeps the 19.9 percent of its own
body, which gives 94 of 900. That happens when inlining the destructor makes the file larger, that is,
when the file has other callers. The next form to try is therefore the saved class, with
`m_heap.m_all_ones` in the destructor, in a file that has more `tu_string` destructor calls.
