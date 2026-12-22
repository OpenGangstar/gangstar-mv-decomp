# CharacterSFXManager::triggerAnimationMapSound (0x36cd08, 160 B)

Symbol: `_ZNK19CharacterSFXManager24triggerAnimationMapSoundEP9Characteriiib`. Status: nonmatching after 6 attempts (got-tools-v3.1, GCC 4.4.0, standard Miami GOT flags).

The best source is `CharacterSFXManagerAnimationMap.cpp`. It is the same size as retail (160/160 B) with 112 non-relocation byte differences. The semantics, the GOT use (`gPhonePerf` +3) and the prologue match retail. The entry block matches up to the `wrapped` test.

Remaining difference: block layout. Retail branches `beq` to the forward loop and falls through into the reversed (wrapped) loop. The reversed loop tests `previousFrame <= frame` before `currentFrame > frame`. GCC always places the forward loop first and tests the current frame first.

These had no effect on the layout:
- Swapping the order of the if/else branches.
- Swapping operand order in the conditions.
- Splitting the `gPhonePerf` / sound-37 check into explicit branches.
- Writing the reversed condition as `!(a && b)`.
