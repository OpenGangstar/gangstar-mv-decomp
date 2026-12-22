# CustomSceneNodeAnimatorFilter::createFilter (0x2dcd14, 244 B), nonmatching

Source: `AnimatorFilterCreateFilter.cpp`, intended as a generic GOT unit.
- Global: `CustomSceneNodeAnimatorFilter::s_filter` (GOT slot 0x67582c, an
  array of `vector<int, GameAllocator<int>>`).
- Callees:
  - the weak `vector<int>::resize(unsigned, const int&)` at 0x2dccec;
  - `strstr` through the PLT;
  - animator vtable slots 27 (target name) and 28 (target count).

Semantics (believed correct):
1. Size the filter to the target count when it is empty.
2. For each target i and each name j, OR the mask into `s_filter[f][i]`
   when the target's name contains `names[j]`.

Best result (local opcode diff only; the harness was not run): 182
instructions against 116 in retail. GCC duplicates the whole nested loop,
once for the path after `resize` and once for the path without it. Retail
has a single loop; the resize path branches back to the shared size
computation. Not fixed by:
- a reference local for the filter;
- `size() == 0` instead of `empty()`;
- `__builtin_expect` on the empty test.

Not investigated further because this was the round's last attempt.
