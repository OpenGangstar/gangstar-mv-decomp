# EventManager::raise research

Symbol `_ZN12EventManager5raiseERK6IEvent`, Miami retail Thumb `0x370ffd`,
110 bytes, GOT-free. The checkpoint source is `EventManagerRaise.cpp` (attempt
A3 form). Its unit was removed from config and objdiff.

## Flags

```
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
-mtune=xscale -fno-strict-aliasing
```

External: `_ZN12EventManager7refreshEv` (0x370fa5).

## Attempts (6 of 6 used)

| # | Change | Result |
|---|---|---|
| A1 | Map node as one struct, `find` returning a node pointer, raw list loop | size differs (104): find's `y = header` threaded into the not-found exit |
| A2 | Separate `RbNodeBase`, node count field | size differs (104), same threading |
| A3 | Map and list iterator structs (trivial copy), `find` wraps a pointer-returning `findNode` | 110 bytes, one diff: list loop `cmp r4, r7` where retail has `cmp r7, r4` (kept) |
| A4 | A3 with list `operator!=` written as `!(a == b)` | same single diff |
| A5 | A3 with `last = list.end()` hoisted before the loop | compare order fixed, register allocation broken (size differs) |
| A6 | A3 with `list.end() != it` | same single diff |

## Remaining diff

Only the list loop exit compare at +0x5e: retail `cmp r7, r4` (end, node),
A3 gives `cmp r4, r7`. Branch targets and everything else match.

## Next hypothesis

The real STLport `_List_iterator::operator!=` takes a by-value
`const_iterator` that is converted from `iterator` through a user copy
constructor. In `_attach` research (see `EventManagerAttach.md`) a user copy
constructor on the map iterator changed jump threading, so give it to the
list iterator only. Try the list iterator with STLport's
`_List_iterator_base` plus a by-value const_iterator compare, keeping the map
iterator trivial.
