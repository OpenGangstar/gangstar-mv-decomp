// Near match for AnimationManager::getCombatAnimList (0x32fedc, 164 B).
// Compile together with the declarations in src/game/characters/AnimationManager.cpp (tu-animation-manager).

void AnimationManager::getCombatAnimList(Character& character, const Weapon& weapon) const
{
    Data::AnimationSet& target = character.animationSet;
    if (!character.usesAlternateCombatList()) {
        switchAnimations(target, s_animationSet[character.combatAnimationSet]);
        int set = character.combatStance == COMBAT_STANCE_PRIMARY ? weapon.primaryAnimationSet
                                                                  : weapon.secondaryAnimationSet;
        switchAnimations(target, s_animationSet[set]);
    } else {
        switchAnimations(target, s_animationSet[ALTERNATE_COMBAT_ANIMATION_SET]);
        switchAnimations(target, s_animationSet[weapon.alternateAnimationSet]);
    }
}
