# MenuFX::State constructor (blocked by tooling)

Source: [MenuFXStateConstructor.cpp](MenuFXStateConstructor.cpp).

| Symbol | Address | Size | Result |
| --- | --- | --- | --- |
| `_ZN6MenuFX5StateC2EPKc` | 0x35cb9c | 64 | body matches; unit cannot verify |

`tryunit --measure` (no extra flags, usual Thumb set without `-fstack-protector`):
obj_size=64, retail_size=64, non_reloc_diff=0. The only differences are relocation fields.

Unit config used: externals `_ZN7gameswf8weak_ptrINS_9characterEEaSEPS1_.clone.0` (0x35cb79, 36 B,
called through an asm-label extern) and `strcpy` (PLT 0x27ea00, plt_got 0x673da0). Global
`_ZTVN6MenuFX5StateE` is in GOT slot 0x674ca0.

Blocker: retail has only C2. An out-of-line constructor makes GCC 4.4.0 emit C1 and C2.
- `discarded_definitions: ["_ZN6MenuFX5StateC1EPKc"]` is rejected: "discarded definition must be
  a D2/C2 whose D1/C1 sibling is selected or an extra".
- An `inline` constructor with `__attribute__((used))` emits no body at all.

WCH's version is `inline` and is emitted only because MenuState's constructors call it in the
same file. Next step: either a got_generic rule that allows a discarded C1 when C2 is selected,
or a unit that also selects MenuState C1/C2 (already EXACT in MenuStateConstructors).
3 attempts.
