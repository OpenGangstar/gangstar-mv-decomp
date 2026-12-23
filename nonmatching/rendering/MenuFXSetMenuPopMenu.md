# MenuFX::SetMenu and MenuFX::PopMenu (nonmatching)

Source: [MenuFXSetMenuPopMenu.cpp](MenuFXSetMenuPopMenu.cpp), a fragment for the `tu-menufx` unit. The control
flow starts from West Coast Hustle's menufx.cpp; the bit 8 enabled-flag handling is Miami's.

| Symbol | Address | Size | Result |
| --- | --- | --- | --- |
| `_ZN6MenuFX7SetMenuEPKcb` | 0x3b521c | 712 | 696 B, `non_reloc_diff=471` (`tryunit --measure`) |
| `_ZN6MenuFX7PopMenuEv` | 0x3b55d8 | 936 | 912 B, `non_reloc_diff=689` (`tryunit --measure`) |

Four attempts, each compiling both functions. The operations, the call order and the choice of which
`weak_ptr` queries are called, partly expanded or fully expanded follow retail. The main gap is block
placement: retail puts the dead-proxy blocks in the middle of the function and duplicates the next flag test
after them; this source puts them at the end.

What the attempts showed:

- Bits 1 and 8 need `(flags & f) == f`, which moves the guarded blocks out of line. Bit 0x40 needs `!(flags & 0x40)`.
- The `m_enabled` stores need a query whose result has another class type than `m_ptr`. Only then does GCC keep
  the separate `movs r3, #0` that retail has.
- Without `__builtin_expect` on the proxy's alive flag, the dead-proxy block stays in line. With it, the block
  goes to the end. Retail lies between the two, so its branch probability is probably between them too.
- The likely original classes (`check_proxy`, and a class-body `smart_ptr_proxy::operator=`) let GCC choose the
  expansions itself. They gave 700 and 876 B, a different mix, and also broke RenderFX::SetTexture.

Next step: find a `check_proxy` form that gives the dead-proxy branch a moderately low probability.
