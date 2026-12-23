// Reconstructed from Miami retail assembly; near miss, see WeaponPlayShootSound.md. The case structure
// follows gangstar-wch-decomp src/game/combat/Weapon.cpp (MIT, src/game/world/WCH-LICENSE.txt).
// Fragment: it was compiled inside src/game/combat/Weapon.cpp with these class views in place of
// that file's SoundManager and Player, lrand48 declared and value6c unsigned.

extern "C" long lrand48();

class SoundManager {
public:
    static SoundManager* getInstance();
    int fireAndForget(int sound, const Vector3* position, bool loop, int flags);
    void stop(int sound, int handle, float fade);
    int playEx(int sound, const Vector3* position, bool loop, float volume, int fade, bool flag,
               float pitch, void (*callback)());
    void setSourcePos(int sound, int handle, const Vector3& position);

    int playLoop(int sound, const Vector3* position)
    {
        unknown27c = true;
        const int handle = playEx(sound, position, true, 1.0f, 0, true, 1.0f, 0);
        unknown27c = false;
        return handle;
    }

    unsigned char unknown000[0x27c];
    bool unknown27c;                        // +0x27c, set around playEx
};

class PlayerPrimary {
public:
    virtual void unknownPlayerSlot0();
    virtual void unknownPlayerSlot1();
    virtual void unknownPlayerSlot2();
    virtual void unknownPlayerSlot3();
    virtual void unknownPlayerSlot4();
    virtual void unknownPlayerSlot5();
    virtual void unknownPlayerSlot6();
    virtual void unknownPlayerSlot7();
    virtual void unknownPlayerSlot8();
    virtual void unknownPlayerSlot9();
    virtual void unknownPlayerSlot10();
    virtual void unknownPlayerSlot11();
    virtual void unknownPlayerSlot12();
    virtual void unknownPlayerSlot13();
    virtual void unknownPlayerSlot14();
    virtual void unknownPlayerSlot15();
    virtual void unknownPlayerSlot16();
    virtual LevelObject* getWeapon();       // slot 17 (+68)
};

// Player has a 4-byte primary base, so its Character subobject sits at +4.
class Player : public PlayerPrimary, public Character {
public:
    static Player* s_player;
};

void Weapon::playShootSound(Character* character)
{
    Vector3 position(0.0f, 0.0f, 0.0f);
    if (character && character->isInAVehicle())
        position = character->getVehicle()->GetPosition();
    else
        position = GetPosition();
    switch (getWeaponType()) {
    case 14:
        SoundManager::getInstance()->fireAndForget(255, &position, false, 0);
        break;
    case 3:
    case 5:
        SoundManager::getInstance()->fireAndForget(215, &position, false, 0);
        break;
    case 4:
        SoundManager::getInstance()->fireAndForget(242 + lrand48() % 4, &position,
                                                   character == Player::s_player, 0);
        break;
    case 6:
        SoundManager::getInstance()->fireAndForget(253, &position, false, 0);
        break;
    case 7:
    case 8:
        // Bit 3 alternates between two shot sounds.
        if (weaponFlags & 8) {
            weaponFlags &= ~8u;
            SoundManager::getInstance()->fireAndForget(258, &position,
                                                       character == Player::s_player, 0);
        } else {
            weaponFlags |= 8;
            SoundManager::getInstance()->fireAndForget(259, &position,
                                                       character == Player::s_player, 0);
        }
        break;
    case 9:
        if (weaponFlags & 8) {
            weaponFlags &= ~8u;
            SoundManager::getInstance()->fireAndForget(207, &position,
                                                       character == Player::s_player, 0);
        } else {
            weaponFlags |= 8;
            SoundManager::getInstance()->fireAndForget(208, &position,
                                                       character == Player::s_player, 0);
        }
        break;
    case 10:
        // -2: idle, -1: the start sound was played, otherwise the handle of the loop.
        if (shootSoundHandle == -2) {
            playStartShootSound(position);
            shootSoundHandle = -1;
        } else if (shootSoundHandle == -1) {
            shootSoundHandle = SoundManager::getInstance()->playLoop(227, &position);
        } else {
            SoundManager::getInstance()->setSourcePos(227, shootSoundHandle, position);
        }
        break;
    case 11:
        SoundManager::getInstance()->fireAndForget(251, &position, false, 0);
        break;
    case 12:
        if (value6c > 120)
            SoundManager::getInstance()->fireAndForget(232, &position, false, 0);
        break;
    case 15:
        SoundManager::getInstance()->fireAndForget(218, &position, false, 0);
        break;
    case 13:
        if (value6c > 120)
            SoundManager::getInstance()->fireAndForget(248, &position, false, 0);
        break;
    }
}
