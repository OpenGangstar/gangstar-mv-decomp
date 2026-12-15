// Reconstructed from Miami retail assembly.
// Data::*::finalize releases each owned array (count, data pointer pair):
// when present, delete[] data, then clear the pointer and the count. Offsets
// are observed per record in Miami; the element types are not established.
template <class T>
struct ScriptArray {
    int count;
    T* data;

    void release()
    {
        if (data) {
            delete[] data;
            data = 0;
            count = 0;
        }
    }
};

namespace Data {

struct ObjectPlaySFX {
    void finalize();

    unsigned char unknown0[12];
    ScriptArray<int> array12; // +12
};

void ObjectPlaySFX::finalize()
{
    array12.release();
}

struct ObjectPlayVFX {
    void finalize();

    unsigned char unknown0[12];
    ScriptArray<int> array12; // +12
};

void ObjectPlayVFX::finalize()
{
    array12.release();
}

struct PlayerSwitch {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void PlayerSwitch::finalize()
{
    array8.release();
}

struct PlayerWaitForTargetInSniperSight {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void PlayerWaitForTargetInSniperSight::finalize()
{
    array8.release();
}

struct PropAttach {
    void finalize();

    unsigned char unknown0[12];
    ScriptArray<int> array12; // +12
};

void PropAttach::finalize()
{
    array12.release();
}

struct ScriptAssign {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
    ScriptArray<int> array16; // +16
};

void ScriptAssign::finalize()
{
    array8.release();
    array16.release();
}

struct StoryWaitBeaten {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
    ScriptArray<int> array16; // +16
    ScriptArray<int> array24; // +24
    ScriptArray<int> array32; // +32
    ScriptArray<int> array40; // +40
};

void StoryWaitBeaten::finalize()
{
    array8.release();
    array16.release();
    array24.release();
    array32.release();
    array40.release();
}

struct StoryWaitCheckpoint {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void StoryWaitCheckpoint::finalize()
{
    array8.release();
}

struct StoryWaitCheckpointVehicle {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
    unsigned char unknown16[8];
    ScriptArray<int> array24; // +24
};

void StoryWaitCheckpointVehicle::finalize()
{
    array8.release();
    array24.release();
}

struct StoryWaitKilled {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
    ScriptArray<int> array16; // +16
    ScriptArray<int> array24; // +24
    ScriptArray<int> array32; // +32
    ScriptArray<int> array40; // +40
};

void StoryWaitKilled::finalize()
{
    array8.release();
    array16.release();
    array24.release();
    array32.release();
    array40.release();
}

struct StoryWaitPhoto {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void StoryWaitPhoto::finalize()
{
    array8.release();
}

struct StoryWaitStolen {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void StoryWaitStolen::finalize()
{
    array8.release();
}

struct SystemPreventSpawnInFrontOfVehicle {
    void finalize();

    unsigned char unknown0[12];
    ScriptArray<int> array12; // +12
};

void SystemPreventSpawnInFrontOfVehicle::finalize()
{
    array12.release();
}

struct SystemDebug {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void SystemDebug::finalize()
{
    array8.release();
}

struct RaceStart {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void RaceStart::finalize()
{
    array8.release();
}

struct RaceAddRival {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
    ScriptArray<int> array16; // +16
};

void RaceAddRival::finalize()
{
    array8.release();
    array16.release();
}
}
