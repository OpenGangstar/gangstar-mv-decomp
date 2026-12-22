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
