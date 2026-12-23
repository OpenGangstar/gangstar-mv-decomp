# BulletTraceManager C2 (0x30b648, 950 B) and C1 (0x30ba00, 992 B) - nonmatching (block order)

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
