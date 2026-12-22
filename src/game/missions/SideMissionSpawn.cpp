// SideMission::addNPC and SideMission::addCheckpoint.
// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only; field names are provisional. LevelObject's
// virtual slots before setPosition and onSpawn are placeholders and none of
// its virtuals is defined here, so no vtable is emitted.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d() {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    T X, Y, Z;
};
}
}

using glitch::core::vector3d;

class LevelObject {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void slot3(); virtual void slot4(); virtual void slot5();
    virtual void slot6(); virtual void slot7(); virtual void slot8();
    virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14();
    virtual void slot15(); virtual void slot16(); virtual void slot17();
    virtual void slot18(); virtual void slot19(); virtual void slot20();
    virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25(); virtual void slot26();
    virtual void setPosition(const vector3d<float>& position);  // +108
    virtual void slot28(); virtual void slot29(); virtual void slot30();
    virtual void slot31(); virtual void slot32(); virtual void slot33();
    virtual void slot34(); virtual void slot35(); virtual void slot36();
    virtual void slot37(); virtual void slot38(); virtual void slot39();
    virtual void slot40(); virtual void slot41();
    virtual void onSpawn();                                     // +168

    unsigned short flags;           // +4
};

class NPC : public LevelObject {
};

class GameObjectManager {
public:
    LevelObject* CreateGameObjectFromMetatype(int metatype);
    NPC* spawnNPC(int type, int model, vector3d<float> position, unsigned short zone,
        unsigned short node);
    static GameObjectManager* s_gom;
};

class PhysicAttributes {
public:
    static vector3d<float> GetRandomDestination(unsigned short zone, unsigned short& node,
        const vector3d<float>& origin, float minDistance, float maxDistance);
};

class CHudManager {
public:
    static void displayOnMinimap(LevelObject* object, bool show, bool blink);
};

class Checkpoint;

class SideMission {
public:
    void addNPC(int type, int model, vector3d<float> position, unsigned short zone,
        unsigned short node);
    static LevelObject* addCheckpoint(int metatype, vector3d<float> origin, float minDistance,
        float maxDistance, unsigned short zone, unsigned short& node);

private:
    unsigned char unknown0[0x18];
    NPC* npc;                       // +24
};

void SideMission::addNPC(int type, int model, vector3d<float> position, unsigned short zone,
    unsigned short node)
{
    npc = GameObjectManager::s_gom->spawnNPC(type, model, position, zone, node);
    npc->flags &= ~0x80;
}

LevelObject* SideMission::addCheckpoint(int metatype, vector3d<float> origin, float minDistance,
    float maxDistance, unsigned short zone, unsigned short& node)
{
    vector3d<float> position = PhysicAttributes::GetRandomDestination(zone, node, origin,
        minDistance, maxDistance);
    LevelObject* checkpoint = GameObjectManager::s_gom->CreateGameObjectFromMetatype(metatype);
    checkpoint->setPosition(position);
    checkpoint->onSpawn();
    CHudManager::displayOnMinimap(checkpoint, true, true);
    return checkpoint;
}
