# Checkpoint::Update (0x31dcac, 196 bytes) - nonmatching

Source: `CheckpointUpdateWch.cpp`. Prior research for this function: `CheckpointUpdate.cpp` (five hypotheses, 196-byte near result). (full Checkpoint view; `Checkpoint::Update` is the candidate).
Flags: the `checkpoint` unit's flags (-O2 -march=armv5te -mthumb -fPIC -ffunction-sections
-fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
-mtune=xscale -fno-strict-aliasing). Externals: CameraManager::getInstance, LevelObject::Update,
__aeabi_fsub/fmul/fadd/fcmple/fcmpgt (PLT).

Attempts:
1. WCH form (`if (flag & 2) { if (d > V) hide(); } else if (d <= V) show();`), no vector copy ctor:
   frame 36 instead of 28, GetPosition temps swapped.
2. vector3d with an explicit copy ctor fixes the prologue/frame and all arithmetic (bytes identical
   through +0x7e). Inverted test order (`if (!(flag & 2)) {...} else ...`): size 196 vs 196, but
   block layout differs: the show() call (vtable +208) is placed out of line after the hide block;
   retail keeps it as fall-through after `fcmple; beq Update`.
3. `bool shown` with two `&&` conditions: worse (materialises the bool, +16 bytes).

Remaining diff (attempt 2): only basic-block order of the show() call. Retail order:
head; bmi H; fcmple; beq U; show; U: Update/epilogue; H: fcmpgt; beq U; hide; b U.
Next hypothesis: show()/hide() as real non-pure virtual member calls (real vtable class) or a
different predictor input (e.g. comparison against a non-const local, or `!(d > V)` forms).

One more form (worker r4-ui): the flag test through an inline
`hasFlags(mask) { return (flags & mask) == mask; }`. The hide block is then placed after the
epilogue as in retail, but the show() call goes out of line too: 200 bytes against 196. The
function is past the attempt limit.

## Round 21 (r21-d20)

The saved form was compiled again without a change: 200 bytes, and only the block with the `show()` call is misplaced. The block-order
simulator reproduces this order. A complete proposal exists (rollout/r21/proposals/0x31dcac.md): an inline `isVisible()` accessor and two
separate conditions, `isVisible() && far` before `!isVisible() && near`. In the simulator this gives retail's order only with the hide test
first. It has not been compiled. Attempts: 9, unchanged.
