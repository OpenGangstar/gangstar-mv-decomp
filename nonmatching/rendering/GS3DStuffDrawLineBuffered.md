# GS3DStuff::draw3DLineBuffered (0x29275c, 280 B), near match

- Unit shape: GOT (miami_got_generic_v1, got-tools-v3). The three overflow
  callees are GCC IPA clones (`.clone.22`, `.clone.28`, `.clone.27`), reached
  through asm-label extern declarations. The clones drop `this` and the
  `__false_type`/`__true_type` tag: (pos, const T&, n, atEnd).
- Best result: 280 = 280 bytes, non_reloc_diff 2 at +0x66. The second
  `BufferedLineColor.push_back(color)` compare: retail has `cmp r0, r3`
  (finish, end), compiled has `cmp r3, r0`. The other five push_backs match.
- Needed for the near match:
  - placement `operator new(unsigned int, void*)` declared without `throw()`, so
    GCC emits no null check;
  - a user-written `vector3d` copy constructor, for the per-member ldr/str copy.
- Attempts (6/6, round 13):
  1. `throw()` placement new: 340 B, null checks.
  2. Plain assignment: 300 B, ldmia struct copy.
  3. No-throw placement new plus member-wise vector3d copy ctor (this file).
  4. Color condition written `_M_end_of_storage != _M_finish`: diff 29.
  5. Color store as `*_M_finish = value`: same diff 2.
  6. Inverted if/else in the color push_back: same diff 2.
- Lead: the setupRenderLayer form (an iterator-style `!(a == b)` with
  `-fno-tree-ch`) was not tried for the color condition.
