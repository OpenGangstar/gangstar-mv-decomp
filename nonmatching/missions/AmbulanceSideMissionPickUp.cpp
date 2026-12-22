// AmbulanceSideMission::pickUp (nonmatching).
// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only; field names are provisional. The std::vector
// view only gives the three-pointer layout and the mangled name. LevelObject's
// slots before getPosition are placeholders and none of its virtuals is
// defined here, so no vtable is emitted.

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

class Vehicle {
public:
    void mobilize();
    void immobilize();

    unsigned char unknown0[0x3fb];
    bool passengerAboard;           // +1019
};

class Player {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void slot3(); virtual void slot4(); virtual void slot5();
    virtual void slot6(); virtual void slot7(); virtual void slot8();
    virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14();
    virtual void slot15(); virtual void slot16();
    virtual Vehicle* getVehicle();                              // +68

    static Player* s_player;
};

class Script {
public:
    enum eType {};
    void run();
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    Script* getScript(int id, Script::eType type) const;
};

class GS3DStuff {
public:
    static void forceDespawn(LevelObject* object);
};

class Checkpoint;

class SideMission {
public:
    virtual void sideMissionKeyFunction();

    static int calculateTime(vector3d<float> from, vector3d<float> to, int speed, int level);
    static float calculateMoney(vector3d<float> from, vector3d<float> to, int rate, int level);
    static bool isInCheckpointRange(vector3d<float> position, Checkpoint* checkpoint);
    static void removeCheckpoint(Checkpoint*& checkpoint);
    static LevelObject* enableCheckpoints(std::vector<Checkpoint*>& checkpoints,
        vector3d<float> position);

protected:
    int unknown4;
    int level;                      // +8
    unsigned char unknown12[0x18 - 0xc];
    LevelObject* npc;               // +24
    unsigned char unknown28[0x20 - 0x1c];
};

class AmbulanceSideMission : public SideMission {
public:
    bool pickUp(vector3d<float> position, int& time, float& money, int dt);

private:
    Checkpoint* patient;            // +32
    std::vector<Checkpoint*> hospitals; // +36
    int timer;                      // +48
    bool started;                   // +52
};

bool AmbulanceSideMission::pickUp(vector3d<float> position, int& time, float& money, int dt)
{
    started = true;
    if (patient && !isInCheckpointRange(position, patient)) {
        if (patient && timer <= 0)
            return false;
    }
    bool delivered = false;
    if (Player::s_player->getVehicle()->passengerAboard) {
        timer -= dt;
        if (timer <= 0) {
            ScriptManager::getInstance()->getScript(78, (Script::eType)0)->run();
            Player::s_player->getVehicle()->mobilize();
            GS3DStuff::forceDespawn(npc);
            delivered = true;
        }
    } else {
        ScriptManager::getInstance()->getScript(79, (Script::eType)0)->run();
        Player::s_player->getVehicle()->immobilize();
        timer = 300;
        removeCheckpoint(patient);
        LevelObject* hospital = enableCheckpoints(hospitals, position);
        int travelTime = calculateTime(position, hospital->getPosition(), 80, level);
        float reward = calculateMoney(position, hospital->getPosition(), 75, level);
        time += travelTime;
        money += reward;
    }
    return delivered;
}
