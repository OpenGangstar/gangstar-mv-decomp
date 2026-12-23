# MenuFX::SetMenu and MenuFX::PopMenu (nonmatching)

Source: [MenuFXSetMenuPopMenu.cpp](MenuFXSetMenuPopMenu.cpp), a fragment for the `tu-menufx` unit. The control
flow starts from West Coast Hustle's menufx.cpp; the bit 8 enabled-flag handling is Miami's.

| Symbol | Address | Size | Result |
| --- | --- | --- | --- |
| `_ZN6MenuFX7SetMenuEPKcb` | 0x3b521c | 712 | 704 B, `non_reloc_diff=415` (`tryunit --measure`) |
| `_ZN6MenuFX7PopMenuEv` | 0x3b55d8 | 936 | 930 B, `non_reloc_diff=748` (`tryunit --measure`) |

Six attempts of 6, each compiling both functions. The operations, the call order and the choice of which
`weak_ptr` queries are called, partly expanded or fully expanded follow retail. In the last form the dead-proxy
blocks lie in the middle and repeat the next flag test, as in retail. Open: the order of some of these blocks, and
the first `PlayAnim` block of PopMenu, which retail puts out of line.

What the attempts showed:

- Bits 1 and 8 need `(flags & f) == f`, which moves the guarded blocks out of line. Bit 0x40 needs `!(flags & 0x40)`.
- The `m_enabled` stores need a query whose result has another class type than `m_ptr`. Only then does GCC keep
  the separate `movs r3, #0` that retail has.
- The probability of the dead-proxy branch depends on what the proxy release looks like when GCC predicts branches,
  which is after the early inliner and before the main one. If the release is still a call there, "call" (29%) and
  "early return" (61%) combine to 39%, which gives retail's placement. If it is already expanded, the branch gets 61%
  and the block stays in line (form 5: 696 and 910 B). `__builtin_expect` sends it to the end (forms 1 to 4).
- The early inliner expands `set_ref` unless the unit's code would grow. With three different callers it grows,
  so `set_ref` stays a call until the main inliner.
- The likely original classes (`check_proxy`, and a class-body `smart_ptr_proxy::operator=`) let GCC choose the
  expansions itself. They gave 700 and 876 B, a different mix, and also broke RenderFX::SetTexture.

Next step (needs a higher attempt limit): repeat form 6 with the `operator delete` that tests its pointer, now in the
unit. It keeps the call of `free_internal` in line, as retail does in every expanded release here. See
`nonmatching/ui/MenuFXUpdateGetStateHandler.md`: in `GetStateHandler` that change alone also moved the dead-proxy
block in line, which retail does not do there, so check the hint for the `alive` test as well. After that, the block order around `SetContext` and the first `PlayAnim`.
