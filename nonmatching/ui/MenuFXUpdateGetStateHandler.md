# MenuFX::Update and MenuFX::GetStateHandler research

Inactive copy of src/game/ui/MenuFXStates.cpp (whose Unload and RegisterState
verify EXACT in units menufx-unload / menufx-register-state). Targets:
`_ZN6MenuFX6UpdateEib` (0x3b4af5, 432 bytes) and
`_ZN6MenuFX15GetStateHandlerEPN7gameswf9characterE` (0x3b4ca5, 202 bytes).
No credit. Flags: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`. Externals: RenderFX::Update, gameswf::free_internal,
smart_ptr_proxy::operator= (out-of-line), MenuFX::GetCurrentState.

## Attempts (5 each, shared source)

1. Inline weak_ptr get() (alive check, drop_ref, null): Update 199/211 instrs,
   GetStateHandler 87/98.
2. Inline smart_ptr set_ref for the null assignment: free_internal moved cold.
3. check_proxy()/get_ptr() split with is_alive()==false: 201/211, 89/98.
4. gameswf-faithful set_ref + `delete this` via class operator delete: same.

## Remaining difference

Basic-block layout only. Retail places the dead-proxy release blocks out of
line (and in GetStateHandler duplicates the inlined get() at the inner loop
latch, 98 instructions). Retail Update also has a 12-byte frame spilling the
alive byte across the out-of-line operator= call. All semantic content
(fields, slots, call order) agrees.

## Next hypothesis

Reproduce the exact gameswf weak_ptr/smart_ptr_proxy header (inline vs
out-of-line members, asserts compiled out) so branch probabilities match;
consider whether retail's character::get_play_state slot call sits in a
separate inline helper.
