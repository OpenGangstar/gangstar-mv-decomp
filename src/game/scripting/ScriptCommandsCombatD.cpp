// Reconstructed from Miami retail assembly.
// Script commands: MissionStart::setup, ActorAcquireTarget::setup,
// ObjectToEscape::setup and CamDefault::skip.

class Character;

struct ObjectTemplate {
    unsigned char unknown000[284];
    unsigned int flags;                     // +284
};

class LevelObject {
public:
    static signed char s_type[];

    enum Type {
        TypeCharacter = 8
    };

    virtual void levelSlot0();
    virtual void levelSlot1();
    virtual void levelSlot2();
    virtual void levelSlot3();
    virtual void levelSlot4();
    virtual void levelSlot5();
    virtual void levelSlot6();
    virtual void levelSlot7();
    virtual void levelSlot8();
    virtual void setTarget(LevelObject* target);        // +36
    virtual void levelSlot10();
    virtual void levelSlot11();
    virtual void levelSlot12();
    virtual void levelSlot13();
    virtual void say(int line, int flags);              // +56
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
    virtual void levelSlot34();
    virtual void levelSlot35();
    virtual void levelSlot36();
    virtual void levelSlot37();
    virtual void levelSlot38();
    virtual void levelSlot39();
    virtual void levelSlot40();
    virtual void levelSlot41();
    virtual void levelSlot42();
    virtual void levelSlot43();
    virtual void levelSlot44();
    virtual void levelSlot45();
    virtual void levelSlot46();
    virtual void levelSlot47();
    virtual void levelSlot48();
    virtual void levelSlot49();
    virtual void levelSlot50();
    virtual void levelSlot51();
    virtual void levelSlot52();
    virtual void levelSlot53();
    virtual void levelSlot54();
    virtual void levelSlot55();
    virtual void levelSlot56();
    virtual void levelSlot57();
    virtual void levelSlot58();
    virtual void levelSlot59();
    virtual void levelSlot60();
    virtual void levelSlot61();
    virtual void levelSlot62();
    virtual void levelSlot63();
    virtual void levelSlot64();
    virtual void levelSlot65();
    virtual void levelSlot66();
    virtual LevelObject* getCurrentVehicle();           // +268
    virtual void levelSlot68();
    virtual void levelSlot69();
    virtual void levelSlot70();
    virtual void levelSlot71();
    virtual void levelSlot72();
    virtual void levelSlot73();
    virtual void levelSlot74();
    virtual void levelSlot75();
    virtual void levelSlot76();
    virtual bool isHighlightable();                     // +308

    void showHighlight(int mode);
    bool isEnabled() const;

    bool isHiddenFromHud() const
    {
        return objectTemplate && (objectTemplate->flags & 1);
    }

    unsigned char unknown004[20 - 4];
    ObjectTemplate* objectTemplate;         // +20
    unsigned char unknown018[36 - 24];
    unsigned char typeIndex;                // +36
};

class Character : public LevelObject {
public:
    Character* getAttackableTarget();
    bool isInAVehicle() const;

    unsigned char unknown025[0x64c - 37];
    Character* target;                      // +0x64c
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
    virtual LevelObject* getVehicle();      // +68
};

class Player : public SavePositionInterface, public Character {
public:
    static Player* s_player;
    static Player* s_defaultPlayer;
    static void switchPlayer(Player* player);
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    void MiniSaveErase();

    unsigned char unknown00[8];
};

class Radio {
public:
    unsigned char unknown00[96];
    bool playing;                           // +96
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    static void displayOnMinimap(LevelObject* object, bool show, bool blink);

    unsigned char unknown00[116];
    Radio* radio;                           // +116
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void stopRadio();
};

class MenuManager {
public:
    static MenuManager* getInstance();
    void forceCloseTutorial();
};

class GS3DStuff {
public:
    static void streamingInit();
};

void checkVehicleForQuickFix();

class GameObjectManager {
public:
    static bool isCop(const Character* character);
    static bool isHelicopter(LevelObject* object);
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();

    void* unknown00;
    int level;                              // +4
};

class StoryManager {
public:
    static StoryManager* getInstance();
    void addEscapeTarget(LevelObject* object, int distance);
};

class CameraManager {
public:
    static CameraManager* getInstance();
    void enterMode(int mode, LevelObject* target, float blend, int flags);

    unsigned char unknown00[32];
    int shake;                              // +32
};

class Script;

class ScriptManager {
public:
    static ScriptManager* getInstance();

    unsigned char unknown00[20];
    Script* currentScript;                  // +20
    unsigned char unknown18[68 - 24];
    int missionStarted;                     // +68
};

class Script {
public:
    LevelObject* findObject(const char* name) const;
};

namespace ScriptCommands {

class Command {
protected:
    void* vtable;
    Script* script;                         // +4
    unsigned char unknown08[8];
};

class MissionStart : public Command {
public:
    void setup();
};

void MissionStart::setup()
{
    SaveGame save;
    save.MiniSaveErase();
    ScriptManager::getInstance()->currentScript = script;
    if (Player::s_player->getVehicle() && CHudManager::s_hudManager->radio->playing)
        SoundManager::getInstance()->stopRadio();
    checkVehicleForQuickFix();
    Player::switchPlayer(Player::s_defaultPlayer);
    MenuManager::getInstance()->forceCloseTutorial();
    ScriptManager::getInstance()->missionStarted = 1;
    GS3DStuff::streamingInit();
}

class ActorAcquireTarget : public Command {
public:
    void setup();

private:
    unsigned char unknown10[4];
    const char* actorName;                  // +20
};

void ActorAcquireTarget::setup()
{
    Character* character = static_cast<Character*>(script->findObject(actorName));
    if (GameObjectManager::isCop(character) && WantedLevelManager::getInstance()->level > 0) {
        character->setTarget(Player::s_player);
        character->target = Player::s_player;
        return;
    }
    Character* target = character->getAttackableTarget();
    character->setTarget(target);
    character->target = target;
    if (!target)
        character->say(111, 0);
}

class ObjectToEscape : public Command {
public:
    void setup();

private:
    bool highlight;                         // +16
    unsigned char unknown11[3];
    int distance;                           // +20
    unsigned char unknown18[4];
    const char* objectName;                 // +28
};

void ObjectToEscape::setup()
{
    LevelObject* object = script->findObject(objectName);
    if (highlight && !object->isHiddenFromHud()) {
        if (LevelObject::s_type[object->typeIndex] == LevelObject::TypeCharacter) {
            object->showHighlight(2);
            if (LevelObject* vehicle = object->getCurrentVehicle()) {
                if (vehicle->isHighlightable())
                    vehicle->showHighlight(2);
            }
        } else {
            object->showHighlight(2);
        }
        CHudManager::displayOnMinimap(object, true, true);
    }
    StoryManager::getInstance()->addEscapeTarget(object, distance);
}

class CamDefault : public Command {
public:
    void skip();
};

void CamDefault::skip()
{
    CameraManager::getInstance()->shake = 0;
    LevelObject* vehicle = Player::s_player->getVehicle();
    if (vehicle && vehicle->isEnabled() && Player::s_player->isInAVehicle()) {
        if (GameObjectManager::isHelicopter(vehicle))
            CameraManager::getInstance()->enterMode(2, vehicle, 0, 0);
        else
            CameraManager::getInstance()->enterMode(1, vehicle, 0, 0);
        return;
    }
    CameraManager::getInstance()->enterMode(0, Player::s_player, 0, 0);
}

}
