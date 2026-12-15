# operator<< <CollisionBodyDef>(WriteFileStream&, const CollisionBodyDef&) — 0x28f075, 260 bytes — nonmatching

Source: CollisionBodyDefWrite.cpp. Flags: -O2 -march=armv5te -mthumb -fPIC
-ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables
-fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -fno-short-enums.
Externals (Thumb call): operator<< for float 0x28ee49, bool 0x28ec99, uchar 0x28efc1,
int 0x28efe1, ushort 0x28f019, Box2DUserInfo 0x28eeb9 (all EXACT in other units).

Same size (260) and same instruction sequence except:
- register allocation: retail keeps `stream` in r5 and the bool temp pointer in r6;
  ours uses r7 and r5;
- block order: retail places the user-info call block (`ldr r1,[r4,#28]; bl <<Box2DUserInfo`)
  directly after the epilogue (+0x96), ours places it after the circle block (+0xbc).

Attempts:
1. Straight body (shown) -> above diff.
2. Shape block as static inline helper -> identical to 1.
3. User-info written via inline template helper taking a pointer -> size differs (worse).

Next hypothesis: the user-info and shape tests are written as `if (def.userInfo)` on the
pointer with the bool streamed separately, or the bools are declared up front; try
-fno-reorder-blocks variations only if the register difference disappears first.
