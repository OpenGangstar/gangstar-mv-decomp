# CustomSceneNodeAnimatorSnapShot::computeAnimationValues (0x2dc554, 80 B), near miss

- Unit shape: GOT (miami_got_generic_v1). It has no GOT references; memcpy is
  a PLT import.
- Best result (this file): 88 vs 80 B, non_reloc_diff 56.
- Retail shares one loop latch (`i++; cmp count, i; bgt`) between the
  flag-zero path and the memcpy path. It keeps target in r8, source in r7 and
  count in sl. The compiled loop duplicates the latch into the memcpy path,
  and register allocation differs (count r8, source sl, target r7).
- Attempts (6/6, round 13), none closer than 84 B:
  1. Plain loop (this file): 88 B.
  2. `size = 0` default, with `source += size` outside the if: 90 B.
  3. `-fno-tree-ch`: 84 B, and the header is no longer rotated.
  4. `continue` form: same as 1.
  5. `const` locals plus a redundant loop condition: same as 1.
  6. `__builtin_expect(flag, 0)`: 84 B.
- Lead: index the arrays through pointer iterators, or check whether the
  virtual slots 28/29 are reached through a helper.
