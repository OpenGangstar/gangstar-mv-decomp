# Character::correctCrash (0x313fa0, 820 B): nonmatching (near match)

Source: `CharacterCorrectCrash.cpp` (unit `character-correct-crash`,
default mode, removed from config). Its externals are Vehicle::reverse,
the clone `_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_.clone.4`
declared through an asm label, and these PLT imports: fsub, fmul, fadd,
f2d, sqrt, d2f, fdiv, fcmplt, acosf, dcmplt and fcmpgt. Rebuild the unit
from build/combat-tools/cc_ext.json.

The build is 820 B, the same size as retail. The stack layout, register
allocation, call sequence and the `-1..1` clamp all match. One block is
misplaced: the `1.0f` arm of `reverse((stateFlags & 4) ? 1.0f : 0.5f)`
(`movs r1,#254; lsls; b`). Retail puts it at +0x2f6, after the angle
check and before the crashSide == 2 blocks. GCC puts it after the clamp
block at +0x232. This shifts every later branch offset; 166 bytes differ
outside relocations.

Kept form:
- a named `position`, then `away = crashPoint - position`, then
  `center`, which fixes the stack slot order;
- `double distanceSQ = toTarget.getLengthSQ(); double distance = sqrt(distanceSQ);`,
  which shares one f2d between the `< 0.1` test and the sqrt;
- the cosine denominator `-front.getLength() * (float)distance`.

Tried, all worse:
- a float `speed` variable set by an `if`;
- an if/else with two `reverse` calls;
- `center` declared before `away`.
