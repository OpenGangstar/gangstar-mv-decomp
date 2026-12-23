# SwipeButton and VirtualButton constructors (nonmatching)

- Symbols: SwipeButton C1/C2 at 0x2bee40 and 0x2bef10, VirtualButton C1/C2 at 0x2bfb98 and 0x2bfc68. All four are 208 bytes.
- Source: `HudButtonConstructors.cpp`. Flags: the usual Thumb GOT flags, mode `miami_got_generic_v1`.
- Result: everything matches up to the end of the rectangle setup. GCC builds 200 bytes (SwipeButton) and 204 bytes (VirtualButton) against 208 in retail.
  - Retail computes both `__aeabi_fadd` results (right = left + width, bottom = top + height) before the four stores to +16..+28. That keeps sl live, so it pushes r3-r7/r8/sl.
  - GCC 4.4 stores left and top before the adds, uses one fewer saved register, and comes out 4-8 bytes shorter. The prologue therefore differs from +0.
- 6 forms tried: direct member stores, locals assigned first, a local struct copy, an inline setter taking values, the setter taking const references, and a nested point/rect struct with constructors. Nothing changed the store placement; the single-use add is always moved next to its store.
- Next idea: the rect may be filled by a helper that is not inlined at that point, or `right`/`bottom` may be used a second time (for example a width/height cache) that later gets eliminated.

## Diagnosis, round 20 (2026-12-24, r20-regs2): cause found, nothing compiled

This note and its source come from the legacy-b worker. The attempt count stays at 6 (used up). The
SwipeButton constructors have since been matched in `src/game/ui/SwipeButton.cpp`; the rest is about
VirtualButton (0x2bfb98, 0x2bfc68).

**Differences of the saved form (204 against 208 bytes).**
1. The type is stored with `strb`; retail uses `str r7,[r4,#88]`.
2. Left and top are stored before the additions; retail does both `__aeabi_fadd` calls first, which
   needs one more saved register.

**Cause.** (1) The enum has one byte. It needs the `ForceWidth = 0x7fffffff` member that
`src/game/ui/VirtualButton.cpp` already has. (2) The region is a whole-struct assignment from a
temporary whose vector type has a user-defined copy constructor and `operator=`. This is how the exact
SwipeButton, SlideControl and AnimatedButton constructors are written. Retail's VirtualButton has the
same instructions as the exact SwipeButton from the conversions to the epilogue.

**Evidence.** A snippet with unrelated classes and a word-sized enum gives retail's order of the
`+88` store, the vptr stores and the argument loads.

**Proposed form (not compiled), in `src/game/ui/VirtualButton.cpp`:** take SpriteFrame, SpriteFModule,
SpriteModule, the ASprite getters, vector2df, dimension2df and HudTouchRegion from SwipeButton.cpp, use
`HudTouchRegion touchRegion` at +16 and `ASprite* sprite` at +44, and add

    VirtualButton::VirtualButton(ASprite* sprite, int frame, EvVButton::ButtonType::Type type, bool hand)
        : HudElement(sprite, frame, hand), buttonType(type)
    {
        const SpriteFrame* frameData = this->sprite->GetFrame(frame);
        const SpriteFModule* part = this->sprite->GetFModule(frameData->firstFModule);
        const SpriteModule* module = this->sprite->GetModule(part->module);
        touchRegion = HudTouchRegion(vector2df(part->x, part->y), dimension2df(module->width, module->height));
    }

**Prediction.** Both constructors equal at 208 bytes. Every difference is covered. Confidence about 95%.
The exact functions of the unit have to keep their bytes with the new view.
