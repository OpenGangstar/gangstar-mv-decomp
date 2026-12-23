# AnalogStick::processTouch(long) (nonmatching)

- Symbol: `_ZN11AnalogStick12processTouchEl`, retail 0x2b8748, 932 bytes, unit tu-analog-stick.
- Source: `AnalogStickProcessTouch.cpp`, the whole translation unit with the function at the end.
- Status: 2 of 6 attempts used. 936/932 bytes. Not linked. With this source the unit no longer
  emits its static initializer under the symbol the config expects; that was not looked into.

## Attempts

| Form | Result |
| --- | --- |
| 1. `if (dx != 0 && dy != 0)` first, then the single axes | 928, the zero tests are threaded per mode |
| 2. Order of the reference project's iPad variant: return if both are zero, horizontal, vertical, both (this file) | 936, block order differs |

## What still differs

- The mode test. Retail lays out the `mode == Mode0` arm inline and moves the other arm behind the
  vertical arm. Ours does the opposite, duplicates the join block (`strb`, `strb`, `cmp`) and so is
  larger. The register differences at the start may only follow from this.
- `cmp radius, length; bge` in the two clamp tests: ours has the operands swapped. Declaring
  `radius` before `length` and testing `radius < length` should fix it (untested).

## Findings

- `const float squareX = ...; squares += squareX;` gives retail's order of the soft-float calls.
- In the block reordering dump of form 2 both arms of the mode test have frequency 1527. By hand
  simulation of the pass, retail's order needs the `mode != Mode0` arm between about 12.5% and 16.4%
  of the join block (3054), so it is a prediction question. `__builtin_expect` (99%) would make
  that arm too cold and move it further back.
- docs/ANALOGSTICK-TOUCH-VERIFICATION-PLAN.md rules out the aggregate tests, labels and prefetch
  that the reference project uses as profile hints. They were not used here.
