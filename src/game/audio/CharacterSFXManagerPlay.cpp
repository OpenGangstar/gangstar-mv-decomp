// Reconstructed from Miami retail assembly.
// CharacterSFXManager has no West Coast Hustle counterpart. Partial Miami
// ABI views only: Character dispatch slots are named by observed use.

namespace glitch { namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
};
} }

class Weapon {
public:
    int getWeaponType() const;
};

class Character;

struct CharacterDispatch {
    unsigned int unknown0[23];
    glitch::core::vector3d<float> (*getPosition)(const Character*); // +92
    unsigned int unknown96[55];
    Weapon* (*getCurrentWeapon)(Character*); // +316
};

class LevelObject {
public:
    const CharacterDispatch* dispatch;
};

class Character : public LevelObject {
public:
    bool isCurrentPlayer() const;

    unsigned char unobserved4[1492];
    int soundSet; // 1496
    int* lastSounds; // 1500
};

class GameObjectManager {
public:
    static bool isCritter(LevelObject* object);
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int sound, const glitch::core::vector3d<float>* position, bool loop, int flags);
    void fireAndForget(int sound, const glitch::core::vector3d<float>& position, bool loop, int flags)
    {
        fireAndForget(sound, &position, loop, flags);
    }
};

enum { WEAPON_TYPE_MELEE_BLADE = 2, CRITTER_ATTACK_SFX = 34 };

class CharacterSFXManager {
public:
    void playMeleeWooshSFX(Character* character, int sound) const;
    bool playSFX(Character* character, int type) const;
    void playMeleeAttackSFX(Character* character, int sound) const;

private:
    int getRandomSFX(int soundSet, int type, int& last) const;
};

void CharacterSFXManager::playMeleeWooshSFX(Character* character, int sound) const
{
    if (GameObjectManager::isCritter(character))
        return;
    if (character->dispatch->getCurrentWeapon(character)->getWeaponType() == WEAPON_TYPE_MELEE_BLADE)
        SoundManager::getInstance()->fireAndForget(sound + 212, character->dispatch->getPosition(character), false, 0);
    else
        SoundManager::getInstance()->fireAndForget(sound + 224, character->dispatch->getPosition(character), false, 0);
}

bool CharacterSFXManager::playSFX(Character* character, int type) const
{
    int sfx = getRandomSFX(character->soundSet, type, character->lastSounds[type]);
    if (sfx < 0)
        return false;
    if (character->isCurrentPlayer())
        SoundManager::getInstance()->fireAndForget(sfx, 0, false, 0);
    else
        SoundManager::getInstance()->fireAndForget(sfx, character->dispatch->getPosition(character), false, 0);
    return true;
}
