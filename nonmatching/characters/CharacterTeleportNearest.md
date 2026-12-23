# Character::teleportToNearestTriangle(unsigned short) (0x316728, 274 B) - nonmatching

Source: `CharacterTeleportNearest.cpp`. Externals: Character::isInAVehicle/goToIdle,
PhysicAttributes::GetRandomDestination/Init/GetHeight, quaternion::rotationFromTo,
quaternion::operator* (0x30be20), __aeabi_fsub.
Same size, same stack layout, same calls. The only difference is the order of the stores that
initialise the quaternion (0,0,0,1) and the up vector (0,0,1) before the scene-node vt+56 call.
Retail writes all of the quaternion, then up.Y and up.Z, then up.X after the node load. Ours
interleaves the two objects.
Attempts (4): up as a temporary (stored after the call); up local after the quaternion (current,
closest); up local before the quaternion (larger); quaternion ctor with body assignments (same
bytes as current).

## Round 20 diagnosis (r20-layout; the saved form was recompiled unchanged, no new form compiled)

The code differs only in sched2, in the order of eight consecutive instructions:
- retail: rotation.Y, .Z, .W, .X, up.Y, up.Z, load of `sceneNode`, up.X
- ours: rotation.Y, .Z, up.Y, rotation.W, up.Z, load of `sceneNode`, rotation.X, up.X

Cause (`196r.sched2`, verbose): all these stores are independent in ours, because GCC knows from the declarations that `rotation` and `up`
do not overlap. They are then ordered by priority (rotation.X and up.X do not block the `sceneNode` load and come last) and by the
number of dependent instructions. Retail's order needs a dependence from every `rotation` store to the `up` stores. Then all four
`rotation` stores come first, up.Y and up.Z follow, and up.X still comes after the load.

Snippets with other types gave the source shape. With a local object, a constructor, `set()`, a copy, an inline function that returns the object, a
pointer, a union or a `const` object, the stores are interleaved as in ours. When the second object is a **temporary bound to a
const reference** (`const Axis& up = Axis(0.0f, 0.0f, 1.0f);`), or an array element, all stores of the first object come first, and its
X store comes after its other three, as in retail. Registers and stack slots are the same in all versions. West Coast Hustle's matched
PlayerTest.cpp has exactly this idiom: `const vector3d<float>& up = vector3d<float>(0, 0, 1);`, then
`getAbsoluteTransformation()`, then `rotation.rotationFromTo(up, vector3d<float>(matrix[8], matrix[9], matrix[10]))`.

### Proposed form (not compiled)

One line changes in `CharacterTeleportNearest.cpp`:

```cpp
    quaternion rotation(0.0f, 0.0f, 0.0f, 1.0f);
    const vector3df& up = vector3df(0.0f, 0.0f, 1.0f);
```

In Character.cpp the first line is `glitch::core::quaternion rotation;`; its default constructor writes the same values.
Prediction: 274 bytes and no difference. It covers the only difference. Confidence about 88%. None of the four attempts used a
reference; attempt 1 passed the temporary directly as an argument, which builds it after the call.
Attempts: 4, unchanged. Two are left, so no extra attempt is needed, but this form was not compiled here because the task was diagnosis only.
