# Trail::Update (0x2e2430, 264 B), nonmatching

Source: `TrailUpdatePersistCore.cpp`, intended as a generic GOT unit. The
older `TrailUpdate.cpp` research file on main is kept unchanged. This one
is adapted
from WCH Trail::Update, with glitch buffers (`IBuffer::map` through an
`SMapBufferWrite` whose destructor is out of line).

Best result (local opcode diff only; the harness was not run): 123
against 123 instructions, with a 40-line diff that is block layout only.
The instruction stream is the same apart from the PLT `blx`/`bl` pairs.
- Retail places the shared `setVisible(visible)` tail (with the epilogue)
  straight after the live-count test, and the mapped-buffer block after
  it.
- We place the mapped-buffer block first. The first
  `trailPointCount <= 0` test is also inverted (`bgt` plus `b`, instead
  of `ble`).

Needed to reach this point:
- an inline `SPrimitiveStream::setRange(count, 0, vertexCount)`, so the
  stream pointer is loaded once;
- a single `bool visible` passed to one `setVisible` call.

Tried, without effect: `__builtin_expect` either way on the index-count
test and on the loop condition (worse), and an early-return form.

## Attempt count: at least 10 (limit 6)

Trail-Update-research.md lists six candidates and this note implies at least four more.

## Diagnosis, round 21 (r21-d6, no new attempt)

The saved form was recompiled unchanged.

Simulation of block reordering (`rollout/bbro-sim`, which gives the real order for the saved form) gives retail's order
when the mapped-buffer arm of `activeIndexCount > 0` has a probability between 30 and 45 percent and the block
frequencies follow from it. The saved form has 85 percent in the final CFG: 73 for `> 0`, 61 for an early return. No
source form that lowers it is known.

Free recheck 2026-12-25 (not counted): `TrailUpdatePersistCore.cpp` in today's `tu-trail`: 264/264 bytes, 205 differing bytes.
