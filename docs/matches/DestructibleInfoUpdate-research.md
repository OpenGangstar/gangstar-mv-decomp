# DestructibleInfo::update research

## Update 2026-12-25: matched

Byte-exact (1436 bytes) in `src/game/world/PhysicAttributes.cpp` without hints, attempt 14 (3 in round 31).

12. `y` declared before `x` and `const float z` named after both: 4 bytes differ. The slot order follows the pseudo numbers as
    predicted: named locals in reverse order of declaration.
13. `rise` set to 0.04 and changed under its own test, `x` and `y` loaded before a second test: 101 bytes differ. The other arm was
    copied, and `y` was not substituted into `y *= 3.0f`.
14. **Match:** `const float rise = ext->type == 2 ? 0.08f : 0.04f;` as a test of its own, before the if/else that sets `x` and `y`.

**Cause of the last 4 bytes.** Reload hands out r1, r2 and r3 in rotation in the order of the instruction chain. Retail loads
`push.X` and `push.Y` through r2 and r3, which fits only if that arm stands at the very end of the chain. Jump threading puts its
copies there. With two tests of the same condition, the join block between them holds only the PHI of `rise`. The path of the first
predecessor (type 2) keeps the original block and the other path gets the copy. A block with a PHI is no forwarder, so the arm that
follows is merged into the copy and moves to the end with it.

The function stands before `Clean` in the source file. At its retail address order, before `SetPhysicInfo`, the unit no longer
matches (`CollisionMesh::intersectLine` changes its registers).

The text below is the earlier history. The inactive source it mentions was removed.

Inactive patch for `_ZN16DestructibleInfo6updateEj` (0x2ac54c, 1436 bytes). No credit.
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

## Round 30 (r30-w1, 6 attempts; attempts so far: 11, parked)

Best form: attempt 11, **1436 of 1436 bytes, 15 bytes differ**. It is saved as `DestructibleInfoUpdate.patch` against
`src/game/world/PhysicAttributes.cpp`; it replaces the older `DestructibleInfoUpdate.cpp`. All instructions, the block order and
all registers agree except the stack slots of two offset components and the two registers that load them.

6. Mappings as scope objects (`StreamMapping`, destructor unmaps), all four objects declared before the index test: 1436 bytes,
   596 differ. The second half is entered with 51 percent, so the call heuristic still counts. The destructors are inlined
   before the profile pass, and the first block on the returning path contains no call.
7. The same objects declared **after** the index test: 1432 bytes, 707 differ, but the block order is now retail's. The
   constructors are inlined before the profile pass and leave their own block, so the first block after the test no longer
   contains the call of `GetInstance` and the call heuristic is not applied: 80.1 percent.
8. `first` and `end` as `unsigned short`, the segment extension read like in `DestructibleInfo::Hit`: 1432 bytes. The three vertex
   loops agree (the conversion to `int` is a statement of its own and becomes the loop variable before the test).
9. `const float time = (float)elapsed` as a named value, and the byte offset of the extension as a named value: 1436 bytes,
   21 differ. With the conversion written in the expression, the front end always puts the plain variable `rise` second.
10. `offset = push * 3.0f` and `offset = push`: the same 21 bytes.
11. **Kept:** `x` and `y` as locals, `offset` constructed from them, `box->translate(offset)`: 15 bytes differ.

### What is left

The three components have equal spill costs, so their stack slots follow the pseudo register numbers. Retail has Z at sp+12, X at
sp+16 and Y at sp+20, so the order of the numbers is Z, X, Y. The dumps of attempts 9 and 11 show how the numbers are given:
scalarized members first, then named locals in **reverse** order of declaration, then compiler temporaries. In attempt 11, Y is 188,
X is 189 and Z, still a temporary, is 205.

Next form (not compiled, the limit for this visit was reached): make Z a named local declared after the other two and declare Y
before X, for example `float y; float x; float rise = 0.04f;`, the test, `const float time = (float)elapsed;`,
`const float z = rise * time * (...);` and `const vector3df offset(x, y, z);`. The numbering above then predicts Z, X, Y. The
other values keep their order relative to each other.

These points come from dumps and bytes; no match has proved them yet.
