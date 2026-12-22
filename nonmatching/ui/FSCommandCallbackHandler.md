# fscommand_callback_handler (nonmatching)

| Symbol | Address | Size | Source |
| --- | --- | --- | --- |
| `_ZL26fscommand_callback_handlerPN7gameswf9characterEPKcS3_` | 0x3b4ab9 | 60 | [FSCommandCallbackHandler.cpp](FSCommandCallbackHandler.cpp) |

Flags: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`. Zero match credit. The compiled size differs from retail.

Semantics (confirmed from the retail assembly): the character holds a gameswf weak_ptr,
with the proxy at +44 and the pointer at +48. The handler runs a check_proxy step: when
the proxy is dead it drops the proxy (`free_internal(p, 0)` when the count reaches 0) and
clears both fields. When the object is alive it calls `RenderFX::FSCommand(command, args)`
on the RenderFX* at object+148.

Difference in layout:
- Retail copies `command`/`args` into r6/r5 at entry. Its alive test is `beq dead`, so the
  live path falls through, and the dead-proxy path is placed after the return.
- GCC here keeps the arguments in r1/r2. It places the dead path inline and moves the
  FSCommand call out of line.

Retail therefore seems to keep the arguments live across the release call. That would
happen if FSCommand ran after check_proxy in the same flow, and the jump threading that
removes it happened after register allocation.

Attempts: 2. The first was a hand-inlined get_ptr. The second was the gameswf-style
`check_proxy(); return m_ptr;` with mutable members and smart_ptr set_ref.

Untried:
- An out-of-line `weak_ptr::get_ptr` that GCC inlines late.
- A `character::get_*()` accessor that returns the weak_ptr by value.

## Attempts 3-4 (Round 9)

Hypothesis: retail inlines the dead-proxy release late. `gameswf::smart_ptr_proxy::operator=(weak_proxy*)`
exists out of line at 0x377ae4, and MenuFX::Update calls it. Its body is set_ref with
drop_ref and add_ref inlined. If it were still a call when branch prediction runs, the
dead path would be laid out cold.

What was tried:
3. A flat inline `smart_ptr_proxy::operator=` holding that whole body. This added a
   reload of `m_proxy` and otherwise kept the same layout.
4. The same operator=, but calling inline `weak_proxy::drop_ref()`/`add_ref()` members.
   Same bytes as attempt 2.

Conclusion: the inline depth of the release code does not change the layout. The
FSCommand call block is still placed out of line, so the remaining cause is probably
in how the alive and dead branches are predicted. Budget: 4 of 6 used.
