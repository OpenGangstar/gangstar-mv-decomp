# GetMemMgr (0x28125c, 348 B), nonmatching

Source: `GetMemMgr.cpp`. It needs `-fno-data-sections`, because the
guard and sMemMgr form one `.bss` block (retail puts the guard at
0x681098 and the object at 0x68109c). The function also uses:
- the function-local static `sMemMgr` with its guard;
- `__cxa_guard_acquire` and `__cxa_guard_release`;
- `__aeabi_atexit` with MemMgr's D1 and `__dso_handle`;
- the inline MemMgr constructor, whose pool loop calls malloc,
  create_mspace_with_base and glf::Console::Println.

The harness was not run. Local opcode diff: 145 against 143
instructions, 100 lines. The block layout and the call sequence match.
Register allocation does not:

| Value | Retail | Ours |
| --- | --- | --- |
| PIC base | r6 | r4 |
| Reserved total | r7 | r6 |
| Zero for the counter stores | r5 (from `ands`) | r6 |

Ours also copies the loop's initial zero through r8, which accounts for
the two extra instructions.

Variants tried:
- reordered local declarations: 110 lines;
- the pool loop moved into a separate inline member: 100 lines.
