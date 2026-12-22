// Reconstructed from Miami retail assembly.
// Script commands: VehicleDriveTo::setup, CineFadeIn::update,
// CamDefault::setup and ActorGoTo::setup.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X, Y, Z;
};
}
}

typedef glitch::core::vector3d<float> vector3df;

class Behavior;

class AIController {
public:
    void setBehavior(const Behavior* behavior);
};

class BehaviorManager {
public:
    static const Behavior* NOPATH;
};

class LevelObject {
public:
    static signed char s_type[];

    enum Type {
        TypeTrain = 14
    };

    virtual void levelSlot0();
    virtual void levelSlot1();
    virtual void levelSlot2();
    virtual void levelSlot3();
    virtual void levelSlot4();
    virtual void levelSlot5();
    virtual void levelSlot6();
    virtual void setPath(LevelObject* path);            // +28
    virtual LevelObject* getAttachment();               // +32
    virtual void levelSlot9();
    virtual void levelSlot10();
    virtual void levelSlot11();
    virtual void levelSlot12();
    virtual void levelSlot13();
    virtual void setBehavior(int behavior, bool on);    // +56
    virtual void levelSlot15();
    virtual void levelSlot16();
    virtual void levelSlot17();
    virtual void levelSlot18();
    virtual void levelSlot19();
    virtual void levelSlot20();
    virtual void levelSlot21();
    virtual void levelSlot22();
    virtual vector3df getPosition() const;              // +92
    virtual LevelObject* getSeat();                     // +96
    virtual void levelSlot25();
    virtual void levelSlot26();
    virtual void levelSlot27();
    virtual void levelSlot28();
    virtual void attachTo(LevelObject* seat);           // +116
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
    virtual void stopMoving();                          // +164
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
    virtual void levelSlot77();
    virtual void levelSlot78();
    virtual void levelSlot79();
    virtual void levelSlot80();
    virtual void levelSlot81();
    virtual void levelSlot82();
    virtual void levelSlot83();
    virtual void levelSlot84();
    virtual void levelSlot85();
    virtual void levelSlot86();
    virtual void levelSlot87();
    virtual void levelSlot88();
    virtual void levelSlot89();
    virtual void levelSlot90();
    virtual AIController* getAIController();            // +364

    bool isEnabled() const;

    unsigned char unknown004[36 - 4];
    unsigned char typeIndex;                // +36
};

class Character : public LevelObject {
public:
    void checkDestination();
    void turnToward(const vector3df& target, bool instant);
    bool hasReachedDestination() const;
    bool isProgressingTowardDestination();
    bool isCurrentPlayer() const;
    void setMoveAnimation(float speed, bool loop);
    bool isInAVehicle() const;

    unsigned char unknown025[0x520 - 37];
    vector3df destination;                  // +0x520
    unsigned char unknown52c[0x584 - 0x52c];
    unsigned int stateFlags;                // +0x584
    unsigned char unknown588[0x666 - 0x588];
    bool running;                           // +0x666
};

class Vehicle : public LevelObject {
public:
    unsigned char unknown025[0x280 - 37];
    Character* driver;                      // +0x280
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
    static GameObjectManager* s_gom;
    static bool isHelicopter(LevelObject* object);
    Character* spawnNPCInVehicle(Vehicle* vehicle, int seat);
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

class StoryManager {
public:
    static StoryManager* getInstance();
    void missionResumeFadeOut();
};

class CameraManager {
public:
    static CameraManager* getInstance();
    void enterMode(int mode, LevelObject* target, float blend, int flags);

    unsigned char unknown00[32];
    int shake;                              // +32
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    static bool debugOn;
    static int s_fadeTime;
    static int s_fadeIntensity;
    bool isInCinematic() const;
};

class Script {
public:
    LevelObject* findObject(const char* name) const;

    unsigned char unknown00[20];
    LevelObject* target;                    // +20
};

// Debug drawing is compiled out of the retail build.
static inline void debugDrawPath(const vector3df&, const vector3df&, const vector3df&)
{
}

namespace ScriptCommands {

class Command {
protected:
    void* vtable;
    Script* script;                         // +4
    unsigned char unknown08[8];
};

class VehicleDriveTo : public Command {
public:
    void setup();

private:
    unsigned char unknown10[4];
    const char* pathName;                   // +20
    unsigned char unknown18[8];
    const char* vehicleName;                // +32
};

void VehicleDriveTo::setup()
{
    Vehicle* vehicle = static_cast<Vehicle*>(script->findObject(vehicleName));
    script->target = vehicle;
    LevelObject* path = script->findObject(pathName);
    Character* driver = vehicle->driver;
    if (!driver) {
        driver = GameObjectManager::s_gom->spawnNPCInVehicle(vehicle, -1);
        driver->getAIController()->setBehavior(BehaviorManager::NOPATH);
    }
    if (ScriptManager::debugOn) {
        vector3df start = path->getPosition();
        vector3df middle = path->getPosition();
        vector3df end = path->getPosition();
        debugDrawPath(start, middle, end);
    }
    driver->setPath(path);
    driver->stateFlags &= ~0x600000u;
    driver->stateFlags |= 0x800000u;
}

class CineFadeIn : public Command {
public:
    void init();
    bool update(int dt);

private:
    int duration;                           // +16
};

bool CineFadeIn::update(int dt)
{
    if (duration > 0) {
    if (ScriptManager::s_fadeTime == -999) {
        Application::GetInstance()->controlManager->lock();
        ScriptManager::s_fadeIntensity = 255;
        ScriptManager::s_fadeTime = duration;
        return false;
    }
    if (ScriptManager::s_fadeTime > 0) {
        Application::GetInstance()->controlManager->lock();
        ScriptManager::s_fadeTime -= dt;
        ScriptManager::s_fadeIntensity = ScriptManager::s_fadeTime * 255 / duration;
        return false;
    }
    if (!ScriptManager::getInstance()->isInCinematic())
        Application::GetInstance()->controlManager->unlock();
    ScriptManager::s_fadeTime = -999;
    ScriptManager::s_fadeIntensity = -999;
    StoryManager::getInstance()->missionResumeFadeOut();
    return true;
    }
    init();
    return true;
}

class CamDefault : public Command {
public:
    void setup();

private:
    int duration;                           // +16
};

void CamDefault::setup()
{
    CameraManager::getInstance()->shake = 0;
    LevelObject* vehicle = Player::s_player->getVehicle();
    if (vehicle && vehicle->isEnabled() && Player::s_player->isInAVehicle()) {
        if (GameObjectManager::isHelicopter(vehicle))
            CameraManager::getInstance()->enterMode(2, vehicle, 0.1f, 0);
        else
            CameraManager::getInstance()->enterMode(1, vehicle, 0.1f, 0);
        return;
    }
    CameraManager::getInstance()->enterMode(0, Player::s_player, duration / 1000.0f, 0);
}

class ActorGoTo : public Command {
public:
    void setup();

private:
    unsigned char unknown10[4];
    const char* actorName;                  // +20
};

void ActorGoTo::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    actor->checkDestination();
    if (!(actor->stateFlags & 0x400) || !actor->getCurrentVehicle()) {
    if (!ScriptManager::getInstance()->isInCinematic()) {
        if (!actor->isProgressingTowardDestination())
            actor->setBehavior(112, false);
        if (actor->isCurrentPlayer() && actor->running)
            actor->setMoveAnimation(1.0f, true);
    }
    actor->turnToward(actor->destination, false);
    if (!actor->hasReachedDestination())
        return;
    actor->stopMoving();
    if (actor->getAttachment() &&
        LevelObject::s_type[actor->getAttachment()->typeIndex] == LevelObject::TypeTrain)
        actor->attachTo(actor->getAttachment()->getSeat());
    }
}

}
