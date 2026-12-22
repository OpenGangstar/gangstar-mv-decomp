# TouchScreenBase::ConvertCoord (nonmatching)

| Symbol | Address | Size | Source |
| --- | --- | --- | --- |
| `_ZN15TouchScreenBase12ConvertCoordER7Point2DIsE` | 0x367a79 | 172 | [TouchScreenConvertCoord.cpp](TouchScreenConvertCoord.cpp) |

Flags: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`. Zero match credit. Same size and instruction sequence as retail; only a register pair is swapped
(retail: point in r4, constant 204 in r5; this build: point in r5, 204 in r4).

Semantics (confirmed from the retail assembly):
- It is a static member, so the point arrives in r0.
- It converts only when the video driver has at most one render target bound (the
  vector at driver+200/+204).
- The orientation comes from driver+308.
- The extent comes from the current render target's rect: width is +28 minus +20, and
  height is +32 minus +24. The target is reached through
  Application+0x179bc device, then +16 driver, then the last render target.
- Case order is 1, 2, 3.

Attempts: 4.
1. Non-static member (wrong ABI).
2. Static member, with the WCH case order 1/3/2.
3. Case order 1/2/3.
4. An if-block in place of the early return.
Attempts 3 and 4 differ from retail only in the r4/r5 swap.
