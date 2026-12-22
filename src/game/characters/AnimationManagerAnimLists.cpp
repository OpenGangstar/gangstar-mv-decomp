// AnimationManager::getDrivingAnimList and resetCombatAnimList.
// Reconstructed from Miami retail assembly. Both switch the character's
// animation set to an entry of the global 692-byte Data::AnimationSet table;
// entry 24 is the default combat list.

namespace Data {
struct AnimationSet {
    unsigned char unobserved[692];
};
}  // namespace Data

extern Data::AnimationSet* s_animationSet;

class Character {
public:
    unsigned char unknown0[0x2c];
    Data::AnimationSet animationSet;    // +0x2c
    int combatAnimationSet;             // +0x2e0
};

class Vehicle {
public:
    unsigned char unknown0[0x144];
    int drivingAnimationSet;            // +0x144
};

enum { DEFAULT_COMBAT_ANIMATION_SET = 24 };

class AnimationManager {
public:
    void getDrivingAnimList(Character& character, const Vehicle& vehicle) const;
    void resetCombatAnimList(Character& character) const;
    void switchAnimations(Data::AnimationSet& target, const Data::AnimationSet& source) const;
};

void AnimationManager::getDrivingAnimList(Character& character, const Vehicle& vehicle) const
{
    switchAnimations(character.animationSet, s_animationSet[vehicle.drivingAnimationSet]);
}

void AnimationManager::resetCombatAnimList(Character& character) const
{
    switchAnimations(character.animationSet, s_animationSet[character.combatAnimationSet]);
    switchAnimations(character.animationSet, s_animationSet[DEFAULT_COMBAT_ANIMATION_SET]);
}
