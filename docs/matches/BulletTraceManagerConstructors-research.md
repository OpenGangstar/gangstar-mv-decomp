# BulletTraceManager C2 (0x30b648, 950 B) and C1 (0x30ba00, 992 B) - matched

## Update 2026-12-25: matched

Both constructors are in `src/game/combat/BulletTraceManager.cpp` (`tu-bullet-trace-manager`, EXACT with 16 selections).
Attempts: 25 for each constructor (5 in round 29, one of them only for the `reset` helper, two after the constructors already had
retail's bytes).

The open block order came from the shape of the release function. Retail has
`glitch::intrusive_ptr_release(const ISharedMemoryBlockHeader<CVertexStreams>*)` at 0x505ecd, so the count lives in a base class
`ISharedMemoryBlockHeader<T>` and the release takes a pointer to that base:

- The conversion from `CVertexStreams*` to the base keeps GCC from inlining the release early into `~intrusive_ptr`. The null test
  there then keeps 78.35% (pointer, early return and call heuristics) instead of 89.9%.
- The release destroys the object explicitly and calls `operator delete`, as the retail copy does without a null test. Its test gets
  39% (early return 61% and call 29%).
- With 78.35% the simulator accepts 37 to 50% for the release in the constructors, `D1`, `D2` and `render`. All five functions
  match, and the `__builtin_expect` that `D1` and `D2` needed is gone. The earlier search only used 89.9%, where 39% fails.

`delete static_cast<const T*>(header)` gives 61% and does not match (form 21).

Two retail clones are uncredited local extras: `CVertexStreams::setStream(...).clone.3` (0x30b0c0) is byte-verified,
`SMapBufferBase<...>::reset(...).clone.0` (0x30b0fc) is not. Its retail block order needs a probability of 45 to 50% for the test of
the new buffer; an `if` gives 78%, a boost safe-bool test 85% and a one-case `switch` the right order but extra null tests.

## Earlier notes (nonmatching)

Unit `tu-bullet-trace-manager`, its flags unchanged, measured with `tryunit --measure`. Six forms were
compiled, which is the limit. One source body gives both constructors.

Everything except one placement matches: the instructions, registers, stack frame, loops, literals and
calls. The remaining difference is where GCC puts the two `delete streams` blocks (the releases of the
old and the temporary `CVertexStreams` pointer). Retail puts them directly after the epilogue, before the
slow half of the inlined `IBuffer::unmap`.

| Form | C2 size (retail 950) | C1 size (retail 992) | Position of the delete blocks |
| --- | --- | --- | --- |
| 1 | 952 | 998 | last; also the clones were not split off, `refresh` tests merged, counter set after the vtable |
| 2 | 1024 | 1068 | right place, but `setStream` was inlined |
| 3 | 952 | 996 | last (`__builtin_expect(count == 0, 0)` in the release) |
| 4 | 942 | 984 | inline (no hint) |
| 5 | 948 | 992 | right place, but `__builtin_expect(count > 1, 1)` in `unmap` moves the `refresh` and `unmap` blocks |
| 6 | 942 | 984 | inline (explicit destructor call plus `operator delete`, no hint) |

The source here is form 3 with two later corrections: `createBuffer`'s second argument is 1 (confirmed by
forms 4 to 6), and `reset` tests the buffer first (confirmed by form 5). This exact combination was not
compiled. From forms 3 and 4 it should differ from retail only in the position of the delete blocks.

What was needed, and holds in the measured forms:
- `SReferenceCount` as a base of `IReferenceCounted`, so C1 sets the count before the vtable pointer.
- `const int corner = i % 3;` before the position store.
- Separate getters for bits 3 and 1 in `refresh`.
- `SMapBufferBase::reset` defined outside the class: GCC specialises it into a local copy (118 B, retail
  0x30b0fc). Only r5 and r6 are swapped against retail.
- `setStream` as a noinline file static without the constant flag: byte-equal opcodes to the retail local
  copy at 0x30b0c0 (58 B).

Without a hint the release also breaks the matched D1 and D2 destructors, so it needs one there.
Next idea: a prediction between "even" and `__builtin_expect` for the release (roughly 20 to 30 %), or a
separate release path for the constructor's assignment.

## Block order analysis (round 21)

The saved form was recompiled unchanged. The block order simulator reproduces its order for C1 and C2. It gives retail's order
(both delete blocks directly after the epilogue, temporary first) only if each release test has a probability of about 45 to 50 %. The
hint gives 0.04 %, which puts the blocks last. 37 to 44 % and more than 50 % put them inline.

14 test functions with spellings of the release (`--count == 0`, `!--count`, a getter, `<= 0`, early return, a `bool` result,
an explicit destructor call) were compiled. They repeat the release of the saved forms, so they count as attempts: 20 in
total for each constructor, over the limit of 6. In a release function that is inlined late, the test gets 61 % from the
early return heuristic, or 39 % with an explicit destructor call. This agrees with forms 4 and 6, whose blocks were inline.

Not tested: a comparison of the decremented count with zero has no heuristic of its own. The test would have 50 % if it were
predicted inside a function that continues after it, that is, if the release and the pointer's destructor were inlined before the
prediction pass. No source form for this is established, so there is no proposal.

Free recheck 2026-12-25 (not counted): `BulletTraceManagerConstructors.cpp` in today's `BulletTraceManager.cpp` (0x30ba00): 992/992, 47 differing bytes.

Free recheck 2026-12-25 (not counted): `BulletTraceManagerConstructors.cpp` in today's `BulletTraceManager.cpp` (0x30b648): 948/950, 61 differing bytes.
