// DeliverySideMission.cpp: Miami translation unit (retail file symbol index 6029).
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/missions/DeliverySideMission.cpp. See src/game/world/WCH-LICENSE.txt.
// Reconstructed from Miami retail assembly; partial Miami ABI views only,
// field names are provisional. The checkpoint vector follows the STLport
// layout: an allocator proxy holds the end-of-storage pointer, and deallocation
// goes through the out-of-line std::allocator member. Retail side-mission
// destructors are not virtual. The virtual order is read from retail
// _ZTV11SideMission (all pure) and _ZTV19DeliverySideMission; begin is the key
// function, so this file emits the vtable.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d() {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    T X, Y, Z;
};
}
}

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

namespace std {

template<class T> class allocator {
public:
    void deallocate(T* pointer, unsigned int count);
};

namespace priv {

template<class T, class Alloc> struct _STLP_alloc_proxy : public Alloc {
    T _M_data;
};

} // namespace priv

template<class T, class Alloc = allocator<T> > class vector {
public:
    vector() : _M_start(0), _M_finish(0) { _M_end_of_storage._M_data = 0; }
    ~vector()
    {
        if (_M_start)
            _M_end_of_storage.deallocate(_M_start, _M_end_of_storage._M_data - _M_start);
    }
    void clear()
    {
        if (_M_start != _M_finish)
            _M_finish = _M_start;
    }

    T* _M_start;
    T* _M_finish;
    priv::_STLP_alloc_proxy<T*, Alloc> _M_end_of_storage;
};

} // namespace std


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
    SideMission()
        : unknown4(0), level(0), unknown12(0), timer(0.0f), unknown20(0), npc(0), active(false)
    {
    }
    virtual void begin(vector3d<float> origin, int newLevel, int& time, float& money) = 0;
    virtual bool pickUp(vector3d<float> position, int& time, float& money, int elapsed) = 0;
    virtual bool dropOff(vector3d<float> position, int elapsed) = 0;
    virtual void end() = 0;
    virtual void clean() = 0;
    virtual int getMoneyReward() = 0;
    virtual int getGoalMessage() = 0;
    virtual int getStartMessage() = 0;
    virtual int getEndMessage() = 0;
    virtual int getObj1Message() = 0;
    virtual int getObj2Message() = 0;
    void init();
    static void getCheckpoints(int type, std::vector<Checkpoint*>& checkpoints);
    static Checkpoint* enableCheckpoints(std::vector<Checkpoint*>& checkpoints, vector3d<float> position);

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
    int unknown12;
    float timer;                    // +16
    int unknown20;
    LevelObject* npc;               // +24
    bool active;                    // +28
};

class DeliverySideMission : public SideMission {
public:
    DeliverySideMission();
    ~DeliverySideMission();
    virtual void begin(vector3d<float> origin, int newLevel, int& time, float& money);
    virtual bool pickUp(vector3d<float> position, int& time, float& money, int elapsed);
    virtual bool dropOff(vector3d<float> position, int elapsed);
    virtual void end();
    virtual void clean();
    virtual int getMoneyReward();
    virtual int getGoalMessage();
    virtual int getStartMessage();
    virtual int getEndMessage();
    virtual int getObj1Message();
    virtual int getObj2Message();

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

void DeliverySideMission::begin(vector3d<float> position, int startLevel, int& time, float& money)
{
    level = startLevel;
    Checkpoint* pickup = enableCheckpoints(pickups, position);
    const int pickupTime = calculateTime(position, pickup->getPosition(), level == 1 ? 150 : 65, level);
    const float pickupMoney = calculateMoney(position, pickup->getPosition(), 50, level);
    time += pickupTime;
    money = pickupMoney;
}

DeliverySideMission::~DeliverySideMission()
{
    pickups.clear();
}

DeliverySideMission::DeliverySideMission()
{
    init();
    getCheckpoints(43, pickups);
    checkpoint = 0;
    active = false;
}
