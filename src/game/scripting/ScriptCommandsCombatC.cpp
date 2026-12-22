// Reconstructed from Miami retail assembly.
// Script commands: ActorSetWeapon::setup, StoryWaitStolen::update,
// ObjectEnable::revert and StoryWaitPhoto::end.

extern "C" int strcmp(const char*, const char*);

struct WeaponInfos;

class Weapon {
public:
    int getWeaponType() const;
};

class LevelObject {
public:
    virtual void levelSlot0();
    virtual void levelSlot1();
    virtual void levelSlot2();
    virtual void levelSlot3();
    virtual void levelSlot4();
    virtual void levelSlot5();
    virtual void levelSlot6();
    virtual void levelSlot7();
    virtual void levelSlot8();
    virtual void levelSlot9();
    virtual void levelSlot10();
    virtual void levelSlot11();
    virtual void levelSlot12();
    virtual void levelSlot13();
    virtual void levelSlot14();
    virtual void levelSlot15();
    virtual void levelSlot16();
    virtual void levelSlot17();
    virtual void levelSlot18();
    virtual void levelSlot19();
    virtual void levelSlot20();
    virtual void levelSlot21();
    virtual void levelSlot22();
    virtual void levelSlot23();
    virtual void levelSlot24();
    virtual void levelSlot25();
    virtual void levelSlot26();
    virtual void levelSlot27();
    virtual void levelSlot28();
    virtual void levelSlot29();
    virtual void levelSlot30();
    virtual void levelSlot31();
    virtual void levelSlot32();
    virtual void levelSlot33();
    virtual bool isDestroyed();             // +136
    virtual void levelSlot35();
    virtual void levelSlot36();
    virtual void levelSlot37();
    virtual void levelSlot38();
    virtual void levelSlot39();
    virtual void levelSlot40();
    virtual void levelSlot41();
    virtual void levelSlot42();
    virtual void enable();                  // +172

    void showHighlight(int mode);

    unsigned short flags;                   // +4
    unsigned char unknown006[28 - 6];
    const char* name;                       // +28
};

class Vehicle : public LevelObject {
};

class Character : public LevelObject {
public:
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
    virtual void characterSlot62();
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

    bool isSeatedInVehicle() const;
    bool isInAVehicle() const;

    unsigned char unknown020[0x4c0 - 32];
    bool enabledByScript;                   // +0x4c0
};

class SavePositionInterface {
public:
    virtual void playerSlot0();
    virtual void playerSlot1();
    virtual void playerSlot2();
    virtual void playerSlot3();
    virtual void playerSlot4();
    virtual bool isSniping();               // +20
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
    virtual Vehicle* getVehicle();          // +68
    virtual void playerSlot18();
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
    virtual void playerSlot29();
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
    void lockAllWeapons(WeaponInfos& infos);
};

class GameObjectManager {
public:
    static bool isVehicle(const LevelObject* object);
    static bool isCharacter(const LevelObject* object);
};

class CHudManager {
public:
    static void displayOnMinimap(LevelObject* object, bool show, bool blink);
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

class CControlManager {
public:
    void exitSniping(bool instant, bool restore);
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown00000[0x179e4];
    CControlManager* controlManager;        // +0x179e4
};

class CameraManager {
public:
    static CameraManager* getInstance();
    void enterMode(int mode, LevelObject* target, float blend, int flags);
};

class Script {
public:
    LevelObject* findObject(const char* name) const;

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

class ActorSetWeapon : public Command {
public:
    void setup();
    void setWeapon(Character* character, int weapon, bool select);
    void removeWeapon(Character* character, int slot);

private:
    unsigned char unknown10[8];
    const char* actorName;                  // +24
    int weapon;                             // +28
    int previousWeapon;                     // +32
};

void ActorSetWeapon::setup()
{
    Character* character = static_cast<Character*>(script->findObject(actorName));
    previousWeapon = character->getWeapon()->getWeaponType();
    if (weapon > 0) {
        setWeapon(character, weapon, true);
    } else if (weapon == 0) {
        setWeapon(character, 1, true);
        WeaponManager::s_weaponManager->lockAllWeapons(static_cast<Player*>(character)->getWeaponInfos());
    } else {
        removeWeapon(character, -weapon);
    }
}

class StoryWaitStolen : public Command {
public:
    bool update(int dt);
};

bool StoryWaitStolen::update(int dt)
{
    LevelObject* target = script->target;
    if (Player::s_player->getVehicle() && Player::s_player->getVehicle()->name &&
        strcmp(Player::s_player->getVehicle()->name, target->name) == 0) {
        target->showHighlight(-1);
        CHudManager::displayOnMinimap(target, false, true);
        return Player::s_player->isSeatedInVehicle();
    }
    target->showHighlight(1);
    CHudManager::displayOnMinimap(target, true, true);
    return false;
}

class ObjectEnable : public Command {
public:
    void revert();

private:
    unsigned char unknown10[12];
    const char* objectName;                 // +28
};

void ObjectEnable::revert()
{
    LevelObject* object = script->findObject(objectName);
    if (GameObjectManager::isVehicle(object) && !object->isDestroyed() &&
        object == Player::s_player->getVehicle() && Player::s_player->isInAVehicle()) {
        object->flags |= 0x800;
        return;
    }
    object->enable();
    if (GameObjectManager::isCharacter(object))
        static_cast<Character*>(object)->enabledByScript = false;
}

class StoryWaitPhoto : public Command {
public:
    void end();

private:
    unsigned char unknown10[4];
    const char* objectName;                 // +20
};

void StoryWaitPhoto::end()
{
    LevelObject* object = script->findObject(objectName);
    object->showHighlight(-1);
    CHudManager::displayOnMinimap(object, false, true);
    MenuManager::getInstance()->setText(MenuManager::TextPhoto, -1, 0);
    if (Player::s_player->isSniping()) {
        Application::GetInstance()->controlManager->exitSniping(true, false);
        CameraManager::getInstance()->enterMode(0, Player::s_player, 0, 0);
    }
}

}
