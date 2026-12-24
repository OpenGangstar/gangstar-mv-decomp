// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ai/NPC.cpp. WCH MIT notice retained in
// src/game/rendering/WCH-LICENSE.txt.
// Miami clears the target of every type-8 character aimed at this NPC,
// resets player-type objects' targets, and stops the NPC's looping sound.

class LevelObject {
public:
    static signed char s_type[];

    virtual void lo0();
    unsigned short m_flags;
    unsigned char unknown6[6];
    LevelObject* next;       // +0xc
    unsigned char unknown16[20];
    unsigned char typeIndex; // +0x24
};

class GameObjectManager {
public:
    static GameObjectManager* s_gom;
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void RemoveAndDestroy(LevelObject* object); // +0xc
    LevelObject* GetFirst(int list);
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void stop(int id, int handle, float fadeTime);
};

class Updatable {
public:
    virtual void u0();
};

class Character : public Updatable, public LevelObject {
public:
    void OnDespawn();
    void SetTarget(Character* value) { target = value; }

    unsigned char unknown2c[0x650 - 0x2c];
    Character* target; // +0x650
};

class Player : public Character {
public:
    static Player* s_player;
    void _SetTarget(LevelObject* object, bool force);
};

// Type-8 objects keep their target at LevelObject +0x64c.
class TargetingObject : public LevelObject {
public:
    unsigned char unknown25[0x64c - 0x25];
    Character* target; // +0x64c
};

class NPC : public Character {
public:
    void OnDespawn();

private:
    unsigned char unknown654[0x6b0 - 0x654];
    LevelObject* weapon;    // +0x6b0
    unsigned char unknown6b4[0x70c - 0x6b4];
    int loopSound;          // +0x70c
    int loopSoundHandle;    // +0x710
};

void NPC::OnDespawn()
{
    if (weapon)
        GameObjectManager::s_gom->RemoveAndDestroy(weapon);
    weapon = 0;
    Character::OnDespawn();
    for (LevelObject* object = GameObjectManager::s_gom->GetFirst(0); object; object = object->next) {
        if (LevelObject::s_type[object->typeIndex] == 8) {
            TargetingObject* targeting = static_cast<TargetingObject*>(object);
            if (targeting->target == this)
                targeting->target = 0;
        }
        if (LevelObject::s_type[object->typeIndex] == 11) {
            Player* player = static_cast<Player*>(object);
            player->SetTarget(0);
            player->_SetTarget(0, true);
        }
    }
    Player* player = Player::s_player;
    if (player->target == this) {
        player->SetTarget(0);
        player->_SetTarget(0, true);
    }
    if (loopSound >= 0)
        SoundManager::getInstance()->stop(loopSound, loopSoundHandle, 1000.0f);
    loopSound = -1;
    loopSoundHandle = -1;
}
