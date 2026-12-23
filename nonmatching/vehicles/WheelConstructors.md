# Wheel constructor near miss

- Symbols:
  - `_ZN5WheelC2EP7ASpritei`: retail 0x2c0c68, 344 bytes.
  - `_ZN5WheelC1EP7ASpritei`: retail 0x2c0b10, 344 bytes, with an identical body.
- Source: `WheelConstructors.cpp`, adapted from WCH Wheel.cpp:73. Miami differences:
  - Packed sprite records, read as byte pairs.
  - A margin of 50 instead of 30.
  - `m_range` is unsigned, so centerX uses `__aeabi_ui2f`.
- Everything else matches: the field layout, constants, vtable stores and libcall sequence.
- Remaining difference: retail does all four `__aeabi_i2f` conversions (left, top, right, bottom) before both `__aeabi_fadd` calls (w = left + right, h = top + bottom), then stores the rect.
  - Every form tried converts `right` and adds it straight away.
  - The result is 4 bytes smaller (340 vs 344), with a different register assignment for the left/top temporaries.
  - The best form (the struct-local rect, kept here) differs by 22 normalized lines.
- Forms tried:
  - Named locals.
  - `right = left + right` reuse.
  - The WCH-style interleaved order.
  - Direct member stores.
  - A float[2] array.
  - An aggregate initializer.
  - `+=` on members.
  - Stores before the adds.

## Diagnosis, round 20 (2026-12-24, r20-regs2): cause found, nothing compiled

The attempt count is unchanged (used up).

**Differences of the saved form (154 against 156 instructions).** Left and top are in r9 and sl, retail
has them in sl and r9. The addition for the right edge comes before the conversion for the bottom edge.
The four region stores have another order.

**Cause.** The region is a whole-struct assignment, as in the exact SlideControl and AnalogStick
constructors, and not four member stores. In the IRA dump of the saved form left (allocno 26) has
priority 2000 with 12 conflicts and top (27) has 2181 with 11, so left is pushed first and coloured
last. With the assignment all four stores follow both additions. The conflict sets are then equal, the
tie is broken by the allocno number, and left gets sl and top r9 as in retail.

**Proposed form (not compiled), in the Wheel unit**, with the HudTouchRegion, vector2df and dimension2df
types of SwipeButton.cpp (user-defined copy constructor and `operator=`). `Wheel::update` has to keep its
bytes with that view; write it as `SlideControl::update` is written.

    Wheel::Wheel(ASprite* sprite, int frame)
        : HudElement(sprite, frame, true), m_direction(false), m_amount(0.0f), m_centerX(0.0f),
          m_centerY(0.0f), m_previousTouchX(0.0f), m_previousTouchY(0.0f)
    {
        const SpriteFrame* spriteFrame = this->sprite->GetFrame(this->frame);
        const SpriteFModule* part = this->sprite->GetFModule(spriteFrame->firstFModule);
        const float anchorY = part->y;
        const float anchorX = part->x;
        positionX = anchorX;
        positionY = anchorY;
        const SpriteModule* module = this->sprite->GetModule(part->module);
        touchRegion = HudTouchRegion(vector2df(part->x - 50, part->y - 50),
                                     dimension2df(part->x + module->width + 50,
                                                  part->y + module->height + 50));
        m_range = 70;
        const float centerY = (module->height >> 1) + part->y;
        const float centerX = part->x + m_range;   // m_range is unsigned: __aeabi_ui2f
        m_centerX = centerX;
        m_centerY = centerY;
    }

**Prediction.** Both constructors equal at 344 bytes. Every difference is covered. Confidence about 88%;
the risk is the order of the conversions for the centre.
