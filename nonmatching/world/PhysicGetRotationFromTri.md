# GetRotationFromTri (nonmatching)

- Symbol: `_Z18GetRotationFromTriii`, retail 0x2afd38, 480 bytes, area world
  (PhysicAttributes.cpp).
- Mode: miami_got_generic_v1.
  - GOT: `_ZN16PhysicAttributes19s_neighborsWrongWayE`,
    `_ZN16PhysicAttributes19s_heightmapPositionE`,
    `_ZN16PhysicAttributes16s_heightmapIndexE`.
  - PLT: `__aeabi_idiv`, `__aeabi_idivmod`, `__aeabi_i2f`, `__aeabi_fsub`,
    `__aeabi_fmul`.
- Best result: size 480/480, non_reloc_diff=14 (6 attempts, budget reached).
- Only remaining difference: in both edge branches retail evaluates the Y
  component (short offset +2) first, keeps it in r7 and stores Y then X.
  The compiled code evaluates X first, whichever order the locals are
  declared in.
- What fixed the rest:
  - index the static tables directly (no cached row pointers);
  - declare `direction` after the first flag read;
  - a separate `direction.Z = 0` before `rotationFromTo`;
  - a named result quaternion (copied out, no NRVO).
