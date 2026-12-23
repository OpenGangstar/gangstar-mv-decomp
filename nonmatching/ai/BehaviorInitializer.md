# Behavior.cpp static initializer (0x2c8e20, 132 bytes)

Unit `tu-behavior`. The compiled function is correct, but the tools refuse the unit, so it is not
selected. `BehaviorInitializer.cpp` is the whole `src/game/ai/Behavior.cpp` with the header static
and the two debug strings defined. Build it with the flags of the unit plus `-finline-limit=72`.

Object comparison: the initializer has 132 bytes and no difference outside relocation fields. The
other 18 selections of the unit also have none, with the added flag. It was not proven in a link.

| Attempt | Form | Result |
| --- | --- | --- |
| 1 | simplified STLport string with a natural `_M_allocate_block` template | 100 bytes, call inlined away |
| 2 | global empty stand-in for the allocation, as in `SpawnPoint.cpp` | refused, see below |
| 3 | faithful STLport proxy and string base | 100 bytes, as attempt 1 |
| 4 | attempt 3 with `-finline-limit=72` | 132 bytes, all bytes outside relocations equal |

## Why the call survives

The string constructor calls `_M_allocate_block(16)`. With the default inline limit GCC inlines the
template early and the call disappears. With `-finline-limit=72` the template is too large for that.
Constant propagation then makes a specialised copy for 16, which is empty (2 bytes). GCC gives this
copy the same clone number as retail (1, at 0x2c8e1c).

## What the tools refuse

Only the initializer calls the clone, and `tools/got_generic.py` does not allow that:

- With the clone as a selection, `check_clone_selection` fails: "a selected clone must be called by
  another selected function of the same object". The initializer does not count as a selected function
  there, because `proof_spec` removes it.
- With the clone (or the stand-in) in `local_extras`, `analyze_object` fails:
  "static initializer call to undeclared ...". An initializer may call only external bindings and
  selected functions.

If either rule accepts the initializer, this source should pass as it is.
