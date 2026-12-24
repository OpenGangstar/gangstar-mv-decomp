# PhysicAttributes::UpdateDynamicCollisions (`_ZN16PhysicAttributes23UpdateDynamicCollisionsEv`, 0x2b0910, 416 B)

Status: nonmatching after 6 attempts (round 6, worker audio). Unit `physic-attributes-update-dynamic-collisions`, GOT generic mode (got-tools-v2).

Best result: sizes equal at 416 B, 76 non-reloc diffs.

Steps that closed the gap:
- `int i` against the unsigned `size()` (412 -> 416 B; this reproduces the extra index copy in the first loop).
- `unsigned int neighbor`: `lsrs` instead of `asrs`.
- The search loop written with `int k` that is used after the loop (`if (k != 3) Add(other[k])`). This keeps the retail counter and the pointer induction variable.

Remaining differences:
1. **First loop compare.** Retail emits `cmp i, size; blo`. We emit `cmp size, i; bhi`. Per the BRIEF tip, read the size directly
   instead of through the inline `size()` helper. This is untried because the attempt budget ran out.
2. **Register choice.** The GOT base and the 0x90 constant are swapped between r8 and sl, and the neighbour value sits in r1 rather
   than r0. This may follow from item 1.

Data: +32 vector<b2Body*> of dynamic bodies, whose userData (+144) is a Box2DUserInfo freed with Free.
+48 HeightmapLocation* {ushort region, ushort index}. s_neighbors[region][side][index/3] stores the region in its
top 3 bits and the triangle in its low 13 bits; 0x1fff means none.

## Update in the merged PhysicAttributes.cpp unit

The source is now written against the class views of src/game/world/PhysicAttributes.cpp.
412 code bytes against 412, 36 normalized lines. Three more forms gave identical bytes:
reading `finish - start` directly, an inline `index < count` helper on unsigned values, and
STLport's `clear()` through `erase(begin(), end())` with `operator[]` through `begin()`.

Both swapped compares (`i` against the size, `finish` against `start`) stay swapped, so the
operand order does not follow the source. The attempt budget is used up.

## Round 21 (r21-d2)

- r8 and sl: the allocator takes the GOT base (priority 1387) before the 0x90 constant (1182). Freeing the user info with `delete` keeps 85% on that arm instead of about 70% and
  raises the weight of the constant.
- Both compares follow the SSA versions of names inserted by partial redundancy elimination, which come from the list of released names.

A form is written down as the round 21 proposal (medium-low); it has not been compiled. Attempts: 8 counted (6 earlier, 2 in round 21). In round 21 two snippets repeated its first loop (test, free, clear, call) with other names, one of them in the proposed `delete` form. Under the stricter snippet rule these count as attempts, although none was compared with retail and the function itself was not compiled in a changed form.
