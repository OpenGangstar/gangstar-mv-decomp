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
