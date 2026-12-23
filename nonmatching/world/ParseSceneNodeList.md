# ParseSceneNodeList (0x31ff08, 112 B), near match

Candidate: `ParseSceneNodeList.cpp`. Size-equal, `non_reloc_diff=5`.
Every instruction matches except that two callee-saved high registers
are swapped:

| Value | Retail | Candidate |
|---|---|---|
| `"neon_"` string address | `r8` | `sl` |
| `neonState` reference | `sl` | `r8` |

What got it this close:

- a boost-style child-list iterator: `begin()`, `end()`, `operator!=`,
  and `operator*` doing a null-safe `static_cast` from the hook at +4;
- `__builtin_expect(strstr(...) != 0, 1)`, which puts the recursion
  block at the end.

These changes left the swap in place:

- a local `const char*` for the prefix;
- inverting the test;
- swapping the order of the `if`/`else` arms.

## Attempt count: 4 (limit 6)

The kept form and three changes that all left the register swap in place.
