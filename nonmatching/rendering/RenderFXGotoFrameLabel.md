# RenderFX::GotoFrame(character*, const char*, bool) research

Inactive source for `_ZN8RenderFX9GotoFrameEPN7gameswf9characterEPKcb`
(0x3b3611, 160 bytes). GOT mode `miami_got_generic_v1` (RECIPE.md flags plus
`-fstack-protector`). No credit. Reconstructed from Miami retail assembly.

Facts: the type test is 2 (vtable +8). The labelled-frame jump is vtable +156
and takes a temporary 20-byte tu_string. On success, setPlayState (vtable +148)
gets `!play`. `__stack_chk_guard` comes through the GOT. Externals:
`tu_string::tu_string(const char*)`, `gameswf::free_internal`, PLT `__stack_chk_fail`.

Kept version: measure 160 = 160, non_reloc_diff 9. Only register assignment
differs. Retail keeps `play` in sl, the call target in r9, the guard offset
in r6 and the sp copy in r7. Ours uses r9, sl, r7 and r6.

## Attempts (6)
1. Nested `if` (WCH style): return-false block placed first.
2. Early returns: same layout problem.
3. `__builtin_expect` on the type test: the type-test layout is fixed, but the found test still branches.
4. **Kept:** expect on both tests: layout identical, register assignment only.
5. Named tu_string in an inner block with a `found` flag: 152 bytes.
6. Variant 4 re-measured.

## Next hypothesis
Change the pseudo order of `play`, for example by computing `!play` into a local before the type test.

## Diagnosis by r21-d4 (saved form recompiled unchanged, still 6 attempts)
IRA gives high registers in the order r8, sl, r9. Retail has `play` in sl and the call target in r9, so `play` was
coloured before the target; and it has the guard offset (r6) coloured before the sp copy (r7). The order comes from
cost / (conflicts + 1). In the saved form the block with the frame jump runs at 0.698 of the entry (the hint on the
type test gives 99.96%), which makes target (1015) beat `play` (854) and the sp copy (2980) beat the guard (2666).
Both orders turn round when that block runs at about 0.60 or less of the entry. So the hint on the type test is wrong:
retail has a type test with a probability between about 50% and 85% that still falls through. Candidates are a `switch`
with one case on the test, or gameswf's `cast_to<sprite_instance>(character)` helper followed by `if (sprite)`.

Free recheck 2026-12-25 (not counted): RenderFXGotoFrameLabel.cpp in today's tu-menufx: 160/160, 9 differing bytes.
