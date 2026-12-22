// Nonmatching candidate for CharacterAnimator::isCurrentMainAnimation (0x335618).
// Compile with the class view of src/game/characters/CharacterAnimatorSubAnimation.cpp.

bool CharacterAnimator::isCurrentMainAnimation(int animation) const
{
    bool result;
    if (animation < 0) {
        result = mainAnimationId - animation == 0;
    } else {
        const int current = mainAnimation;
        const int requested = AnimationManager::getInstance()->getAnimation(animationSet(), animation);
        result = current - requested == 0;
    }
    return result;
}
