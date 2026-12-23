# ScriptCommands::ActorDie::setup (0x2f472c, 120 B): nonmatching

Source: `ActorDieSetup.cpp`, a cut-down copy of the declarations in
`src/game/scripting/ScriptCommandsObjectForwarders.cpp` (unit
script-commands-object-forwarders, default mode, same flags). It
completes the `_ZTVN14ScriptCommands8ActorDieE` vtable once matched.

Best build: 120 B, the same size as retail. measure reports
diff_bytes=61, non_reloc_diff=48, reloc_fields=16,
first_non_reloc_diff=0x2.

Retail behaviour: findObject(+24), store it in Script::currentObject. If
stateFlags (+0x584) bit 13 is set and the main animation is none of 74,
89 or 72, clear bit 13, set bit 14 and return. Otherwise, if bits 14 and
13 are both clear, call die(+16 byte, +17 byte) (vtable +244).

There are two causes of the difference:
1. Mask folding. Retail reloads stateFlags and emits `ands 0xffffdfff`
   then `orrs 0x4000`. GCC folds `(f & ~0x2000) | 0x4000` into
   `& 0xffff9fff`. A clear and a set written as two statements fold the
   same way.
2. Block placement and register allocation. Retail tests bit 13 first
   and moves the animation checks out of line. When animation 74 is
   current it reloads the flags and branches back to separate `lsls #17`
   and `lsls #18` tests of bits 14 and 13. It keeps `this` in r4 and
   the actor in r5. GCC keeps the animation block inline, merges the
   true path with `bne`, and swaps r4 and r5.

Attempts (6):
- the plain form, with separate `if (f & 0x4000) return; if (f & 0x2000)
  return;` tests: 124 B, a combined `tst 0x6000`;
- a union bitfield (`dying : 1`, `dead : 1`): 132 B, byte accesses;
- shift tests `(f >> 14) & 1` with early returns: 128 B;
- shift tests in one condition, `!(f >> 14 & 1) && !(f >> 13 & 1)`:
  120 B (the best, kept here);
- a `const bool dead` local: 124 B;
- a nested `if (!(f & 0x4000)) { if (!(f & 0x2000)) ... }`: 124 B.

Still to try: `__builtin_expect` on the bit-13 test, or a volatile or
asm barrier between the clear and the set (only if the project allows
it).
