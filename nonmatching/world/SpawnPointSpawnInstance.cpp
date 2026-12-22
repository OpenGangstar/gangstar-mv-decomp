// Reconstructed from Miami retail assembly.
// Spawns one object for this spawn point: a random metatype of the point's
// type (sometimes a cop while the wanted level allows more), or a road block
// for type-16 points at wanted level 5. Vehicles get their scene node placed,
// a starting speed and a driver. Uncalled virtuals are placeholders.

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    T X, Y, Z;
};

class quaternion {
public:
    float X, Y, Z, W;
};
} // namespace core

namespace os {
class Randomizer {
public:
    static int rand();
};
} // namespace os
} // namespace glitch

class PhysicAttributes {
public:
    void Init(unsigned short group, unsigned short mask,
              const glitch::core::vector3d<float>& position);
};

class SceneNode {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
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
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void setRotation(const glitch::core::quaternion& rotation); // +156
    virtual void slot40();
    virtual void setPosition(const glitch::core::vector3d<float>& position); // +164
};

class Animator {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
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
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void slot41();
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void setEnabled(bool enabled); // +184
};

class LevelObject {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17(); // +68
    virtual void slot18();
    virtual void setType(int type); // +76
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual glitch::core::vector3d<float> getPosition() const; // +92
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void setPosition(const glitch::core::vector3d<float>& position); // +108
    virtual void slot28();
    virtual void setRotation(const glitch::core::quaternion& rotation); // +116
    int GetMetatype();

    char unknown4[12];
    Animator* animator;                 // +16
    char unknown20[4];
    PhysicAttributes* physicAttributes; // +24
    char* name;                         // +28
    char unknown32[592];
    SceneNode* sceneNode;               // +624
};

class Vehicle : public LevelObject {
public:
    void setSpeed();
};

class GameObjectManager {
public:
    static GameObjectManager* s_gom;
    static bool isVehicle(const LevelObject* object);
    void AddGameObjectOfType(int type);
    void spawnNPCInVehicle(Vehicle* vehicle, int metatype);
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();
    int unknown0;
    int level; // +4
};

struct SpawnConstants {
    int type;
};

extern unsigned char* s_spawnMetatypes[256];
extern unsigned char s_metatypesCount[256];
extern SpawnConstants* s_metatypesSpawnCst[256];

class SpawnPoint {
public:
    void spawn();
    int _getCopMetatype(int wantedLevel) const;
    void _initRoadBlock();
    static LevelObject* getSpawnObject(int metatype);
    static unsigned char s_spawnedCops;

    int unknown0;
    glitch::core::vector3d<float> position; // +4
    glitch::core::quaternion rotation;      // +16
    unsigned short collisionGroup;          // +32
    unsigned short collisionMask;           // +34
    char unknown36[8];
    unsigned char type; // +44
};

void SpawnPoint::spawn()
{
    GameObjectManager* gom = GameObjectManager::s_gom;
    int random = glitch::os::Randomizer::rand();
    int metatype = s_spawnMetatypes[type][random % s_metatypesCount[type]];
    int wantedLevel = WantedLevelManager::getInstance()->level;
    if (s_metatypesSpawnCst[type]->type == 16) {
        if (wantedLevel == 5) {
            _initRoadBlock();
            return;
        }
    }
    if (s_spawnedCops < wantedLevel && (random & 1)) {
        int cop = _getCopMetatype(wantedLevel);
        if (cop >= 0)
            metatype = cop;
    }
    LevelObject* object = getSpawnObject(metatype);
    if (!object)
        return;
    gom->AddGameObjectOfType(s_metatypesSpawnCst[type]->type);
    object->setType(s_metatypesSpawnCst[type]->type);
    object->slot17();
    glitch::core::quaternion objectRotation = rotation;
    object->setRotation(objectRotation);
    glitch::core::vector3d<float> objectPosition = position;
    object->setPosition(objectPosition);
    object->physicAttributes->Init(collisionGroup, collisionMask, object->getPosition());
    object->setPosition(objectPosition);
    if (GameObjectManager::isVehicle(object)) {
        object->sceneNode->setRotation(objectRotation);
        object->sceneNode->setPosition(object->getPosition());
        if (s_metatypesSpawnCst[type]->type != 17) {
            ((Vehicle*)object)->setSpeed();
            object->animator->setEnabled(true);
            GameObjectManager::s_gom->spawnNPCInVehicle((Vehicle*)object, -1);
        }
    }
    object->GetMetatype();
    delete[] object->name;
    object->name = 0;
}
