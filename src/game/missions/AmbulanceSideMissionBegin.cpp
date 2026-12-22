// AmbulanceSideMission::begin.
// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only; field names are provisional. The virtual slots
// before the named ones are placeholders, and an undefined virtual comes first
// in each class, so no vtable is emitted.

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
    virtual void slot21(); virtual void slot22();
    virtual vector3d<float> getPosition() const;                // +92
};

class Character : public LevelObject {
public:
    virtual void slot24(); virtual void slot25(); virtual void slot26();
    virtual void slot27(); virtual void slot28(); virtual void slot29();
    virtual void slot30(); virtual void slot31(); virtual void slot32();
    virtual void slot33(); virtual void slot34(); virtual void slot35();
    virtual void slot36(); virtual void slot37(); virtual void slot38();
    virtual void slot39(); virtual void slot40();
    virtual void makeInvulnerable();                            // +164
    virtual void slot42(); virtual void slot43(); virtual void slot44();
    virtual void slot45(); virtual void slot46(); virtual void slot47();
    virtual void slot48(); virtual void slot49(); virtual void slot50();
    virtual void slot51(); virtual void slot52(); virtual void slot53();
    virtual void slot54(); virtual void slot55(); virtual void slot56();
    virtual void slot57(); virtual void slot58(); virtual void slot59();
    virtual void slot60(); virtual void slot61(); virtual void slot62();
    virtual void slot63(); virtual void slot64(); virtual void slot65();
    virtual void slot66(); virtual void slot67(); virtual void slot68();
    virtual void slot69(); virtual void slot70(); virtual void slot71();
    virtual void slot72(); virtual void slot73(); virtual void slot74();
    virtual void slot75(); virtual void slot76(); virtual void slot77();
    virtual void slot78(); virtual void slot79(); virtual void slot80();
    virtual void slot81(); virtual void slot82(); virtual void slot83();
    virtual void slot84(); virtual void slot85(); virtual void slot86();
    virtual void slot87(); virtual void slot88(); virtual void slot89();
    virtual void slot90(); virtual void slot91(); virtual void slot92();
    virtual void slot93(); virtual void slot94(); virtual void slot95();
    virtual void slot96(); virtual void slot97();
    virtual void setAnimation(int animation, float speed, int start, int blend,
        int priority, int flags);                               // +392

    void shutDown(bool shut);
};

class NPC : public Character {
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
    void addNPC(int type, int model, vector3d<float> position, unsigned short zone,
        unsigned short node);
    static LevelObject* addCheckpoint(int metatype, vector3d<float> origin, float minDistance,
        float maxDistance, unsigned short zone, unsigned short& node);
    static int calculateTime(vector3d<float> from, vector3d<float> to, int speed, int level);
    static float calculateMoney(vector3d<float> from, vector3d<float> to, int rate, int level);

protected:
    int unknown4;
    int level;                      // +8
    unsigned char unknown12[0x18 - 0xc];
    NPC* npc;                       // +24
    bool active;                    // +28
    LevelObject* checkpoint;        // +32
};

class AmbulanceSideMission : public SideMission {
public:
    void begin(vector3d<float> origin, int newLevel, int& time, float& money);
};

void AmbulanceSideMission::begin(vector3d<float> origin, int newLevel, int& time, float& money)
{
    level = newLevel;
    float minDistance;
    float maxDistance;
    getRange(minDistance, maxDistance, newLevel, 300, 400, 600, 700);
    unsigned short node;
    checkpoint = addCheckpoint(47, origin, minDistance, maxDistance,
        PhysicAttributes::MATERIAL_TYPE_SIDEWALK, node);
    addNPC(-1, -1, checkpoint->getPosition(), PhysicAttributes::MATERIAL_TYPE_SIDEWALK, node);
    npc->makeInvulnerable();
    npc->shutDown(true);
    npc->setAnimation(73, 1.0f, 0, 6, 125, 0);
    int travelTime = calculateTime(origin, checkpoint->getPosition(), level == 1 ? 150 : 80,
        level);
    float reward = calculateMoney(origin, checkpoint->getPosition(), 75, level);
    time += travelTime;
    money = reward;
}
