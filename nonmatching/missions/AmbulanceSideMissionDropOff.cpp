// AmbulanceSideMission::dropOff (nonmatching).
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
public:
    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int index) { return start[index]; }

private:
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

    static bool isInCheckpointRange(vector3d<float> position, Checkpoint* checkpoint);
    static bool isInCheckpointsRange(vector3d<float> position,
        std::vector<Checkpoint*>& checkpoints);
    static void disableCheckpoints(std::vector<Checkpoint*>& checkpoints);

protected:
    unsigned char unknown4[0x20 - 0x4];
};

class AmbulanceSideMission : public SideMission {
public:
    bool dropOff(vector3d<float> position, int dt);

private:
    Checkpoint* patient;            // +32
    std::vector<Checkpoint*> hospitals; // +36
    int timer;                      // +48
    bool started;                   // +52
    bool inHospitalZone;            // +53
};

bool AmbulanceSideMission::dropOff(vector3d<float> position, int dt)
{
    if (!inHospitalZone) {
        for (unsigned int i = 0; i < hospitals.size(); i++) {
            if (hospitals[i] && isInCheckpointRange(position, hospitals[i]))
                inHospitalZone = true;
        }
        if (!inHospitalZone)
            return false;
    }
    if (!Player::s_player->getVehicle()->passengerAboard) {
        ScriptManager::getInstance()->getScript(79, (Script::eType)0)->run();
        Player::s_player->getVehicle()->immobilize();
        timer = 600;
        if (isInCheckpointsRange(position, hospitals))
            disableCheckpoints(hospitals);
        return false;
    }
    timer -= dt;
    if (timer <= 300) {
        if (started) {
            started = false;
            ScriptManager::getInstance()->getScript(78, (Script::eType)0)->run();
            return false;
        }
        if (timer <= 0) {
            inHospitalZone = false;
            Player::s_player->getVehicle()->mobilize();
            return true;
        }
    }
    return false;
}
