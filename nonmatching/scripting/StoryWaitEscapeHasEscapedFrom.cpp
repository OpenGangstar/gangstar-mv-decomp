// Reconstructed from Miami retail assembly.
// Script commands: CineFadeOut::update, StoryWaitCheckpointVehicle::update
// and StoryWaitEscape::hasEscapedFrom.

extern "C" int strcmp(const char*, const char*);
extern "C" unsigned int strlen(const char*);

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
};
}
}

typedef glitch::core::vector3d<float> vector3df;

class Checkpoint;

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
    virtual vector3df getPosition() const;              // +92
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
    virtual bool isDestroyed() const;                   // +136

    unsigned char unknown004[28 - 4];
    const char* name;                       // +28
    unsigned char unknown020[0x385 - 32];
    bool sunk;                              // +0x385
};

class Character : public LevelObject {
public:
    bool isInAVehicle() const;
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
};

class GameObjectManager {
public:
    static bool isVehicle(const LevelObject* object);
};

class CControlManager {
public:
    void lock();
    void unlock();
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown00000[0x179e4];
    CControlManager* controlManager;        // +0x179e4
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    void show();
};

class StateMachine {
public:
    static bool s_isInMainMenu;
};

class Mission {
public:
    int getLastObjectiveText() const;
};

class StoryManager {
public:
    static StoryManager* getInstance();
    void missionSkipFadeOut();
    void missionObjective(int text, bool show);

    void* unknown00;
    Mission* mission;                       // +4
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    static int s_fadeTime;
    static int s_fadeIntensity;
    bool isInCinematic() const;

    void* unknown00;
    int objectiveText;                      // +4
};

class Script {
public:
    unsigned char unknown00[20];
    LevelObject* target;                    // +20
};

namespace ScriptCommands {

bool UpdateCheckpoint(Checkpoint* checkpoint, bool reached);

class Command {
protected:
    void* vtable;
    Script* script;                         // +4
    unsigned char unknown08[8];
};

class CineFadeOut : public Command {
public:
    void init();
    bool update(int dt);

private:
    int duration;                           // +16
};

bool CineFadeOut::update(int dt)
{
    if (duration <= 0) {
        init();
        return true;
    }
    {
        if (ScriptManager::s_fadeIntensity == -999) {
            Application::GetInstance()->controlManager->lock();
            ScriptManager::s_fadeIntensity = 0;
            ScriptManager::s_fadeTime = duration;
            return false;
        }
        if (ScriptManager::s_fadeTime > 0) {
            Application::GetInstance()->controlManager->lock();
            ScriptManager::s_fadeTime -= dt;
            ScriptManager::s_fadeIntensity = (ScriptManager::s_fadeTime - ScriptManager::s_fadeTime * 256) / duration + 255;
            return false;
        }
        if (!ScriptManager::getInstance()->isInCinematic() && !StateMachine::s_isInMainMenu) {
            Application::GetInstance()->controlManager->unlock();
            CHudManager::s_hudManager->show();
        }
        ScriptManager::s_fadeIntensity = 255;
        ScriptManager::s_fadeTime = -999;
        StoryManager::getInstance()->missionSkipFadeOut();
        return true;
    }
}

class StoryWaitCheckpointVehicle : public Command {
public:
    bool update(int dt);

private:
    unsigned char unknown10[8];
    int leaveVehicleText;                   // +24
    int enterVehicleText;                   // +28
    unsigned char unknown20[4];
    const char* vehicleName;                // +36
    int objectiveText;                      // +40
};

bool StoryWaitCheckpointVehicle::update(int dt)
{
    Checkpoint* checkpoint = reinterpret_cast<Checkpoint*>(script->target);
    unsigned int length = strlen(vehicleName);
    LevelObject* vehicle = Player::s_player->getVehicle();
    bool rightVehicle;
    if (!vehicle)
        rightVehicle = false;
    else if (length <= 1)
        rightVehicle = true;
    else if (!vehicle->name)
        rightVehicle = false;
    else
        rightVehicle = strcmp(vehicle->name, vehicleName) == 0;

    if (UpdateCheckpoint(checkpoint, false)) {
        if (rightVehicle) {
            UpdateCheckpoint(checkpoint, true);
            return true;
        }
        if (ScriptManager::getInstance()->objectiveText != objectiveText) {
            StoryManager::getInstance()->missionObjective(objectiveText, false);
            ScriptManager::getInstance()->objectiveText = objectiveText;
        }
        return false;
    }
    if (vehicle) {
        if (ScriptManager::getInstance()->objectiveText != -1) {
            ScriptManager::getInstance()->objectiveText = -1;
            StoryManager::getInstance()->missionObjective(leaveVehicleText, false);
        }
        return false;
    }
    if (ScriptManager::getInstance()->objectiveText == -1) {
        ScriptManager* manager = ScriptManager::getInstance();
        manager->objectiveText = StoryManager::getInstance()->mission->getLastObjectiveText();
        StoryManager::getInstance()->missionObjective(enterVehicleText, false);
        return false;
    }
    if (ScriptManager::getInstance()->objectiveText == objectiveText)
        ScriptManager::getInstance()->objectiveText = -1;
    return false;
}

class StoryWaitEscape : public Command {
public:
    bool hasEscapedFrom(const LevelObject& object, int distance) const;
};

bool StoryWaitEscape::hasEscapedFrom(const LevelObject& object, int distance) const
{
    Player* player = Player::s_player;
    vector3df position = player->isInAVehicle() ? player->getVehicle()->getPosition()
                                                : player->getPosition();
    vector3df target = object.getPosition();
    float dx = position.X - target.X;
    float dy = position.Y - target.Y;
    float dz = position.Z - target.Z;
    if (GameObjectManager::isVehicle(&object)) {
        if (object.sunk)
            return true;
    } else if (object.isDestroyed()) {
        return true;
    }
    return (float)(distance * distance) < dx * dx + dy * dy + dz * dz;
}

}
