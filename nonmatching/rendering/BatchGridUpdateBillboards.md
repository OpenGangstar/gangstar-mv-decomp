# CCustomBatchGridSceneNode::updateBillboards (0x2d1084, 1432 B)

Source: `BatchGridUpdateBillboards.cpp`, a copy of the unit `tu-batch-grid` with the
candidate added. The unit's other 24 functions stay equal at measure.

Status: nonmatching, 5 attempts (limit 6).

| attempt | size | bytes that differ, relocations excluded | change |
|---|---|---|---|
| 1 | 1448 | not recorded | first form |
| 2 | 1416 | not recorded | block structure of retail |
| 3 | 1428 | 548 | `getLengthSQ`, unsigned `operator[]`, `transformPoint` helper |
| 4 | 1432 | 280 | the loop advances `first` itself |
| 5 | 1428 | 405 (shifted) | sign test written out in place of a temporary vector |

## Remaining difference

Attempt 5 has every block, call and floating-point operation of retail in the same order.
What differs is register allocation, and one extra copy in retail:

- Retail negates the angle into r3 and copies it to r5 (0x2d1490); ours negates r5 in place.
- Across calls retail keeps `j` in r8, `center.Y` in r9, `center.X` in fp, and spills the
  cosine and the address of the first vertex. Ours keeps `j` in r9, `center.Y` in sl, the
  first vertex address and later the cosine in fp, and spills `center.X`.

IRA orders these by frequency. In ours the block after the 0.01 test has frequency 900 and
the vertex loop 9100. `center.X` costs 16144 and the cosine 16720, so the cosine wins.
Below a frequency of about 860 `center.X` would win, and below about 720 `j` would be
coloured before the loop counter and get r8, as in retail. So retail probably gives the
part after the test a lower frequency. This is an inference from the costs, not tested.

Ours gets 71% there because the `continue` block calls the destructor of the mapped
positions, which predicts that block as unlikely. The prediction would be even if the
other side also held a call at that point, or if the destructor were already inlined.
The destructor is not inlined early because `IBuffer::unmap` is folded into it, and that
happens because it has only one caller in this source. Another function of the retail
unit that maps a buffer would change this.

## Next form

Retry after another function that calls `IBuffer::unmap` is in the unit. The extra copy at
the negation suggests that the angle had its address taken, for example by a helper with a
`float&` or `const float&` parameter.

Retail's CreateCollisionsList (0x2d161c) is such a function: it inlines `IBuffer::unmap`
twice. A near miss of it is in BatchGridCreateCollisionsList.cpp. Until it matches, this
unit has no second user, so the sixth attempt was left unused.

## Findings

- `-other.Y * Z + other.Z * Y` and so on is the operand order of the engine's
  `crossProduct`, as in the other units.
- `acosf(clamp(x, -1.0f, 1.0f))` with reference parameters gives retail's constant paths:
  below -1 the angle is pi and the 0.01 test is skipped, above 1 the billboard is skipped.
- `offset.getLengthSQ() >= maxDistance` compares as retail does.
- `a - 0.0f * z` becomes `a + z * -0.0f`. Retail has this term in both offsets.
- The position stream must be reached as `this + 1` of the 20-byte header.
