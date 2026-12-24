# EventManager::updateEvents (0x371264, 776 B): nonmatching

Source: `EventManagerUpdateEvents.cpp`, an excerpt for `src/game/scripting/EventManager.cpp`
(unit `tu-event-manager` flags). The object is 776 B, as in retail, but 492 normalized diff
lines remain. The mouse part has the retail block structure; the differences there are the
frame size (0x94, retail 0x8c) and the registers.

Behaviour read from retail:

- Wheel up (mouse+0x68) raises `EvMouseWheel(1)`, else wheel down (+0x64) raises
  `EvMouseWheel(-1)`; the left button (+0x60) raises `EvMouseButton(1, true, x, y)`. Each
  needs state bit 0 set and bit 1 clear.
- Five loops send `SKeyInput` to the debug console when bit 0 or bit 1 of a key is set:
  F1 to F11, numpad 0 to 8, 0 to 8, a to y, and eight pairs from a local table. The upper
  bounds leave out F12, both 9 keys and z.

Remaining differences in the key loops:

- Retail computes `keyboard + (i + 0x16) * 4 + 2` in each iteration. GCC makes a second
  induction variable for the key address, which costs a register and spills two values.
- Retail stores Char, Key, Control and Shift before the test. GCC sinks the Char and Control
  stores into the call path. Only the PressedDown store is in the call path in retail.

Results by form:

| Form | Size |
| --- | --- |
| `if (IsDown() \|\| WasDown())` on `keys[i]` | 692 |
| `bool pressed = IsDown()` first | 760 |
| the same with `unsigned` index, a by-value key, or an int getter | 764, 760, 760 |
| the same with a getter that takes the key-code enum (kept) | 776 |
| PressedDown stored before the test, with and without the enum getter | 788, 772 |

`InputPrimitiveArray<Cursor>::operator[]` needs `mData[min(mNum, idx)]`: with an inline
`min` the function has the retail shape (0x285088, 108 B). Only the `.rodata` offset of
`__FUNCTION__` differs, because the retail copy comes from another TU. A match of
updateEvents therefore also needs a `foreign_comdats` entry for that copy.

Next hypothesis: one form that keeps the stores in place should also free the register that
the second induction variable takes, for example an inline helper that fills the `SKeyInput`.

## Round 21 (r21-d20)

Read only; nothing was compiled. In retail all stores to the key input except PressedDown stay before the test. GCC does not sink a store when the
address of the object escapes, so the input object may be part of a larger event or be filled through a reference in a function that is not inlined early. This
is a hypothesis. Attempts: 6, unchanged.

Free recheck 2026-12-25 (not counted): `nonmatching/scripting/EventManagerUpdateEvents.cpp` in today's `tu-event-manager`: 776/776, 484 differing bytes.
