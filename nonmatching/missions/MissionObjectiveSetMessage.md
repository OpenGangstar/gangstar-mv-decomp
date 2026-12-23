# MissionObjective::setMessage research

Symbol `_ZN16MissionObjective10setMessageEiiN11MenuManager5eTextE`, Miami
Thumb `0x2bb4a1`, 120 bytes. It has no `add rX, pc` GOT use;
`__aeabi_i2f` is bound as a `plt_got` external. The checkpoint source is
`MissionObjectiveSetMessage.cpp` (A6 form). Its unit was removed from config
and objdiff.

## Flags

```
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
-mtune=xscale -fno-strict-aliasing
```

Externals:

- `_ZN11MenuManager11getInstanceEv`
- `_ZN11MenuManager7setTextENS_5eTextEiPi`
- `_ZNK11MenuManager12getTextWidthENS_5eTextE`
- `_ZN7Message10setMessageEiiN11MenuManager5eTextE`
- `_ZNK7ASprite24GetAnimFrameBoundingRectEii`
- `_ZN10AnimObject11SetPositionEfff`
- `_ZN10AnimObject7RestartEv`
- `__aeabi_i2f` (plt_got)

## Attempts (6 of 6 used)

| # | Change | Result |
|---|---|---|
| A1 | Straightforward source | size differs: `eText` loaded with `ldrb` (arm-eabi short enums); the x expression is reassociated |
| A2 | `int` field cast to `eText` | short-enum truncation (`lsls/lsrs #24`) at both calls |
| A3 | `eText` given a `0x7fffffff` enumerator (4-byte enum, as retail) | only the x expression differs |
| A4 | `getTextWidth` returning `short` | extensions added; worse |
| A5 | `width + 100 - rect[1] + rect[0]` | same as A3 (canonicalised by reassoc) |
| A6 | Unsigned rect, `(int)(rect[0] - rect[1] + 100) + width` (kept) | 120 bytes; 4 instructions differ |

## Second pass (r3-foldb, 6 more forms)

| # | Change | Result |
|---|---|---|
| B1 | `(int)((unsigned)(rect[0] - rect[1]) + 100u)`, then `+ width` (kept) | operation order matches; only the two loads differ |
| B2 | the same sum in separate `+=` statements | reassociated, 124 bytes |
| B3 | `width + (100 - (rect[1] - rect[0]))` | same bytes as B2 |
| B4 | B1 with `rect[1]` read into a local first | same bytes as B1 |
| B5 | `-rect[1] + rect[0]` on an unsigned rect | adds 100 before subtracting |
| B6 | `100u + (rect[0] - rect[1])` on an unsigned rect | same bytes as B5 |

## Remaining diff

Retail loads `rect[1]` into r3 and then `rect[0]` into r0; the kept form loads
`rect[0]` into r2 first. Everything else is identical, relocation fields aside.

## Next hypothesis

Find a form that evaluates the subtrahend first, for example an inline width
helper on the real rectangle type. A match would let `tu-message` emit
`_ZTV16MissionObjective` and drop its four `kept_weak` entries.
