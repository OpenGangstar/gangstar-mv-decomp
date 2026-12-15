// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/missions/SideMission.cpp:108. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI views only. Miami stores checkpoints in a std::vector,
// adds a cleared byte at +28 in init(), and its isInCheckpointsRange has no
// WCH counterpart (reconstructed from Miami retail assembly at 0x2e40b4).

namespace std {
template<class T> class allocator {};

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

namespace glitch { namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
};
} }

class Checkpoint;
class LevelObject;
class Script;

struct CheckpointDispatch {
    void* unknown0[43];
    void (*disable)(Checkpoint*); // +172
};

class Checkpoint {
public:
    const CheckpointDispatch* dispatch;
};

class CHudManager {
public:
    static void displayOnMinimap(LevelObject* object, bool shown, bool);
};

namespace Player { enum eContext { AnyContext = -1 }; }

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void freezeRunningScripts(const Script* except, Player::eContext context, int id);
};

class SideMission {
public:
    static void getRange(float& minimum, float& maximum, int level,
                         int baseMin, int baseMax, int finalMin, int finalMax);
    static void disableCheckpoints(std::vector<Checkpoint*>& checkpoints);
    static bool isInCheckpointRange(glitch::core::vector3d<float> position, Checkpoint* checkpoint);
    static bool isInCheckpointsRange(glitch::core::vector3d<float> position,
                                     std::vector<Checkpoint*>& checkpoints);
    void init();
    bool finished();
    void updateTimer(int elapsed);
    void start();
    void stop(bool);

private:
    const void* vtable;
    int activeState; // +4
    int difficulty;  // +8
    int timer;       // +12
    float reward;    // +16
    int stopReason;  // +20
    void* passenger; // +24
    bool unknown28;  // +28
};

void SideMission::getRange(float& minimum, float& maximum, int level,
                           int baseMin, int baseMax, int finalMin, int finalMax)
{
    minimum = (baseMin + level * ((finalMin - baseMin) / 10)) * 100;
    maximum = (baseMax + level * ((finalMax - baseMax) / 10)) * 100;
}

void SideMission::init()
{
    activeState = 0;
    difficulty = 1;
    timer = -9999;
    reward = 0.0f;
    stopReason = 0;
    passenger = 0;
    unknown28 = false;
}

bool SideMission::finished()
{
    return stopReason == 1 || stopReason == 2;
}

void SideMission::updateTimer(int elapsed)
{
    if (timer != -9999) {
        timer -= elapsed;
        if (timer <= 0) {
            stopReason = 2;
            stop(true);
        }
    }
}

void SideMission::start()
{
    stopReason = 0;
    activeState = 1;
    ScriptManager::getInstance()->freezeRunningScripts(0, Player::AnyContext, -1);
}

void SideMission::disableCheckpoints(std::vector<Checkpoint*>& checkpoints)
{
    for (int i = 0; static_cast<unsigned int>(i) < checkpoints.size(); ++i) {
        if (checkpoints[i]) {
            CHudManager::displayOnMinimap(reinterpret_cast<LevelObject*>(checkpoints[i]), false, true);
            checkpoints[i]->dispatch->disable(checkpoints[i]);
        }
    }
}

bool SideMission::isInCheckpointsRange(glitch::core::vector3d<float> position,
                                       std::vector<Checkpoint*>& checkpoints)
{
    for (int i = 0; static_cast<unsigned int>(i) < checkpoints.size(); ++i) {
        if (isInCheckpointRange(position, checkpoints[i]))
            return true;
    }
    return false;
}
