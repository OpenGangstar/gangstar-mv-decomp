// Reconstructed from Miami retail assembly.
// Script commands: StoryWaitPhoto::update and ActorSetWeapon::setWeapon.

struct WeaponInfos;

class Weapon {
public:
    int getWeaponType() const;
    int getAmmoType() const;
    int getClipSize() const;
    int getClip() const;
};

class LevelObject {
public:
    unsigned char unknown000[0x6fc];
    unsigned int photoFlags;                // +0x6fc
};

class Character {
public:
    virtual void characterSlot0();
    virtual void characterSlot1();
    virtual void characterSlot2();
    virtual void characterSlot3();
    virtual void characterSlot4();
    virtual void characterSlot5();
    virtual void characterSlot6();
    virtual void characterSlot7();
    virtual void characterSlot8();
    virtual void characterSlot9();
    virtual void characterSlot10();
    virtual void characterSlot11();
    virtual void characterSlot12();
    virtual void characterSlot13();
    virtual void characterSlot14();
    virtual void characterSlot15();
    virtual void characterSlot16();
    virtual void characterSlot17();
    virtual void characterSlot18();
    virtual void characterSlot19();
    virtual void characterSlot20();
    virtual void characterSlot21();
    virtual void characterSlot22();
    virtual void characterSlot23();
    virtual void characterSlot24();
    virtual void characterSlot25();
    virtual void characterSlot26();
    virtual void characterSlot27();
    virtual void characterSlot28();
    virtual void characterSlot29();
    virtual void characterSlot30();
    virtual void characterSlot31();
    virtual void characterSlot32();
    virtual void characterSlot33();
    virtual void characterSlot34();
    virtual void characterSlot35();
    virtual void characterSlot36();
    virtual void characterSlot37();
    virtual void characterSlot38();
    virtual void characterSlot39();
    virtual void characterSlot40();
    virtual void characterSlot41();
    virtual void characterSlot42();
    virtual void characterSlot43();
    virtual void characterSlot44();
    virtual void characterSlot45();
    virtual void characterSlot46();
    virtual void characterSlot47();
    virtual void characterSlot48();
    virtual void characterSlot49();
    virtual void characterSlot50();
    virtual void characterSlot51();
    virtual void characterSlot52();
    virtual void characterSlot53();
    virtual void characterSlot54();
    virtual void characterSlot55();
    virtual void characterSlot56();
    virtual void characterSlot57();
    virtual void characterSlot58();
    virtual void characterSlot59();
    virtual void characterSlot60();
    virtual void characterSlot61();
    virtual void selectWeapon(int weapon);  // +248
    virtual void characterSlot63();
    virtual void characterSlot64();
    virtual void characterSlot65();
    virtual void characterSlot66();
    virtual void characterSlot67();
    virtual void characterSlot68();
    virtual void characterSlot69();
    virtual void characterSlot70();
    virtual void characterSlot71();
    virtual void characterSlot72();
    virtual void characterSlot73();
    virtual void characterSlot74();
    virtual void characterSlot75();
    virtual void characterSlot76();
    virtual void characterSlot77();
    virtual void characterSlot78();
    virtual Weapon* getWeapon();            // +316

    int getPreviousWeapon() const;
    void setPreviousWeapon(int weapon);
    bool isPlayer() const;
    void changeWeapon(int weapon);
};

class SavePositionInterface {
public:
    virtual void playerSlot0();
    virtual void playerSlot1();
    virtual void playerSlot2();
    virtual void playerSlot3();
    virtual void playerSlot4();
    virtual void playerSlot5();
    virtual void playerSlot6();
    virtual void playerSlot7();
    virtual void playerSlot8();
    virtual void playerSlot9();
    virtual void playerSlot10();
    virtual void playerSlot11();
    virtual void playerSlot12();
    virtual void playerSlot13();
    virtual void playerSlot14();
    virtual void playerSlot15();
    virtual void playerSlot16();
    virtual void playerSlot17();
    virtual Weapon* getCurrentWeapon();     // +72
    virtual void playerSlot19();
    virtual void playerSlot20();
    virtual void playerSlot21();
    virtual void playerSlot22();
    virtual void playerSlot23();
    virtual void playerSlot24();
    virtual void playerSlot25();
    virtual void playerSlot26();
    virtual void playerSlot27();
    virtual void playerSlot28();
    virtual void giveWeapon(int weapon);    // +116
    virtual void playerSlot30();
    virtual void playerSlot31();
    virtual void playerSlot32();
    virtual void playerSlot33();
    virtual void playerSlot34();
    virtual void playerSlot35();
    virtual WeaponInfos& getWeaponInfos();  // +144
};

class Player : public SavePositionInterface, public Character {
public:
    static Player* s_player;
};

class WeaponManager {
public:
    static WeaponManager* s_weaponManager;
    void unlockWeapon(int weapon, WeaponInfos& infos, bool select);
    Weapon* getWeaponInList(int weapon, WeaponInfos& infos);
    int getAmmo(int type, WeaponInfos& infos);
    void setAmmo(int type, int ammo, WeaponInfos& infos);
};

class MenuManager {
public:
    enum eText {
        TextPhoto = 17,
        ET_FORCE_32BIT = 0x7fffffff
    };

    static MenuManager* getInstance();
    void setText(eText text, int value, int* arguments);
};

class Script {
public:
    unsigned char unknown00[20];
    LevelObject* target;                    // +20
};

namespace ScriptCommands {

class Command {
protected:
    void* vtable;
    Script* script;                         // +4
    unsigned char unknown08[8];
};

class StoryWaitPhoto : public Command {
public:
    bool update(int dt);
    void end();

private:
    unsigned char unknown10[8];
    int timer;                              // +24
    int clip;                               // +28
    bool done;                              // +32
};

bool StoryWaitPhoto::update(int dt)
{
    Weapon* weapon = Player::s_player->getCurrentWeapon();
    timer -= dt;
    LevelObject* target = script->target;
    if (!done) {
        if (weapon && weapon->getWeaponType() == 15 && clip != weapon->getClip()) {
            timer = 2000;
            if (!(target->photoFlags & 0x40000)) {
                if (!(target->photoFlags & 0x20000)) {
                    if (!(target->photoFlags & 0x80000)) {
                        if (!(target->photoFlags & 0x100000))
                            MenuManager::getInstance()->setText(MenuManager::TextPhoto, 0x3061, 0);
                        else
                            MenuManager::getInstance()->setText(MenuManager::TextPhoto, 0x3064, 0);
                    } else {
                        MenuManager::getInstance()->setText(MenuManager::TextPhoto, 0x3063, 0);
                    }
                } else {
                    MenuManager::getInstance()->setText(MenuManager::TextPhoto, 0x3065, 0);
                }
            } else {
                MenuManager::getInstance()->setText(MenuManager::TextPhoto, 0x3062, 0);
            }
            clip = weapon->getClip();
        }
        if (target->photoFlags & 0x10000) {
            timer = 2000;
            MenuManager::getInstance()->setText(MenuManager::TextPhoto, 0x3060, 0);
            done = true;
            end();
        }
    }
    if (timer > 0)
        return false;
    MenuManager::getInstance()->setText(MenuManager::TextPhoto, -1, 0);
    if (done)
        return true;
    timer = 2000;
    return false;
}

class ActorSetWeapon : public Command {
public:
    void setWeapon(Character* character, int weapon, bool select);

private:
    static void storePreviousWeapon(Character* character)
    {
        if (character->getPreviousWeapon() == -1)
            character->setPreviousWeapon(character->getWeapon()->getWeaponType());
    }

    void setClips(WeaponManager* manager, Player* player, int weapon)
    {
        Weapon* listed = manager->getWeaponInList(weapon, player->getWeaponInfos());
        int ammo = manager->getAmmo(listed->getAmmoType(), player->getWeaponInfos());
        int clipSize = player->getCurrentWeapon()->getClipSize();
        int spareClips = ammo / clipSize - 2;
        if (spareClips < clips)
            manager->setAmmo(listed->getAmmoType(), clips * clipSize,
                             Player::s_player->getWeaponInfos());
        else
            manager->setAmmo(listed->getAmmoType(), ammo - 2 * clipSize,
                             player->getWeaponInfos());
    }

    int clips;                              // +16
};

void ActorSetWeapon::setWeapon(Character* character, int weapon, bool select)
{
    storePreviousWeapon(character);
    if (character->isPlayer()) {
        Player* player = static_cast<Player*>(character);
        WeaponManager* manager = WeaponManager::s_weaponManager;
        manager->unlockWeapon(weapon, player->getWeaponInfos(), select);
        player->giveWeapon(weapon);
        if (clips > 0)
            setClips(manager, player, weapon);
    } else {
        character->selectWeapon(weapon);
        character->changeWeapon(weapon);
    }
}

}
