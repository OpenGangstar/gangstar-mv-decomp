// Reconstructed from Miami retail assembly.
// Data::*::finalize releases each owned array (count, data pointer pair):
// when present, delete[] data, then clear the pointer and the count. Offsets are observed
// per record in Miami; the element types are not established.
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

struct ActorAttack {
    void finalize();

    unsigned char unknown0[12];
    ScriptArray<int> array12; // +12
    ScriptArray<int> array20; // +20
};

void ActorAttack::finalize()
{
    array12.release();
    array20.release();
}

struct ActorDie {
    void finalize();

    unsigned char unknown0[12];
    ScriptArray<int> array12; // +12
};

void ActorDie::finalize()
{
    array12.release();
}

struct ActorGoTo {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorGoTo::finalize()
{
    array8.release();
}

struct ActorStartHurdle {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorStartHurdle::finalize()
{
    array8.release();
}

struct ActorUpdateHurdle {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorUpdateHurdle::finalize()
{
    array8.release();
}

struct ActorStartClimb {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorStartClimb::finalize()
{
    array8.release();
}

struct ActorExitClimb {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorExitClimb::finalize()
{
    array8.release();
}

struct ActorDrive {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorDrive::finalize()
{
    array8.release();
}

struct ActorGetIn {
    void finalize();

    unsigned char unknown0[12];
    ScriptArray<int> array12; // +12
    ScriptArray<int> array20; // +20
};

void ActorGetIn::finalize()
{
    array12.release();
    array20.release();
}

struct ActorGetOut {
    void finalize();

    unsigned char unknown0[12];
    ScriptArray<int> array12; // +12
};

void ActorGetOut::finalize()
{
    array12.release();
}

struct ActorDriveRecklessly {
    void finalize();

    unsigned char unknown0[12];
    ScriptArray<int> array12; // +12
};

void ActorDriveRecklessly::finalize()
{
    array12.release();
}

struct ActorDriveTo {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
    ScriptArray<int> array16; // +16
};

void ActorDriveTo::finalize()
{
    array8.release();
    array16.release();
}

struct ActorSail {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorSail::finalize()
{
    array8.release();
}

struct ActorSteerTowardDeepWater {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorSteerTowardDeepWater::finalize()
{
    array8.release();
}

struct ActorAllowCatchup {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorAllowCatchup::finalize()
{
    array8.release();
}

struct ActorApproachIntersection {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorApproachIntersection::finalize()
{
    array8.release();
}

struct ActorCorrectCrash {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorCorrectCrash::finalize()
{
    array8.release();
}

struct ActorStopForObject {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorStopForObject::finalize()
{
    array8.release();
}

struct ActorPitManeuver {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorPitManeuver::finalize()
{
    array8.release();
}

struct ActorCutoffManeuver {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorCutoffManeuver::finalize()
{
    array8.release();
}

struct ActorBumpManeuver {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorBumpManeuver::finalize()
{
    array8.release();
}

struct ActorCopStop {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorCopStop::finalize()
{
    array8.release();
}

struct ActorFollow {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
    ScriptArray<int> array16; // +16
};

void ActorFollow::finalize()
{
    array8.release();
    array16.release();
}

struct ActorFollowPath {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorFollowPath::finalize()
{
    array8.release();
}

struct ActorFollowTarget {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorFollowTarget::finalize()
{
    array8.release();
}

struct ActorRunTo {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
    ScriptArray<int> array16; // +16
};

void ActorRunTo::finalize()
{
    array8.release();
    array16.release();
}

struct ActorSetAnim {
    void finalize();

    unsigned char unknown0[20];
    ScriptArray<int> array20; // +20
};

void ActorSetAnim::finalize()
{
    array20.release();
}

struct ActorSetAnim2 {
    void finalize();

    unsigned char unknown0[16];
    ScriptArray<int> array16; // +16
};

void ActorSetAnim2::finalize()
{
    array16.release();
}

struct ActorSetMood {
    void finalize();

    unsigned char unknown0[12];
    ScriptArray<int> array12; // +12
};

void ActorSetMood::finalize()
{
    array12.release();
}

struct ActorSetWeapon {
    void finalize();

    unsigned char unknown0[12];
    ScriptArray<int> array12; // +12
};

void ActorSetWeapon::finalize()
{
    array12.release();
}
}
