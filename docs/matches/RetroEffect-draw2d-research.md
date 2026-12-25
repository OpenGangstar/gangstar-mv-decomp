# RetroEffect::draw2d research

## Update 2026-12-25: matched, with its thunk (r30-w7, attempts 9 to 12)

`src/game/rendering/RetroEffect.cpp`, unit `tu-retro-effect`: draw2d 0x2bd2c8 (592 bytes) and `_ZThn4_NK11RetroEffect6draw2dEv` 0x2bd2b4
(20 bytes), linked and exact. The unit now has `-finline-limit=60`; its other functions keep their bytes. The local clone of
`setMaterial` (0x2bd294) is a verified local extra without credit.

| # | Form | Size | Result |
| --- | --- | ---: | --- |
| 9 | the area copied by value, four `int` locals, rectangle after the test | 564 | the loop is unrolled |
| 10 | two `position2d<int>` corners before the test, `rect(upperLeft, lowerRight)` after it | 592 | registers right, two store orders wrong |
| 11 | the same, `position2d` with a written copy constructor | 592 | two stores swapped |
| 12 | the same, the source rectangle a named variable | 592 | exact |

Causes:

- An inlined constructor leaves a label at its end, and the label keeps a block boundary for the whole tree optimisation. Before the test the
  boundary stops DOM1 from threading the first iteration (the test is no longer in the block with the loop's PHI). A store is not needed, as the
  section of round 29 assumed. After the test the boundary hides the call from the call heuristic, so the drawing path gets 73%.
- The implicit copy of `position2d` is split from the last member to the first; the written copy constructor stores X first.
- GCC instantiates the stack address of a named variable, but not that of an unnamed temporary from an inlined constructor. The
  scheduler therefore cannot tell stores into a temporary from spill slots, and they get one more dependent. With a named variable the stores
  tie and keep their source order.

The source file that the older notes name was removed after the match.

Source: [RetroEffectDraw2d.cpp](RetroEffectDraw2d.cpp), the whole `tu-retro-effect` source with draw2d added.

| Symbol | Address | Size | Result |
| --- | --- | --- | --- |
| `_ZNK11RetroEffect6draw2dEv` | 0x2bd2c8 | 592 | 588 B, `non_reloc_diff=305` (`tryunit --measure`) |
| `_ZThn4_NK11RetroEffect6draw2dEv` | 0x2bd2b4 | 20 | not measured; its parent does not match |

Six attempts. The operations, calls, frame size and block order agree. What differs is register allocation:
retail keeps the driver in r7, the constant 1 in r8 and 0.0f in r9; this source keeps the driver in r8 and the
constant in r7. Retail also computes the address of `areas` after the two float conversions, this source before.

What the attempts showed:

- `SColor` must assign a, b, g, r in that order and be copied as one word (union). That block then agrees.
- The body that draws only at `i == 2` needs `if (i < 2) continue;`. With `if (i == 2) { ... }` GCC places
  the loop increment before the drawing code instead of after it.
- Retail calls a local clone of the two-argument `IVideoDriver::setMaterial` (0x2bd294, 32 B). GCC makes such a
  clone from an ordinary class-body definition with `-finline-limit=60`. At 80 it is inlined; at 40 the
  constructors in this unit stop matching; with `noinline` there is no clone.
- `areas` as an initialized array and as three assignments gave the same size and the same visible code up to
  the point compared.

Next step: find a form that gives the driver a higher allocation priority than the constant 1.

## Round 21 (r21-d15): which allocation decides it

Only the saved form was compiled again (588/592); attempts stay at 6. The rival of the driver is not the constant 1 but
the address of `areas`. In the allocator dump the address has priority 1546 (cost 13920, length 9) and takes r7; the
driver has 1175 (cost 12928, length 11) and gets r8; the constant 1 (711) then shares r7. If the driver came first, it
would take r7, the constant r8 and the address r8, as in retail. With its address in a high register GCC also has to set
it through r3 at its place in the code, which explains why retail computes it after the two conversions.

The number of uses of both values is the same in retail. A live range of 12 instead of 9 points for the address would be
enough (1160 against 1175). So look for a form in which more values start or end between the first and the last store
into `areas`. No such form is known yet, so there is no proposal.

Free recheck 2026-12-25 (not counted): `nonmatching/rendering/RetroEffectDraw2d.cpp` in today's `tu-retro-effect`: 608/592, 388 differing bytes. The unit's flags were used, not the saved form's `-finline-limit=60`.

## Round 29 (r29-w8): two attempts, eight in total

| Form | Size | Result |
| --- | --- | --- |
| `const rect<float> areas[3] = { rect(...), ... }` | 588 | the twelve float stores now ascend by offset, as in retail; registers as before |
| the same, four `int` locals and the destination rectangle built after `if (i < 2) continue;` | 564 | driver in r7 as in retail, but the loop is unrolled completely |

The first form is the saved source now. It must be built with `-finline-limit=60`, like the earlier one.

Causes confirmed from the dumps:

- Three assignments copy each temporary rectangle member by member from the last to the first (`optimized` dump: `areas[0].LowerRightCorner.Y`
  first). Retail stores in ascending order, which the array initializer gives because the constructors work in place.
- The destination rectangle has to be stored before the test. Without a store in the loop header, the first iteration is threaded away,
  the loop runs once, and `cunroll` removes it.
- Allocation. The dumped priority is the memory cost divided by the number of remaining conflicts plus one. The driver has 12928/11, the
  address of `areas` 13920/9. The section of round 21 asks for more values that live across the stores into `areas`. That cannot work alone,
  because the driver lives there too and gets the same extra conflicts. The driver needs a higher cost. Its cost is 9280 plus
  16 times the scaled frequency of the drawing block (228 here, with 52.5% for `i == 2`). With equal conflicts the
  frequency has to be above 290, that is, more than 67% for the drawing path. The test now combines "opcode positive" (27% for the
  skip) with the call heuristic (71%). In the second form an inlined constructor stands between the test and the first call, so the call heuristic
  does not apply, the drawing path gets 73%, and the driver does get r7.

Next step: a form that stores the destination rectangle before the test and still has an inlined function with a remaining
statement between the test and the first `Application::GetInstance()`. No natural form of that kind is known yet.
The thunk 0x2bd2b4 stays blocked by this function.
