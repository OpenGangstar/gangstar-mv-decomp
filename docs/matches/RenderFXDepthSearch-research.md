# RenderFX::DepthSearch(int): near match (6/6 attempts used)

Update 2026-12-25 (round 29, r29-w3): matched, 422 of 422 bytes, in `src/game/rendering/menufx.cpp` (unit `tu-menufx`).
Eleven attempts in total, four in this round.

- The unit now has `-fsigned-char`: retail reads `*separator` with `ldrsb`. All other functions of the unit stay exact.
- Attempt 8 (428 bytes): the two variables `lastSeparator` and `separator` of the round 24 lead, assigned
  `separator = lastSeparator = value`. Both PHI nodes survive the tree passes, but on every path the RTL has the copy
  `separator = lastSeparator`, so global copy propagation replaces the one by the other.
- Attempt 9 (428 bytes): `lastSeparator = separator = value`. The copies now go in different directions on the paths,
  so both variables stay and `separator` gets r4.
- Attempt 10 (420 bytes): a separate `begin` for the first index (r4, copied to the slot of `i` at the loop), and a
  length getter that tests for the local buffer first. With the heap arm first a label comes between the two loads of the
  length byte, and reload loads the offset 68 twice.
- Attempt 11 (exact): `lastPath` declared before `lastSeparator`. The zero of `lastSeparator` is then set first and takes
  a reload register of its own. Reload registers are handed out in turn, so this shifts all later ones by one.

Retail `_ZN8RenderFX11DepthSearchEi`, Thumb 0x3b11d9, 422 bytes. Zero
credit. No WCH counterpart. Source `RenderFXDepthSearch.cpp` was
reconstructed from Miami assembly.

Behaviour (verified against the instruction stream):
- Breadth-first search over a queue of {character*, path} entries:
  `gameswf::array<DepthSearchEntry>` at RenderFX+40 and per-depth start
  indices `gameswf::array<int>` at +24.
- A path component is matched with strchr('.'), falling back to
  strlen, then tu_string size()/c_str() and strncmp. The character name
  tu_string is at +68.
- A full match returns the character. A partial match passes `dot + 1` to the
  children. The children come from `is(2)` and the display list at +184/+188.
- A null path returns 0. The level loop is the tail call
  `return DepthSearch(depth + 1)`.
- Externals: both array::reserve instantiations, strchr 0x27f030 (got
  0x673fb0), strncmp 0x27f09c (got 0x673fd4), strlen.

Attempts:
1. tu_string tested `m_local.m_size == -1`: 422/422 bytes, first diff +0x36.
2. Size test `m_heap.m_all_ones == 0xFF` (unsigned): reproduces retail's
   `ldrb; cmp #255` / `ldrsb; subs #1` exactly; 207 vs 206 insns. This is the
   kept version.
3. `int i` declared before the cached locals: no change.
4. Signed-char separator deref: worse (209).
5. Both tests on `m_local.m_size`: 422 bytes, over-CSE'd.
6. Local size via a signed `m_all_ones`: 207.

Remaining differences:
- Retail keeps `separator` in r4 as well as its spill slot. Its stack slots
  are sp+4 = i, sp+8 = next offset, sp+12 = separator; ours use another order.
- c_str() reuses the size test's byte (`lsls r1, r3, #24` ... `asrs; adds #1`).
- Retail reads `*separator` with `ldrsb`.

The `ldrsb` hints that the path or separator is not a plain unsigned `char`
in the original, or that the test is done differently.

## Round 21 (r21-d15): the string class is identified

Only the saved form was compiled again (424/422); attempts stay at 6.

`ldrb; lsls #24; cmp #255`, then `ldrsb; subs #1` in the local arm, then
`asrs #24; adds #1` for the second test comes from one class. `size()` and
`c_str()` both test `m_heap.m_all_ones` (signed char), and the local arm reads
`m_local.m_size`. GCC shares the test byte, but not the other union member's
field. A neutral snippet with only these two accessors gave the sequence
instruction for instruction. With `m_local.m_size` in both tests the local arm
loses its `ldrsb`. MenuWidget.cpp, which is exact, has the same class.

`*separator` read with `ldrsb` means that plain char is signed. All 118 exact
functions of tu-menufx compile to the same bytes with `-fsigned-char`, and also
with the class above. The proposal combines both: rollout/r21/proposals/0x3b11d8.md
in the pool worktree.

## Attempt 7 (worker r22-x7, 2026-12-24; attempts so far: 7)

The user approved one more form, the whole-file text of `rollout/r21/ask-2/0x3b11d8.md`: `RenderFXDepthSearch-attempt7.patch` against
the source kept here. It was compiled once as that standalone file, with the flags of `tu-menufx` plus `-fsigned-char`. It
was not put into `menufx.cpp`: the class view there has other member names (`depthSearch.depthStarts`) and another
`push_back`, so the approved body could not have stayed word for word.

- 426 bytes, retail has 422 (the kept form: 424). Miss.
- Confirmed: the length tag is loaded once and reused (`ldrb; lsls #24; cmp #255`, later `asrs #24; adds #1`), the local length
  comes from `ldrsb; subs #1`, and `*separator` is read with `ldrsb`.
- Not confirmed: the separator does not get a register from this. Retail keeps it in r4 and in sp+12; here it is only in sp+4, so
  the entry pointer is r4 (r6 in retail), the index sp+8 (sp+4) and the entry offset sp+12 (sp+8). Two further
  instructions follow from it: `childPath = separator + 1` needs `movs r2, #1; add fp, r2` instead of `adds r4, #1; mov fp, r4`,
  and `lastPath` is reloaded as a constant 0 (`movs r2, #0`) at +0x76.
- The open question is the allocation priority of the separator in the outer loop.
  Another form needs the user's permission.

## Round 24 (r24-d3): diagnosis, lead with low confidence

Attempt 7 was compiled again unchanged: 426 bytes, differences as above. Attempts stay at 7.

Retail keeps the separator in two variables: one in sp+12 that lives from one entry to the next, and a copy in r4 for the current entry. This shows in
`ldr r4, [sp, #12]` before the path test, and in the double assignment after both `strchr` and `strlen`. GCC 4.4.0 keeps two such variables apart when both are
assigned in the same places: identical PHI nodes survive every tree pass (seen in the dumps of StateMachine.cpp). A form that should do this:

```cpp
    const char* lastSeparator = 0;
    const char* lastPath = 0;
    for (; i < end; ++i) {
        // entry and path as before
        const char* separator = lastSeparator;
        if (path != lastPath) {
            separator = lastSeparator = strchr(path, '.');
            if (!separator)
                separator = lastSeparator = path + strlen(path);
        }
        lastPath = path;
```

- With `lastSeparator` declared first, `lastPath = 0` is set first and its register can also serve the store of the other zero, as in retail.
- `lastPath` then conflicts with one more value than `path`, which would explain r3 for it and r2 for the path (here it is the other way round).
- Not explained: r4 for the separator and r6 for the entry pointer. By the spill priorities of the dump (842 for the entry, about 280 estimated for the
  copy) the entry pointer would still get r4.

For the unit, the body must also use the names of the class view in `menufx.cpp` (`depthSearch.depthStarts`), with `-fsigned-char`.

Free recheck 2026-12-25 (not counted): RenderFXDepthSearch.cpp (its body is the same in attempt 7) in today's tu-menufx: 424/422, 277 differing bytes.
