# CameraManager::updateFreeLook (0x351048, 668 B)

## Update 2026-12-26: matched (r37-w7, attempt 20, the first form of round 37)

The source is in `src/game/core/CameraManager.cpp`, unit `tu-camera-manager`: 668 of 668 bytes, and all 26 functions of the unit are EXACT.
It is the form that the round 36 section calculated, compiled as written there. `getLookAxis` takes the object pointer instead of a reference to the
camera member. Nothing is then left of the block in front of the test, so the first part of the body gets 39% of the block's frequency (1720 of 10000),
inside the window of 1370 to 1870. This exchanges `hud` and `&axis` to retail's r8 and r7.

Inferred, because nothing in retail shows them: `isOptionSet`, `testCamera`, `findLookAxis` and the struct `FreeLookOptions` with its `extern template`
declaration. They only reproduce the branch estimates and are probably not the original spelling. The look axis text is a plain literal, which GCC puts at retail's
address 0x5c2bac.

The earlier research follows. The saved patch is in the history of `nonmatching/core/CameraManagerFreeLook.patch`.

Candidate: `CameraManagerFreeLook.cpp`. It compiles to 688 B against
retail's 668 B, with `non_reloc_diff=418`. Every call, constant and
data flow matches:

1. The debug-camera and HUD/free-look gates, then the up vector
   (0,0,1).
2. The look axis is `getLookAt() - getPosition()`. The
   `vaxis.x--%d...` sprintf goes into a `new char[100]`, freed with
   scalar `delete`.
3. The axis is flattened and normalised, then rotated by an inline
   float `rotateXYBy(90.0)`: cos and sin are folded from double, giving
   the 0x248d3132 constant and the `+0` centre adds.
4. `updatePosition(speed, targetPos, getDistanceFrom, up, axis, 80, 45)`,
   where speed is `dt*0.001f`.
5. On the player camera, `target->vf0x128(up.crossProduct(getFacing()))`.

The remaining difference is register allocation and frame size:

- Retail keeps `deltaTime` in sl and spills `&up` to sp+24, with a
  frame of 108 B.
- The candidate spills `deltaTime` to sp+24 and keeps the HUD pointer in
  fp, with a frame of 116 B.

These variants all produced an identical result: a nested-if body, a
zero-initialised speed, and an explicit centre-less `rotateXYBy`.

## Attempt count: 4 (limit 6)

The kept form and three variants with identical bytes.

## Round 21 (r21-d23)

The saved form was recompiled unchanged: 688 of 668 bytes, as recorded. No changed form was compiled (three identical
variants end the attempts). Compared with the exact functions around it, the saved form is out of date:

- **Cross product.** Retail computes `-f.Y + f.Z * 0`, `-f.Z * 0 + f.X` and `-f.X * 0 + f.Y * 0`, only with additions. This is the
  `crossProduct` of the exact `FollowCamera.cpp` (`-other.Y * Z + other.Z * Y`, and so on). The zeros are
  constants, while this form reloads the `up` that was passed to `updatePosition`. So the vector is a fresh one:
  `vector3df(0.0f, 0.0f, 1.0f).crossProduct(currentCamera->getFacing())`.
- **Vector class.** The unit `CameraManager.cpp` has an empty default constructor and memberwise copy operations. This form has a zeroing
  constructor and implicit copies. That may explain the store order of `axis` and the 8 extra frame bytes.
- **Block order, open.** Retail keeps both `freeLook` tests directly after the `controls[90]` tests. In this form the first
  `controls[90]` test is predicted at 50%, so the `freeLook` block has frequency 4493. The block ordering pass needs 5000 in its first
  round and otherwise places the block at the end. Retail's `controls[90]` is therefore probably predicted false with more than 55%.
  The call heuristic would do that if the block after the test contained the `getLookAt` call. Here the constructor
  of `up` ends that block first.

There is no complete proposal because of the block order. The first two changes belong in any later attempt. Attempts used: 4,
with the stop rule reached.

Free recheck 2026-12-25 (not counted), `CameraManager::updateFreeLook` (0x351048): `CameraManagerFreeLook.cpp` in today's `tu-camera-manager`: 692/668, 443 differing bytes.

## Round 29 (r29-w5, attempts 5 and 6, parked at the limit of 6)

`CameraManagerFreeLook.patch` is the better form. It applies to `src/game/core/CameraManager.cpp` and uses that unit's own classes. It replaces the
older `CameraManagerFreeLook.cpp`, which is in the history of this file.

| Form | Size | Bytes that differ outside relocations | Change |
| --- | --- | --- | --- |
| 5 | 676 | 442 | the unit's vector class, the `crossProduct` of FollowCamera.cpp on a fresh `vector3df(0, 0, 1)`, the speed as a conditional expression in the argument list |
| 6 | 672 | 395 | `vector3df up; up.set(0, 0, 1)`; `toSeconds(milliseconds)` for the product (inlined early, so without effect) |

Settled:

- The frame is retail's 108 bytes, and the cross product, the angle helper and the last part of the function are retail's.
- The speed is computed inside the argument list: retail loads the virtual function before it tests the key.
- **An inlined constructor hides a call from the profile pass.** On ARM a constructor returns `this` through a label that GCC treats as a user label. Blocks are not
  merged over such a label. After `vector3df up(0, 0, 1)` the `getLookAt` call is therefore in a second block, and the call heuristic (29%) does not
  apply to the test before it. With a default constructor and `set` the call is in the first block. The test is then 29% to 71%, and the first
  `freeLook` test stands in line as in retail.

Open:

- The second `freeLook` test is at the end of the function. The simulator gives retail's order for the whole function when the key test before it is also 29%
  to 71%, with 50% for the `freeLook` test itself. The call heuristic gives exactly that if the block with the speed product contains a call when the profile pass
  runs, so a helper that is inlined late. A plain `toSeconds` is inlined early. What the helper is in retail is not known.
- Registers: retail has `milliseconds` in sl, this form spills it. Look at it again when the block order is right.

Attempts: 6.

## Round 30 (r30-w8): attempts 7 and 8, parked

| Form | Size | Bytes that differ | Change |
| --- | --- | --- | --- |
| 7 | 672 | 395 | `toSeconds` as a function template with an `extern template` declaration |
| 8 | 676 | 394 | the whole choice `pressed or not freeLook ? seconds : 0` in a member template with an `extern template` declaration |

- Both helpers are still inlined before the profile pass, although GCC may not emit them here. They call nothing and are short, and the early inliner
  accepts such functions. The late inlining that matched Teleport::Update needs a helper that contains a call or is much longer.
- In form 8 the simulator gives retail's block order when only the first key test is changed to 39%, with 50% for the `freeLook` test.
- The units `tu-camera-manager`, `tu-race`, `tu-debug-console` and `tu-sound-manager` stay exact with `-finline-limit=72`; `tu-day-time` and `tu-cash` do not.

Attempts: 8.

## Round 31 (r31-w5): no form compiled, 8 in total

The open point is unchanged: the block with the speed product needs a call in the profile pass that is inlined later. `-fno-early-inlining` would do
that, but it is ruled out as a unit flag, because it changes 6 of the 25 selected functions of `tu-camera-manager`. The listing shows no
trace of a helper with a call of its own, so no form was justified.

## Round 32 (r32-w4): no form compiled, total unchanged

The saved form was rebuilt unchanged with dumps: 672 of 668 bytes, 395 differing without relocations. In the block order simulator retail's order needs the first
key test at 29 to 39 percent, together with at least 50 percent for the free-look test, or 50 percent together with at least 71 percent for the second
test. A joined bool gives 50 and 50, and a nested conditional expression does not give these values either. No form was justified.

## Round 33 (r33-w1): no form compiled, 8 in total, parked

Form 6 was rebuilt unchanged with profile, IRA, block order and scheduling dumps (672 of 668 bytes). The causes are the same: the key test in the
speed argument has no predictor (50 percent), and `milliseconds` is spilled where retail keeps it in sl. The opcode ratio is 0.889, with operands 0.693.

Tools checked against the first cause, each by its rule in GCC 4.4 and by the dumps:

- Call estimate (29 percent, what is needed): the block with the product has no call, and GCC only counts calls with side effects, so a pure or constant function
  does not help. Helpers that call nothing are inlined early (forms 6 and 7).
- `updatePosition` written once in each arm would give 29 and 50 percent, but retail loads the virtual function before the key test, so the test is part of an
  argument.
- A joined `int` compared with a constant changes only later frequencies; after threading the key test itself stays at 50 percent.
- `const int x = key; if (x > 0)` predicts the wrong side (73 percent for a pressed key).
- A redundant test of the HUD pointer in front changes the frequency of the key test, not its two edges.
- The early return estimate needs an edge to the return block, which an argument does not have.

Next step: find a side effect in the speed product that is gone after the profile pass, for example a helper that is inlined late.

## Round 34 (2026-12-25, r34-w5): attempts 9 to 11, 11 in total, parked

`CameraManagerFreeLook.patch` (form 6) stays the saved form: 672 of 668 bytes, 121 differing instructions in an aligned listing.

**Call targets.** All agree with retail. The unnamed target `0xf` that `callees.py` prints is the indirect `blx fp` at 0x3512c4 (the `setFacing` call); the script reads the register name as a number.

| Form | Change against form 6 | Size | Differing instructions |
| --- | --- | --- | --- |
| 9 | `toSeconds` is a function template with an `extern template` declaration and is called through a function pointer parameter: `convertTime(milliseconds, toSeconds<float>)` with `static inline float convertTime(int ms, float (*convert)(int)) { return convert(ms); }` | 672 | 122 |
| 10 | as 9, with the body nested in `if (currentCamera != camera3)` instead of the early return | 672 | 122 (bytes of form 9) |
| 11 | as 10, with a `FunctionScope` object that has an empty inline destructor | 672 | 122 (bytes of form 9) |

**The call that was missing exists now.** In form 9 the early inliner takes `convertTime`, constant propagation then turns `convert` into a direct call of `toSeconds`, and only the later inliner takes that.
The profile pass therefore sees a call in the block with the product, estimates the key test at 29% as wanted, and no symbol is left in the object. This is a general way to get a late inlined helper of any size.
It is inferred: nothing in retail shows it.

**Why the block order is still wrong.** At the `freeLook` test both ways have 50%, and GCC then takes the way with the lower frequency, which is the zero arm. Retail's order needs the zero arm
below 2000 of 10000, the limit of the second round, so that it cannot be taken there. Form 9 has 2307 (6498 for the enclosing block, times 0.71, times 0.5).
The simulator, which reproduces form 9, gives retail's order for the whole function in these cases:

- the enclosing block at 5634 or less with the key test at 29%. For example the camera test at 85% and the first `freeLook` test at 50% give 5482. Both tests now
  also have the early return estimate (89.9% and 61%);
- the key test at 39%, or at any value below 50% as long as the zero arm stays below 2000.

Forms 10 and 11 were meant to remove the early return estimate. Neither does, because both tests still branch straight to the return block.

Next: form 9 with something real between the end of the body and the return, or a first condition whose estimate is lower. Register differences (`milliseconds` in sl) can only be judged after that.

## Round 35 (2026-12-25, r35-w4): attempts 12 and 13, 13 in total, parked

`CameraManagerFreeLook.patch` now holds form 12. It has retail's block order for the first time: 672 of 668 bytes, 102 differing lines in the
aligned listing (form 6: 121). What is left is the choice of registers and its consequences (one more spill of `milliseconds`).
Form 6 was rebuilt unchanged with dumps first. The simulator reproduces the block order of forms 6, 12 and 13.

| Form | Change against form 6 | Size | Lines |
| --- | --- | --- | --- |
| 12 | the camera test in an inline member with two returns: `bool isCamera3Active() const { if (currentCamera == camera3) return true; return false; }` | 672 | 102, block order right |
| 13 | form 12, `vector3df up(0, 0, 1)`, and both key conditions in plain `static` functions with one caller each | 676 | 114, block order wrong |

**No call in the speed product is needed.** Earlier notes looked for a 29% estimate on the second key test. That test may stay at 50/50 when the frequency of the
body is between 4000 and 5000 of 10000 (or between 1000 and 2000). In form 12 the result of the helper is tested separately. It gets only the early return estimate (61%) and not
the 85% for pointers, so the body has 0.61 * 0.7231 = 4411. The helper is inferred.

**Form 13.** The two static functions were taken by the early inliner, so their own estimates (39% for each early return, seen in their profile dumps) were lost.
A plain static function with one caller is therefore not a way to late inlining in this unit.

**What the registers need.** The order in which IRA removes the values was replayed from the dump of form 12; the replay gives the real order and registers. High registers are handed out in the
order r8, sl, r9, fp. Retail's registers are r5 GOT and `&targetPosition`, r6 zero and camera, r7 `&axis`, r8 `hud`, sl `milliseconds`, r9 and fp the two camera vectors. The replay gives exactly this set
only when the first part of the body (from `up` to the test of `target`, one block in RTL) is much colder than the rest:

- rest / first part between about 3.43 and 3.74, with the rest at 4400 or more. Examples that give all ten registers: 1350 and 4800 with `hud` loaded at 6100; 1720 and 6000 with
  `hud` at 8500; 1830 and 6400 with `hud` at 8986;
- with one uniform frequency for the body no value gives retail's registers.

A block after a joined and threaded condition gets such a lower frequency: in form 13 the first part has 3050 and the rest 3721, because the original test block goes to the target of the first incoming
edge with only that edge's frequency. So the first condition is probably joined into a bool in retail (an inline accessor inside `||`), with a small first edge of about 0.17 to 0.21 of the
frequency in front of it. The simulator accepts a cold first part together with 50/50 for the second key condition.

Next: find a spelling of the first condition with these two values. Checked on paper and rejected: accessor in `||` with 50% for both tests behind the camera test (ratio 2.44), and the whole
condition including the camera test joined with 50% for both tests (ratio 2.87). Estimates of 29% on both tests in front of the join would fit (0.71 * 0.29 = 0.206).

## Round 36 (2026-12-25, r36-w7): attempts 14 to 19, 19 in total, parked

`CameraManagerFreeLook.patch` now holds form 17: 676 of 668 bytes, 421 differing bytes, 62 differing lines in the aligned listing (form 12: 103 with the same script, 353 bytes).
Block order, stack slots and most registers are those of retail. What is left is one exchange: `hud` has r7 and `&axis` has r8, retail has them the other way round.
Form 12 was rebuilt unchanged with dumps first.

| Form | Change against form 12 | Size | Bytes | Lines | Result |
| --- | --- | --- | --- | --- | --- |
| 14 | first part of the body (`up` and the look axis) inside `if (!isCamera3Active())` | 676 | 437 | 115 | the test is threaded, the first block keeps 4174 |
| 15 | as 14, with `const bool camera3Active = currentCamera == camera3` used for both tests | 668 | 308 | 108 | threaded as well; the block keeps the first incoming edge (3050); key test 50%, order wrong |
| 16 | form 12 with the first part inside a test of a constant helper that is inlined late | 676 | 419 | 90 | first part 1279, rest 4411; `hud` at 8500 |
| 17 | as 16, with the camera test in such a helper too | 676 | 421 | 62 | `hud` at 6100, block order right |
| 18 | as 17, with the first part in a plain static function that returns early | 676 | 421 | 62 | bytes of form 17: the function is taken by the early inliner |
| 19 | as 18, with that function a member of the `extern template` struct, called through a function pointer | 672 | 349 | 97 | the first part has 4411 again |

**A test that costs nothing.** `static bool useLookAxis() { return true; }` in a struct with an `extern template` declaration, called through a function pointer parameter of an inline
helper, stays a call until the branches are estimated. The later inliner takes it, the test becomes constant and disappears, and no symbol is left in the object.
The code inside keeps the estimate: 29% when it contains a call. It is not threaded, unlike a repeated test (forms 14 and 15). The code behind the join keeps its full frequency.
Condition: nothing may be left of the block in front of the test, because a merged block has the frequency of its first part.
The helpers are inferred only from frequencies. Nothing in retail shows them, and they are probably not the original spelling.

**What is still needed.** The allocation of form 17 was replayed with other frequencies. With the test at 6100 and the rest at 4411 all ten registers are right when the first part has
1370 to 1870. Form 17 has 1279 (29%). An early return together with a call gives 39%, which is 1720 and inside the window; the block order stays right in the simulator.

**Why form 19 failed.** `getLookAxis(Camera* const& camera, ...)` needs the statement `&this->currentCamera` in front of the inlined body. The block is then not empty and passes on 4411.
An unrelated snippet confirms this: a member's address keeps the full frequency (7231), an object pointer gives 39% (2819).

Next, calculated and not compiled: form 19 with the object pointer as parameter, so that nothing is left in front of the test:

```cpp
static void getLookAxis(const CameraManager* manager, vector3df& up, vector3df& axis)
{
    if (!isOptionSet(useLookAxis))
        return;
    up.set(0.0f, 0.0f, 1.0f);
    axis = manager->currentCamera->getLookAt() - manager->currentCamera->getPosition();
    // text, normalize, rotateXYBy and normalize as in the patch
}
```

It is called as `findLookAxis(FreeLookOptions<int>::getLookAxis, this, up, axis)`, where `findLookAxis` is a `static inline` function that calls its first parameter with the others;
`currentCamera` is private, so the struct has to be a friend.
