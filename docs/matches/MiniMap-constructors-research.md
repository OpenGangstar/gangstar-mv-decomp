# MiniMap constructors (Miami C1 0x2bbeb4, C2 0x2bbf7c, 200 B each)

## Update 2026-12-25: matched (attempt 8, r29-w6)

`src/game/hud/MiniMap.cpp`, unit `tu-mini-map`. Two causes:

- Touch region (attempt 7): copies of both corners and the new upper corner are `vector2d` objects constructed directly in the constructor. Each inlined
  constructor leaves a label that ends its basic block. The coordinates are then loaded before the sums, and both sums are finished before
  the first store, as in retail.
- Member stores (attempt 8): the list constructor value-initializes its node base (`list() : _M_node()`) before it links the node to itself. The
  two zero stores disappear, but the zero is already in r3 when the list address is formed, so the address goes to r2.

`TargetMarker::getInstance` is marked `noinline`, because retail keeps its weak copy and calls it here. It no longer needs `kept_weak`.

The history below is unchanged.


Best attempt: `MiniMapConstructors.cpp` here. It is a GOT unit with the standard
flags. Everything up to and including `TargetMarker::getInstance()->init(...)`
matches retail byte for byte, including the icon list (+92/+96, with its count at +100) and all
member stores in retail order. The function comes out at 192 B instead of 200 B.

Remaining difference: the touch-region adjustment by `(float)iconSize`. Retail
calls `__aeabi_fadd(size, [16])` and then `__aeabi_fadd(size, [20])`, with the
size in r0 and each coordinate loaded straight into a register (r1/r7). It stores
+16/+20 together, then calls `fsub([24], size)` and `fsub([28], size)`. GCC computes
[20] before [16] and passes the coordinate in r0.

Attempts (6/6):
1. Local margin, `margin + c` with in-place stores: 192 B, member stores out of order.
2. `+= iconSize`: same.
3. Count member in the icon list (fixes all member stores), locals for left/top: only the tail differs.
4. `c + margin` operand order: no change.
5. Round 16: irr `rect`/`vector2d` region (`UL = margin + UL; LR -= margin`), which fixed WantedMeter and WeaponSelector: identical to 3.
6. `vector2d::operator+` written through a copy and `+=`: identical to 3.

The tail may come from a rect/vector2d helper, or from a `SetElemRegion`-style
call whose arguments are evaluated in retail order.

The retail tail is 8 bytes longer: it loads each coordinate into a spare register
(r7/r3) and moves it into the argument register. This suggests the region is
read through another object or copy rather than directly.

## Round 21 (worker r21-d11)

No proposal. Retail keeps both coordinates of a corner in registers before the first sum: the second one is in r7, which
survives the call. The scheduler later moves its load down past the library call. Ours delays each load to its sum. The
source probably reads both coordinates of a corner first and then writes them, but the form that also gives the
order X, Y for the upper corner was not found. Attempts so far: 6.

Free recheck 2026-12-25 (not counted): MiniMapConstructors.cpp in today's tu-mini-map: C1 0x2bbeb4 and C2 0x2bbf7c, each 280/200, 164 differing bytes.
