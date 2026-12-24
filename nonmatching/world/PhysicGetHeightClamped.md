# PhysicAttributes::GetHeight (clamped overload) research

Inactive source for `_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib`
(0x2aea34, 732 bytes). No credit. Uses the PhysicAttributes.cpp class views plus:

- both `GetHeight` overloads:
  `float GetHeight(const vector3df&, float, int, bool)` and
  `float GetHeight(int, const vector3df&, bool, bool)`
- `vector3d::operator!=`, returning `other.X != X || other.Y != Y || other.Z != Z`

Measured diff: 708 code bytes against 728, 135 normalized lines. The call sequence and the
block order agree. Differences: retail has two more spill slots because it keeps the
`m_infos` pointer in r8 and forms `&m_infos[slot]` again after the `m_dirty` store, and it
holds the final height in a register separate from the compared one.

## Attempts (6)

1. In-place plane-normal test, with early returns or nested ifs: 704 bytes, 281 lines.
2. `const` references for the info record: 712 bytes, 236 lines.
3. `m_infos[slot]` everywhere: 712 bytes, 241 lines.
4. Plane-normal test through `operator!=`: 704 bytes, 155 lines. The inline operator
   changes the branch predictions, which fixes the block order.
5. A `PhysicInfo*` local for the returned record and a by-reference maximum: 712 bytes,
   149 lines; the early return moves up.
6. **Kept:** the pointer also set after the last store, and a by-value maximum: 135 lines.

## Next hypothesis

Find why the record address is formed again after the `m_dirty` store, for example an
inline member that takes the slot and sets the flag or the final height.

## Round 21 (r21-d14, no attempt used)

The saved form was compiled again unchanged in the unit's class views (712 bytes with its pool against 732, frame 44 against 52). The
libcalls agree in kind and order. The differences are:

- Retail keeps the `m_infos` pointer in r8 and the record in r7. It forms the record address again after the `m_dirty` store (0x112)
  and once more for the final store of Z (0x128), all from the same load of `m_infos`.
- Retail copies the clamped height into a second register (r4) on every path to the last maximum.
- Retail has two separate loads of the result, one after the final store and one for the paths without a result. Ours joins them.

The cross product finding of this round does not apply, because the function has no such call. No source form was found that explains the
repeated address. Attempts: 6 of 6.
