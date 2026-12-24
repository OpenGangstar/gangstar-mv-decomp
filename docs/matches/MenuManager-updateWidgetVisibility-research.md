# MenuManager::updateWidgetVisibility() — near match, not credited

## Update 2026-12-25: matched (r29-w3)

126/126 bytes, EXACT in `tu-menu-manager`. Attempt 7 (first of the return visit).

The cause was the widget accessor. `getWidgetByIndex` also tests `index >= 0`
(`MenuState.cpp`, exact, shows the same test where the index is not known). In this loop
VRP folds the test away, so it leaves no code. Its 73 percent estimate stays: the block
that loads the count keeps 73 percent of the loop frequency, and the block that loads the
widget half of that. The allocator then ranks `this` below the IsVisible result
(about 17200 against 21384, same divisor), and the result takes r6.

This is the reduction that the round 21 diagnosis asked for. The block order does not
change, because the edge into the loading arm keeps 50 percent.

- Symbol `_ZN11MenuManager22updateWidgetVisibilityEv`, Thumb 0x3555b9, 126 bytes. GOT-free.
- Adapted from pinned WCH `src/game/ui/MenuManager.cpp:410` (69988911). Miami differences:
  35 widget slots, widgets pointer/count at +0x1e8/+0x1ec, character visibility as an
  inline byte at character+171, play state as virtual slot 38 (+152).
- Flags: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions
  -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`
- External: `_ZNK10MenuWidget9IsVisibleEv` 0x35e01d (4 bytes,
  sha256 from `symhash.py`).
- Reproduce: unit with these flags plus the external, then `tryunit.py <worktree> <unit>`.

## Attempts (full verifier; all 126 = 126 bytes, first diff +0x1c)

1. Member function, WCH logic (this file).
2. IsVisible result in a named `const bool visible`, stored back by `set_visible(visible)`.
3. Character pointer cached in a local.
4. Attempt 3 without `-fno-strict-aliasing` (flag change).
5. Inline `getWidget(index)` accessor plus `continue`-based control flow.
6. WCH-style `extern "C"` free function taking `MenuManager*`.

All give the same object.

## Remaining difference

Only a register swap. Our object keeps `this` in r6 and the IsVisible result in r7.
Retail uses r7 for `this` and r6 for the result. This affects +0x1c (`adds r7,r0,#0`),
+0x38 and +0x42 (`ldr r3,[r7,r2]`), +0x4e (`subs r6,r0,#0`) and +0x7a (`strb r6,...`).
There is no alignment `nop` at +0x7e in retail. The object pads with one; padding is
outside the symbol. Instruction order, control flow and constants all match.

## Next hypothesis

IRA's tie-break between two call-crossing pseudos follows pseudo creation order.
Try forms that create the IsVisible result pseudo before `this` is copied. One example:
a widget-array view struct loaded once before the loop. Another: the MenuWidget
check through a static inline helper taking `MenuWidget*`.

## Round 21 diagnosis

The only difference is that r6 and r7 are swapped. The register allocator ranks `this` (cost 23544) above the
IsVisible result (21384), and both have 9 as the divisor. Retail needs the result first. That
requires the `index < count` arm that loads the widget to have a probability below about 36 percent, and
at least 33 percent for block reordering to keep it inline. It is 50 percent here. No form was found.

Free recheck 2026-12-25 (not counted), `MenuManager::updateWidgetVisibility` (0x3555b8): `MenuManagerWidgetVisibility.cpp` in today's `tu-menu-manager`: 126/126, 5 differing bytes.
