# DestructibleInfo::update research

Inactive source for `_ZN16DestructibleInfo6updateEj` (0x2ac54c, 1436 bytes). No credit.
Uses the class views of PhysicAttributes.cpp.

Measured diff of the kept source: 1424 bytes against 1432 (last instruction offsets), 128
lines. The first half agrees except for three instructions in the vertex loop; every
call, load, store and float operation of the second half agrees apart from registers.

## Attempts (5)

1. Loops counted from zero over `first + i`, streams as a named member: 324 lines.
2. Filter setter with one shape load, streams reached with `this + 1`: retail keeps both the
   stream block and the stream pointer (210 lines).
3. Copy loops over the vertex index with a separate table counter, early return for index
   -1: the first half agrees (158 lines).
4. **Kept:** the turn loop has a vertex index beside its counter, `(float)elapsed * rise`:
   128 lines.
5. Saving and turning moved into static inline helpers: 212 lines, the same block
   frequencies as form 4.

## Open

- Retail keeps the batch mesh in r11 and spills the converted elapsed time; this source does
  the opposite.
- Retail places the last-mapping paths of the second half and the type 2 push before those of
  the first half and the type 2 angle. The bbro dump of form 4 gives the first-half paths a
  frequency of 26 and the angle path 18; retail's order needs both below the second-half
  commit paths (7).

## Next hypothesis

Find what lowers the frequencies of the first half's unmap paths and of the angle selection.
The register differences probably follow from those frequencies.

Free recheck 2026-12-25 (not counted): `DestructibleInfoUpdate.cpp` in today's `tu-physic-attributes`: 1428/1436 bytes, 713 differing bytes.

## Round 29 (r29-w1, diagnosis, no attempt used; attempts so far: 5)

The saved form was rebuilt unchanged with the profile and bbro dumps: 1428 bytes, 713 different. The block order can be
computed from the thresholds of the trace finder in bb-reorder, and it corrects the hypothesis above: the first half does not need
lower frequencies.

- Retail's cold blocks form two groups, each sorted by frequency: first the two unmap paths of the second half, the type 2
  push and the second half's commit calls, then the unmap paths of the first half, the type 2 angle and the first half's commit
  calls. A block gets into the first group when its predecessor ends a trace. That happens when the predecessor runs in at
  least half of all calls (first round, threshold 50 percent of the entry frequency) and its best successor does not.
- So `count > 1` in the second half has at least 50 percent and in the first half less. The factor for `if (vertices)` is 69.8 percent
  (pointer and call heuristics), the first half is entered with 69.8 percent, which gives 48.7 percent. The second half
  must then be entered with at least 71.6 percent. The type 2 push needs 68.5 percent, the same direction.
- The saved form enters the second half with 62.2 percent: `segmentIndex == -1` 28, call 71, early return 39 percent combined.
  Without the call heuristic it is 80 percent, and without call and early return 72 percent. Both fit; only the call heuristic
  is in the way.
- The call is `Application::GetInstance()`, the first statement after the test. The heuristic cancels out when the path that
  returns also contains a call at that time. A local object with a destructor, constructed before the test, does this if the
  destructor is inlined only by the late inliner and then folds away.

The engine has such types: `glitch::video::SVertexStream::SMapBuffer<T>` and `CPrimitiveStream::SMapBuffer<T>`, with a default
state, `reset(stream, access)` and a destructor that unmaps. The order at the end of both halves (vertices, indices, buffer,
mesh) is the order of such destructors. If they are declared before the test, buffer and mesh have to be declared there as well,
which changes how these two are assigned.

Next: write both mappings as such scope objects, find a declaration order that puts a destructor call on the returning path, and
check the 71.6 percent in the profile dump first. One attempt is left before the limit of 6.
