# EventManager::updateEvents research

## Update 2026-12-25: matched (r30-w7, attempts 13 and 14, 14 in total)

`src/game/scripting/EventManager.cpp`, unit `tu-event-manager`, 776 of 776 bytes, linked and exact.

- Attempt 13, `mData[min(mNum, idx)]` with an inline `min` that returns a reference: 832 bytes. The earlier hint on this page was wrong.
- Attempt 14, `if (idx > mNum) idx = mNum; return mData[idx];`: exact. This is the form that Application.cpp already uses. With the
  constant index 0 the comparison folds away, so x is loaded before the reloaded count is tested by the second `operator[]`.

The linker kept the copy of `operator[]` from Application.cpp, which refers to that file's own `__FUNCTION__`. Our copy could never compare
equal, so the unit declares it with `extern template`. The calls are still inlined.
Its static local `sCheck` also belongs to Application.cpp and is declared under its mangled name, because the verifier has no rule for a
foreign copy of a `.bss` object. The three message strings are shared with
Application.cpp and are `merged_foreign` rows. The source file that the older notes name was removed after the match.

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

## Round 29 (r29-w7, 6 attempts, 12 in total): 39 differing bytes, one cause left

Facts read from retail:

- `glf::SmplButton` has bit fields. `SmplButton::UpdateFrame` (0x511df4) writes a half word at +0 and, in the half word at +2, bit 0, bit 1,
  bit 2 and a 13-bit counter.
- The keyboard has 96 buttons at +0x58: `InputManager::Impl::Impl` (0x5126ec) clears 384 bytes there and stores 96 as the count, and the
  mouse follows directly.

| Attempt | Change | Size | Different bytes |
|---|---|---|---|
| saved form, rebuilt | | 776 | 484 |
| 7 | the button state as bit fields | 776 | 386 |
| 8 | no read of `input.Char` or `input.Control` | 772 | 468 |
| 9 | the button copied by value, `int` key code | 852 | 607 |
| 10 | a reference again, `pressed` read before the input is filled | 772 | 482 |
| 11 | a key array of 128 instead of 1 | 776 | 162 |
| 12 (kept) | `SmplButton` as in retail, 96 keys | 772 | 39 |

Confirmed causes:

- The induction variable optimizer ignores bit field references. With bit fields it no longer makes the second induction variable, so the
  address is computed as `(i + 22) * 4` in every iteration, and the frame has the retail size.
- The two stores were not sunk by the sinking pass. Scalar replacement made variables of `Char` and `Control` because the source read them back
  (`input.Shift = input.Control = false`, `input.Key = input.Char + 0x30`), and wrote them only before the call.
- The number of keys matters. GCC does not know the start value of the first loop when it predicts branches and guesses the iteration count
  from the array bound. With 96 keys the rounded frequencies give x and y the same cost, and the registers agree.

What is left: the path after the bounds message. Retail loads x before it tests the reloaded count, and has a copy of the data pointer in
both arms. Ours loads x after the test. The first note on this page already found that `InputPrimitiveArray::operator[]` needs an inline
`min` to have the retail shape, but the saved form still has the comparison written out. Next attempt: `mData[min(mNum, idx)]` with an inline
`min` in this form. After that the function needs the `foreign_comdats` entry for `operator[]` described above.
