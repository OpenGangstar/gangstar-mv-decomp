# CCustomBatchGridSceneNode IViewCallback/SToProcess/SToDelete D1/D0 (round 11), blocked

- All six destructors measure 0 non-relocation diffs (24 B and 32 B each).
- In retail these are weak COMDAT copies: the destructors, `out()` and all three
  vtables are bind WEAK, and no constructor symbol exists in retail.
- A translation unit has to instantiate the vtables to emit D1/D0. A file-local
  `__attribute__((used))` helper is rejected: "object allocates undeclared section".
- Defining `out()` non-inline gives the wrong binding: "extra definition needs its
  own allocated section matching the retail type/mode".
- Needs a GOT-tool feature that permits an uncredited local emission helper.
  A real retail constructor caller would also work.
- Same blocker for the other weak inline families: IDrawable, CGameFactory,
  CCustomFileSystem, CCustomIrrFactor, CGameBillboardFactory,
  CustomSceneNodeAnimatorFilter.

## Round 13: resolved

Matched under got-tools-v3 as batchgrid-view-callback-dtor and
batchgrid-view-callback-subclass-dtors. `__attribute__((used))` on the inline
destructor emits D1/D0/D2 (and the weak vtable for IViewCallback, an extra).
D2 goes in `discarded_definitions`. For SToProcess/SToDelete, `in()` is declared
without a body so the vtables stay external.
