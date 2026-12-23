# Moto::UpdatePhysic(float) near miss

- Symbol: `_ZN4Moto12UpdatePhysicEf`, retail 0x341c20 (Thumb), 8260 bytes.
- Source: `MotoUpdatePhysic.cpp`, the complete `tu-moto` unit with form 3. It is not selected in the unit.
- Result: 8240 bytes. A diff of the disassembly, with relocation targets resolved, gives a ratio of 0.8838
  (3015 of 3407 retail instructions line up with exactly equal operands).
- Attempts: 3 of 6. Sizes and exact ratios: 8240 / 0.8754, 8240 / 0.8747, 8240 / 0.8838.
- With the added types every selected function of `tu-moto` still matched at object level. No linked check was made.

The general rules are in `CarUpdatePhysic.md`. The function has no WCH counterpart for the burnout, wheelie and
stoppie parts; these were written from the retail listing. Field names are provisional.

## Remaining differences (retail offset from the function start)

1. Retail places the burnout block (0xcd8, with the revolute joint) and the friction arm of other drivers (0xdb4)
   after the achievement and jump code. Ours places them before the wheelie part (0x7a6 in retail). This is the largest loss.
   In our dumps the `accelerationAmount == 0.0f` test is reached with frequency 382 and is therefore placed early.
   Two explanations fit the retail order, neither tested: the first `if (driver)` has probability 69.8% instead of
   85%, which GCC gives when the arm starts with a real call at profile time; or the arm that clears `unknown450`
   is likelier than 50%. The second one would also explain 0x174, where retail jumps to a distant `unknown450 = true`.
   Form 3 moved the rider animations to an inline helper to get the first effect, but GCC inlines it before the
   profile, so the probability stayed at 85%.
2. 0x450: retail has the `drag *= dragFactor / length` block inline, ours far away. The two ways to write the drag
   condition gave the same layout.
3. 0x1504 and 0x15c2: the clamps of the rider's lean. Retail keeps the limits and `-lean` in memory and selects a
   pointer; the `?:` on `min_`/`max_` references comes close, but the frame is 8 bytes too small (0x134, retail 0x13c).
4. 0x35e, 0x424: exchanged stack slots 0x14 and 0x1c.
5. Positions of the `getBurnoutAnimation` and animation 156 blocks (0x116c, 0x164a), probably a consequence of 1.

## What is settled

- The drift of the bike starts at 0.25f without flag 2 (Car uses 0.5f), with one threshold of `skidThreshold * 175000.0f`.
- `threshold > measure` and a named `slideLimit` give the retail comparison operands.
- The burnout force is `dt * 5000.0f` along the second body axis after `vector2d::rotateBy(+-90 * turnAmount)`.
- The trail restart tests only the rear wheel, unlike Car and Boat.
