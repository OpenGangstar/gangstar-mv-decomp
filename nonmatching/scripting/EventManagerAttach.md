# EventManager::_attach / _detach research

Symbols `_ZN12EventManager7_attachEiP14IEventReceiver` (Miami Thumb
`0x370e1d`, 142 bytes) and `_ZN12EventManager7_detachEiP14IEventReceiver`
(`0x370ef1`, 180 bytes), both GOT-free. The checkpoint source is
`EventManagerAttach.cpp` (attempt A6 form). Its unit was removed from config
and objdiff.

Miami keeps `std::map<int, std::list<IEventReceiver*, GameAllocator<...> > >`
(STLport). The source declares minimal `std::map`, `std::list` and
`stlp_priv::_Rb_tree` views whose out-of-line members mangle exactly to the
retail names (checked with `arm-eabi-nm`).

## Flags

```
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
-mtune=xscale -fno-strict-aliasing
```

Externals:

- `_Z11CustomAllocj` (0x2816a9)
- `_Z10CustomFreePvi` (0x2813b9)
- `_ZNSt3mapIiSt4listIP14IEventReceiver13GameAllocatorIS2_EESt4lessIiESaISt4pairIKiS5_EEEixIiEERS5_RKT_` (0x370d7d)
- `_ZN9stlp_priv8_Rb_treeIiSt4lessIiESt4pairIKiSt4listIP14IEventReceiver13GameAllocatorIS7_EEENS_10_Select1stISB_EENS_11_MapTraitsTISB_EESaISB_EE5eraseENS_17_Rb_tree_iteratorISB_SF_EE` (0x370ead)

## Attempts (6 of 6 used, both functions built together)

| # | Change | _attach | _detach |
|---|---|---|---|
| A1 | Iterator structs, tree iterator with copy ctor, inline `find` | size differs: key/list compare order, redundant `entry != end` check threaded away, insert reloads `prev` | size differs |
| A2 | `std::less` functor compares; STLport `insert` with `prev` local | insert fixed; both key compares now reversed | size differs |
| A3 | `!(key < k)` and `key > k`; list `_List_iterator_base` + copy ctor | key compares fixed; still threaded | size differs |
| A4 | `find` wraps pointer-returning `_M_find` (STLport shape) | no change in threading | no change |
| A5 | STLport by-value `operator!=` on both iterators | no change | no change |
| A6 | Tree iterator without user copy ctor | redundant `entry != end` check and empty-tree `y = header` path now match retail; list loop shape differs (kept) | not rechecked in detail (by-value erase needs a non-trivial iterator) |

## Remaining diff

- `_attach` (A6): everything up to the list loop matches. Retail rotates the
  receiver loop as `b check; body; check: cmp it, end; bne body`, with the
  push_back block straight after the loop. A6 (non-trivial list iterator)
  duplicates the first exit test at the loop head and puts `return false`
  before the push_back block.
- `_detach`: retail keeps `this` in r8 and `this + 4` in r7 and reloads the
  root as `[r8, #8]` in the second lookup. It also keeps the redundant
  `entry != end` check (the same threading issue as `_attach` before A6).
  The list exit compare is `cmp end, node`.

## Next hypothesis

Use a trivial list iterator (A2 form) with the A6 tree iterator for
`_attach`, then fix any compare-order residue. For `_detach`, `erase(iterator)`
takes the iterator through an invisible reference in retail (`add r1, sp, #4`),
so the tree iterator must be non-trivially copyable there. Split `_detach`
into its own unit and try an iterator whose copy constructor is trivial for
GCC's threading, but which is still passed by reference: for example a
user-declared destructor instead of a copy constructor.
