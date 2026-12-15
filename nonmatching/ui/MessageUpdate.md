# Message::update research

Inactive source for `_ZN7Message6updateEd` (0x2bb589, 362 bytes). No credit.
Flags: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`. Externals: ScriptManager::getInstance/isInCinematic, Message::clearMessage/setAnim,
MenuManager::getInstance/setText (int and const char*), AnimObject::IsAnimOver(float),
PLT __aeabi_i2d (0x27f150), __aeabi_dsub (0x27ea18), __aeabi_d2iz, __aeabi_d2f.

## Attempts (3)

1. WCH structure adapted (virtual slot-0 Update, float IsAnimOver): 155/156.
2. Early-return structure: 157/156, same layout.
3. IsAnimOver returning int: unchanged.

## Remaining difference

Branch probability / block layout only: retail treats `timer <= 0` and
`!IsAnimOver(...)` as unlikely (out-of-line blocks, `ble`/`beq` forward),
ours inverts with an extra unconditional jump. Instruction content matches.
Requires MenuManager::eText to be int-sized (TextLast = 0x7fffffff).

## Next hypothesis

Original condition spelling or a helper inlined from Message.h changing the
predictor inputs; compare with neighbouring Message routines once matched.
