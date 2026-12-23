# Menus::ServiceMissions::Notify research

Inactive copy of the former src/game/ui/ServiceMissions.cpp (GotFocus verifies EXACT in
unit tu-menu-state, src/game/ui/MenuState.cpp). Target `_ZN5Menus15ServiceMissions6NotifyEPK10MenuWidgeti`
(0x35a151, 380 bytes). No credit. Flags: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`.

## Attempts (6)

Best form (current source) is 380 bytes, 173/173 instructions, one difference
at +0x130: the loop exit test after ++index.

    retail: cmp r3, r4 ; bls   (size <= index)
    ours:   cmp r4, r3 ; bcs   (index >= size)

Tried: `scripts.size() > index`, unsigned index (changes size), break-inside
form, while form (both change register allocation), swapped local
declaration order (changes init order), `GetCurrentPage() >= valid`.

## Next hypothesis

Operand order follows SSA version ordering. ServiceMissions::GotFocus only
matched after declaring the loop index before the counter at function scope;
try declaring `int index;` at function scope before chosen/record/valid.
