# DayTime::UpdateInfo() (0x320318, 2332 B): matched

## Update 2026-12-25: matched (r32-w3, attempt 16)

The function is now in `src/game/world/DayTime.cpp` and selected in `tu-day-time`. The linked bytes and the string pool at 0x5bd80c agree with retail.

| Attempt | Change against form 14 | Differing bytes outside relocations | String order |
| --- | --- | --- | --- |
| 15 | `!isNight() ? "Direct01-light" : "Direct02-light"` | 8 | retail's |
| 16 | `isSunLit() ? "Direct01-light" : "Direct02-light"`, with `isSunLit()` returning `state != 3` | 0 | retail's |

Cause of the string order: strings are written out in the order in which their blocks are expanded. For `c ? A : B` with two constants GCC keeps the empty
block of the first arm and removes the second. The copy of B is then placed on the edge that leaves the test, in a new block in front of the block of A. So B is expanded, and
written to the pool, first. The final block order follows the probabilities and does not change. Exchanging the arms therefore exchanges only the strings.
The `!` in attempt 15 made one more temporary, which moved the released SSA numbers by one place and swapped two products again. A predicate that returns the opposite
test has the same number of temporaries as `isNight()`.

The pool of this file in retail is "%s-light", "ambient-environment-light", "Direct02-light", "Direct01-light". They are plain literals now. "neon_", which retail merged into the
pool of another file (0x5b853c), is the named array instead.

Inferred source: the predicates `isNight()`, `isSunLit()` and `isAmbientBlending()`, the helper `getDiffuseScale()` and the local `night`. Only their effect on the code is known.

The sections below are the earlier research. The patch they mention was removed after the match.

## Earlier research

## Update 2026-12-25 (r31-w6, attempts 9 to 14): code bytes equal, two string constants in the wrong order

`DayTimeUpdateInfo.patch` (against `DayTime.cpp` as of commit 4f5d539d; `UpdateNeonObjects`, matched later, already added `isInRange` to the unit) is the best form, 14. Its 2332 bytes equal retail's in every byte outside relocations. It is **not a match**:
the object cannot be linked at retail's addresses, so it earns no credit. The reason is the order of the literals. Retail has, one after another from 0x5bd818,
"ambient-environment-light", "Direct02-light", "Direct01-light". GCC puts "Direct01-light" before "Direct02-light" here, in all fourteen forms. That also shows that the
source of `directName` is still not retail's.

| Form | Change against form 6 | Products still wrong |
| --- | --- | --- |
| 9 | inline predicates `isNight()`, `hasSunGlow()`, `hasMoonGlow()` | diffuse g, ambient r (and two loads) |
| 10 | `blend = isAmbientBlending() ? 1.0f - ambientBlendTime / 1000.0f : 1.0f` | diffuse g, ambient g |
| 11 | only `const bool night = isNight(); if (night)` before `setCityColor` | diffuse g, ambient r (and two loads) |
| 12 | form 10 with `bool night = state == 3; if (night)` | diffuse g (and two loads) |
| 13 | form 12, `isNight()` in the other three places, local pointers for the two glows | diffuse g |
| 14 | form 13 without the local pointers, diffuse scale from an inline `getDiffuseScale()` | none |

All of these forms have 2332 bytes. The predicates, the local `night` and `getDiffuseScale()` are inferred from the operand order only.

Not counted as an attempt, because only the placement of data changes: form 14 with the three light names as named arrays in retail's order. It brings back a difference of six
bytes (diffuse b). The arrays change the free list of PRE, see below.

### How the numbers can be calculated

The forms were predicted from the dumps of the form before (`-fdump-tree-all`). GCC takes released SSA numbers last in, first out.

- An inline predicate that returns a comparison releases 4 numbers in forwprop when it is the condition of an `if`, and 3 as the condition of `?:`. The first two
  popped are new (high) numbers, the others have the number of the call in this function. A `bool` local set from a plain comparison releases 1.
- Scalar replacement pops the PHI nodes of `color` (a, b, g, r), then `diffuse` (a, b, g, r), then `light` (a, b, g, r).
- PRE handles the three `finalColor` loads in the order of the numbers of `light`. Red pops one number (its PHI), blue and green two each (load, PHI). The copies that
  copy propagation removed are used as follows, counted from the end of its list of removed statements: 15th, 14th and 4th, with new high numbers between them.
  With r, b, g or b, r, g the green PHI gets the 4th from the end. It is the second `sunGlow` copy here, about 270.
- With named arrays the sequence for the three loads is 335, 608, 228, 69, 266.

### Next hypothesis

With named arrays and the order b, g, r the green PHI gets 69 and the others 608 and 266. The plain product `g_globalMult * g_diffMult` (number 215) then gives
retail's order without `getDiffuseScale()`. So `light` needs its scalar numbers in the order b < g < r, while `color` stays as in form 12. Named arrays also give retail's
order of the strings. Attempts: 14 in total, 6 in this visit.

Unit `tu-day-time`, its flags unchanged, measured with `tryunit --measure`. Eight forms were compiled. The last form has retail's size (2332 B), stack frame, block order, calls, literals and
registers. The only difference is the operand order of four `__aeabi_fmul` calls when the light colours are
scaled (`m` is `g_globalMult * g_diffMult` or `g_globalMult * g_ambMult`):

| Product | Retail | Form 6 |
| --- | --- | --- |
| used light diffuse b | m, b | m, b |
| used light diffuse g | g, m | m, g |
| used light diffuse r | m, r | m, r |
| used light ambient b | m, b | b, m |
| used light ambient g | m, g | g, m |
| used light ambient r | r, m | m, r |

The source writes every product as `channel * f` in one `SColorf::operator*`, yet the order varies per
channel in retail and in our object. GCC appears to put the SSA name with the lower version first, so the
order would follow from how the colour locals are split and renumbered, not from the written order.

| Form | Size | Change |
| --- | --- | --- |
| 1 | 2344 | first reconstruction |
| 2 | 2352 | `isInRange` and `clamp` helpers, light type at +88, second fog parameter id + 2 |
| 3 | 2304 | separate `position` and `ratio`, night time in its own variable; frame correct |
| 4 | 2320 | no `__builtin_expect` in the light release, `light` copy of the final colour |
| 5 | 2332 | `ratio = (ratio - 0.5f) * 2.0f` before the call, `directName` local |
| 6 | 2332 | the night ratio written in both arms of `now < NightStart` |

Findings that hold in the last form:
- `isInRange(now, start, duration)` as an inline helper loads both globals before the first compare.
- GCC 4.4 appears not to coalesce variables with different names, so the raw quotient and the clamped ratio need
  two variables, and adding a day must not feed a merged value: writing the ratio in both arms and letting
  the compiler merge the tails gives retail's registers.
- Assigning a product to a variable that also occurs in its operands (`ratio`, `length`) stops GCC from
  delaying the inner expression past the next call.
- With this function in the unit, the two `__builtin_expect` calls in `CLight` and
  `intrusive_ptr_release` are not needed: `setAmbientLightName` then matches without them. Without this
  function the unit needs them.

Not tried: scaling the colours without the `light` and `color` copies, a member `setDiffuse`, or another
order of the colour operators.

Form 6 is commit b14880f1's version of this note; the patch file now holds form 14, which contains it.

## Round 21 (r21-d20)

(This was measured with the version of the unit in commit 7e972f4d.) The saved form still compiles to 2332 of 2332 bytes, and the operands of four
products differ. The dumps show the cause: copy propagation puts the lower SSA number first when it replaces an operand.

| Product | Here | Retail needs |
| --- | --- | --- |
| diffuse green | scale 215, colour 268 (359 before PRE) | a colour number below 215 |
| ambient red | scale 239, colour 361 | a colour number below 239 |
| ambient green | scale 239, colour 92 | a colour number above 239 |
| ambient blue | scale 239, colour 174 | a colour number above 239 |

The colour numbers come from scalar replacement, which reuses released numbers, so any change in the number of temporaries before that pass moves them.
The form must create the scalars of `light` and `color` in another order or number. Removing the copies `light` and `color` is
the first idea to try. Its result cannot be predicted from the dumps. Attempts: 6, unchanged.

Free recheck 2026-12-25 (not counted): the diff in this note (form 6) in today's `tu-day-time`: 2320/2332 bytes, 841 differing bytes.

## Round 29 (r29-w5, attempts 7 and 8, parked)

| Form | Size | Change |
| --- | --- | --- |
| 7 | 2332 | Boost's constructor `intrusive_ptr(T* p, bool add_ref = true)` with `px != 0 && add_ref` |
| 8 | 2332 | `CLight` with a reference count base and `grab()` |

Both give the bytes of form 6. Reason: GCC cleans an inline function before it inlines it, so temporaries inside the callee never reach this function.
Only names at the call boundary do (arguments, the returned value).

The mechanism is now known in full. Early scalar replacement takes SSA numbers from a stack of released ones. First it numbers the PHI nodes of `color`
in the order a, b, g, r, then the scalars in dominator order: `diffuse` a, b, g, r, then `light` a, b, g, r. In form 6 the stack holds, in the order of use:

    175 174 92 | 361 271 272 262 263 240 248 359 358 333 222 332 353 186 352 351 344 342 | new numbers

- The first three come from forwprop: the two string temporaries of `directName` and the `!gUseCustomLights` temporary. The rest come from ccp, the last statement of the
  function first: `&SColor(255, ...)`, two each for `moonGlow` and `sunGlow`, the bases of `ambientLightNode` and `direct`, `&color`, `&matrix`, `&matrix.M[0]`, the base of `used`.
- Ambient: the scale has number 239. The PHI nodes need b and g above it and r below it. Now b = 174, g = 92, r = 361, the exact opposite.
  Three more forwprop releases after `directName` in block order would do it, if the ones for b and g have numbers above 239. Then r gets 175.
  Numbers above 239 belong to code after the ambient product (the `setVisible` calls, the sun and moon glow tests, the sky colours) or to values an inlined function returns.
- Diffuse: PRE replaces the three loads of `finalColor` by new names. Red and blue are above the scale's 215 as in retail. Green gets 268 and needs a number below
  215. The number used just before it is 69, so a shift by one place is enough.

So retail has a few more temporaries that forwprop removes, late in the function. What they are is not known. Attempts: 8.
