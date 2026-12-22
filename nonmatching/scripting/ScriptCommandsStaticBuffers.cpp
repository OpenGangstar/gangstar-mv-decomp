// Reconstructed from Miami retail assembly.
// Script commands with function-local statics in the translation unit's
// .bss block: RaceStart::update and ObjectSetNearestWaterEdgeDestination::setup.

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d<T> operator-(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z);
    }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }

    T X, Y, Z;
};
}
}

typedef glitch::core::vector3d<float> vector3df;

// Header statics that retail places at the start of this block.
namespace glitch {
namespace ps {
static float vHalf[3] __attribute__((used));
}
}

namespace gameloft {
namespace ai {
static int civ_vehicle[2] __attribute__((used));
static int cop_vehicle[2] __attribute__((used));
static int scripted_vehicle[2] __attribute__((used));
}
}

extern "C" int sprintf(char* buffer, const char* format, ...);

class Path;

class Race {
public:
    void setPlayerPath(const Path* path);
    void go();
};

class StoryManager {
public:
    static StoryManager* getInstance();
    static int s_raceTimer;
    static int s_raceTimeSeconds;

    void* unknown00[2];
    Race* race;                             // +8
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int sound, const vector3df* position, bool loop, int channel);
};

class MenuManager {
public:
    enum eText { };
    static MenuManager* getInstance();
    void setText(eText text, int stringId, int* parameter);
    void setText(eText text, const char* string, int* parameter);
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool areBlockingCommandsSkipped() const;
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    void show();
    void activateScreen();
    void deactivateScreen();
};

class LevelObject {
public:
    static signed char s_type[];

    virtual void slot00();
    virtual void slot01();
    virtual void slot02();
    virtual void slot03();
    virtual void slot04();
    virtual void slot05();
    virtual void slot06();
    virtual void slot07();
    virtual void slot08();
    virtual void slot09();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual vector3df getPosition() const;  // +92

    unsigned char unknown004[32];
    unsigned char type;                     // +36
};

class Character : public LevelObject {
public:
    bool isInAVehicle() const;
    void setDestination(const vector3df& destination, int speed);
};

class PlayerInterface {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void leaveVehicle();            // +32
};

class Player : public PlayerInterface, public Character {
public:
    static Player* s_player;
};

class PhysicAttributes {
public:
    static int MATERIAL_TYPE_ROAD;
    static int MATERIAL_TYPE_SIDEWALK;
    static int MATERIAL_TYPE_PARK;
    static int MATERIAL_TYPE_BUILDING_BASE;
    static int MATERIAL_TYPE_INTERSECTION;

    static vector3df GetRandomDestination(unsigned short material, unsigned short& found,
                                          const vector3df& position, float minDistance, float maxDistance);
};

class Script {
public:
    LevelObject* findObject(const char* name) const;

    unsigned char unknown00[20];
    Path* path;                             // +20
};

namespace ScriptCommands {

class Command {
protected:
    void* vtable;
    Script* script;                         // +4
    unsigned char unknown08[8];
};

class RaceStart : public Command {
public:
    int update(int elapsed);
};

int RaceStart::update(int elapsed)
{
    SoundManager* sound = SoundManager::getInstance();
    MenuManager* menu = MenuManager::getInstance();
    if (ScriptManager::getInstance()->areBlockingCommandsSkipped() || StoryManager::s_raceTimer <= 0) {
        sound->fireAndForget(104, 0, false, 0);
        Race* race = StoryManager::getInstance()->race;
        race->setPlayerPath(script->path);
        race->go();
        menu->setText((MenuManager::eText)13, 12603, 0);
        CHudManager* hud = CHudManager::s_hudManager;
        hud->show();
        StoryManager::s_raceTimer = 2000;
        hud->activateScreen();
        return 1;
    }

    if (Player::s_player->isInAVehicle())
        Player::s_player->leaveVehicle();

    StoryManager::s_raceTimer -= elapsed;
    if (StoryManager::s_raceTimer < 0)
        StoryManager::s_raceTimer = 0;
    int seconds = (StoryManager::s_raceTimer + 1000) / 1000;
    if (StoryManager::s_raceTimeSeconds != seconds) {
        static char buffer[12];
        StoryManager::s_raceTimeSeconds = seconds;
        sprintf(buffer, "%d", seconds);
        menu->setText((MenuManager::eText)13, buffer, 0);
        sound->fireAndForget(102, 0, false, 0);
    }
    CHudManager::s_hudManager->deactivateScreen();
    return 0;
}

class ObjectSetNearestWaterEdgeDestination : public Command {
public:
    void setup();

private:
    unsigned char unknown10[4];
    const char* objectName;                 // +20
};

void ObjectSetNearestWaterEdgeDestination::setup()
{
    LevelObject* object = script->findObject(objectName);
    if (LevelObject::s_type[object->type] != 8)
        return;

    static int materials[5] = {
        PhysicAttributes::MATERIAL_TYPE_ROAD,
        PhysicAttributes::MATERIAL_TYPE_SIDEWALK,
        PhysicAttributes::MATERIAL_TYPE_PARK,
        PhysicAttributes::MATERIAL_TYPE_BUILDING_BASE,
        PhysicAttributes::MATERIAL_TYPE_INTERSECTION,
    };

    vector3df best;
    float bestDistance = -1.0f;
    for (int i = 0; i < 5; i++) {
        unsigned short found;
        vector3df destination =
            PhysicAttributes::GetRandomDestination(materials[i], found, object->getPosition(), 0.0f, 0.0f);
        float distance = (destination - object->getPosition()).getLengthSQ();
        if (bestDistance == -1.0f || bestDistance > distance) {
            best = destination;
            bestDistance = distance;
        }
    }
    static_cast<Character*>(object)->setDestination(best, 100);
}


}
