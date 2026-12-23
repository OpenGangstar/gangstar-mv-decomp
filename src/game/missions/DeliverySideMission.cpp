// DeliverySideMission.cpp: Miami translation unit (retail file symbol index 6029).
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/missions/DeliverySideMission.cpp. See src/game/world/WCH-LICENSE.txt.
// Reconstructed from Miami retail assembly; partial Miami ABI views only,
// field names are provisional. The std::vector view only gives the
// three-pointer layout and the mangled name. The mission hooks are declared
// non-virtual and no virtual of LevelObject is defined here, so no vtable is
// emitted. Not matched yet: begin, the constructors, the destructors and the
// static initializer.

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

namespace std {
template<class T> class allocator;
template<class T, class A = allocator<T> > class vector {
    T* start;
    T* finish;
    T* endOfStorage;
};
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
    virtual void slot21(); virtual void slot22();
    virtual vector3d<float> getPosition() const;                // +92
};

class Checkpoint : public LevelObject {
};

class PhysicAttributes {
public:
    static unsigned short MATERIAL_TYPE_SIDEWALK;
};

class SideMission {
public:
    virtual void sideMissionKeyFunction();

    static void getRange(float& minDistance, float& maxDistance, int level, int range1,
        int range2, int range3, int range4);
    static Checkpoint* addCheckpoint(int metatype, vector3d<float> origin, float minDistance,
        float maxDistance, unsigned short zone, unsigned short& node);
    static int calculateTime(vector3d<float> from, vector3d<float> to, int speed, int level);
    static float calculateMoney(vector3d<float> from, vector3d<float> to, int rate, int level);
    static bool isInCheckpointsRange(vector3d<float> position,
        std::vector<Checkpoint*>& checkpoints);
    static void disableCheckpoints(std::vector<Checkpoint*>& checkpoints);
    static void removeCheckpoint(Checkpoint*& checkpoint);
    static bool isInCheckpointRange(vector3d<float> position, Checkpoint* checkpoint);

protected:
    int unknown4;
    int level;                      // +8
    unsigned char unknown12[0x20 - 0xc];
};

class DeliverySideMission : public SideMission {
public:
    void end();
    int getMoneyReward();
    int getGoalMessage();
    int getStartMessage();
    int getEndMessage();
    int getObj1Message();
    int getObj2Message();
    void clean();
    bool dropOff(vector3d<float> position, int);
    bool pickUp(vector3d<float> position, int& time, float& money, int dt);

private:
    std::vector<Checkpoint*> pickups; // +32
    Checkpoint* checkpoint;           // +44
};

void DeliverySideMission::end()
{
}

int DeliverySideMission::getMoneyReward()
{
    return 2000;
}

int DeliverySideMission::getGoalMessage()
{
    return 0x3135;
}

int DeliverySideMission::getStartMessage()
{
    return 0x3134;
}

int DeliverySideMission::getEndMessage()
{
    return 0x3138;
}

int DeliverySideMission::getObj1Message()
{
    return 0x3136;
}

int DeliverySideMission::getObj2Message()
{
    return 0x3137;
}

void DeliverySideMission::clean()
{
    disableCheckpoints(pickups);
    removeCheckpoint(checkpoint);
}

bool DeliverySideMission::dropOff(vector3d<float> position, int)
{
    if (!isInCheckpointRange(position, checkpoint))
        return false;
    removeCheckpoint(checkpoint);
    return true;
}

bool DeliverySideMission::pickUp(vector3d<float> position, int& time, float& money, int dt)
{
    if (!isInCheckpointsRange(position, pickups))
        return false;
    disableCheckpoints(pickups);
    float minDistance;
    float maxDistance;
    getRange(minDistance, maxDistance, level, 300, 400, 600, 700);
    unsigned short node;
    checkpoint = addCheckpoint(44, position, minDistance, maxDistance,
        PhysicAttributes::MATERIAL_TYPE_SIDEWALK, node);
    int travelTime = calculateTime(position, checkpoint->getPosition(), 65, level);
    float reward = calculateMoney(position, checkpoint->getPosition(), 50, level);
    time += travelTime;
    money += reward;
    return true;
}
