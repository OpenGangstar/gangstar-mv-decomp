# CharacterAnimator::isCurrentMainAnimation (0x335618, 48 B) - nonmatching

Source: `CharacterAnimatorMainAnimation.cpp` with the class view of
`src/game/characters/CharacterAnimatorSubAnimation.cpp`; externals AnimationManager::getInstance,
AnimationManager::getAnimation. Size 48 matches and both arms match; only block order differs:
retail falls through into the `animation < 0` arm (`bge` to the lookup arm), ours falls through
into the lookup arm (`blt`). Attempts (2): early-return form, single result variable with if/else.
