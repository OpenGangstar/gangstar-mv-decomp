# Vehicle::SetUv(bool) near miss

- Symbol: `_ZN7Vehicle5SetUvEb`, retail 0x34e0f8 (Thumb), 460 bytes, unit `tu-vehicle`.
- Source: `VehicleSetUv.cpp`, form 6: 460 bytes. Four instructions differ. Attempts: 6 of 6, the limit. No credit is claimed.

## Remaining difference

In the copy loop (0x34e1e2 to 0x34e1ea) ours loads and stores `y` before `x`; retail does `x` first. Registers,
stack slots, block order and every other instruction are equal.

## Next step

Swap the order in which the two locals `u` and `v` are declared, or the order of the two stores. Either is a
one-line change to form 6 and was not compiled, because the attempt limit was reached. It needs a ruling
for one more form.

When it matches, the strings need these `local_rodata` rows: `car_body-mesh-morpher-skin` at 0x5c1ec4 and
`car_body-mesh-morpher` at 0x5c1b44 lie outside the rows of this unit (probably `merged_foreign`);
`car_body-mesh` is at 0x5c2a40.

## Forms

| Form | Change | Changed lines | Learned |
|---|---|---:|---|
| 1 | first version, direct call for the first name | 278 | |
| 2 | plain loop over the three names with `break`; `getStream(index)` | 235 | the name loop is equal |
| 3 | streams addressed as `this + 1`; `--i >= 0` loop; signed vertex counter | 143 | the stream offset is equal |
| 4 | raw `buffer` pointer beside the owning pointer | 85 | the buffer stays in r8 |
| 5 | `getElement<T>(data, unsigned index)` | 85 | one counter copy serves both addresses |
| 6 | target address before the source address, two float locals | 11 (7 are literals) | see above |

The control flow came from the listing and was checked against the Ghidra decompilation.
