# isCollisionSegment (0x2cea24, 112 B), nonmatching

Source: `IsCollisionSegment.cpp`, intended as a generic GOT unit. Global:
`g_createCollisions` (GOT 0x675a18).

Best result (local opcode diff only; the harness was not run): 52 against
52 instructions, with a 16-line diff.
- Everything up to the type test matches, and so does the comparison
  order (1, 3, 2, 5, 4, 6, 9, then a set-if-equal on 10).
- Retail loads the halfword type into r2 and keeps a copy for the final
  `== 10` test (`adds r2, r3, #0`).
- We load it into r0 and sign-extend it again at the end.

Tried, without effect:
- `int` instead of `short` for the type local (worse);
- reading `ext->type` directly;
- an if/return form for the final test;
- an inline helper taking short or int;
- a switch (worse, 44 instructions);
- several `||` orders.
