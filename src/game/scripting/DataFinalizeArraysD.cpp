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

struct ActorLeaveCover {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorLeaveCover::finalize()
{
    array8.release();
}

struct ActorSneakFrom {
    void finalize();

    unsigned char unknown0[12];
    ScriptArray<int> array12; // +12
};

void ActorSneakFrom::finalize()
{
    array12.release();
}

struct ActorCanFight {
    void finalize();

    unsigned char unknown0[12];
    ScriptArray<int> array12; // +12
};

void ActorCanFight::finalize()
{
    array12.release();
}

struct VehicleDestroy {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void VehicleDestroy::finalize()
{
    array8.release();
}

struct VehicleDriveTo {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
    unsigned char unknown16[4];
    ScriptArray<int> array20; // +20
};

void VehicleDriveTo::finalize()
{
    array8.release();
    array20.release();
}

struct VehicleSetSpeed {
    void finalize();

    unsigned char unknown0[12];
    ScriptArray<int> array12; // +12
};

void VehicleSetSpeed::finalize()
{
    array12.release();
}

struct VehicleChasePlayer {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
    ScriptArray<int> array16; // +16
};

void VehicleChasePlayer::finalize()
{
    array8.release();
    array16.release();
}

struct VehicleStartChase {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
    ScriptArray<int> array16; // +16
};

void VehicleStartChase::finalize()
{
    array8.release();
    array16.release();
}

struct VehicleStopChase {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void VehicleStopChase::finalize()
{
    array8.release();
}

struct VehicleSetLock {
    void finalize();

    unsigned char unknown0[12];
    ScriptArray<int> array12; // +12
};

void VehicleSetLock::finalize()
{
    array12.release();
}

struct VehicleBounce {
    void finalize();

    unsigned char unknown0[16];
    ScriptArray<int> array16; // +16
};

void VehicleBounce::finalize()
{
    array16.release();
}

struct CamSet {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
    ScriptArray<int> array16; // +16
};

void CamSet::finalize()
{
    array8.release();
    array16.release();
}

struct CineExplosion {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void CineExplosion::finalize()
{
    array8.release();
}

struct Dialog {
    void finalize();

    unsigned char unknown0[16];
    ScriptArray<int> array16; // +16
};

void Dialog::finalize()
{
    array16.release();
}

struct ItemPlace {
    void finalize();

    unsigned char unknown0[12];
    ScriptArray<int> array12; // +12
};

void ItemPlace::finalize()
{
    array12.release();
}

struct ObjectDisable {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ObjectDisable::finalize()
{
    array8.release();
}

struct ObjectEnable {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
    ScriptArray<int> array16; // +16
};

void ObjectEnable::finalize()
{
    array8.release();
    array16.release();
}

struct ObjectMoveTo {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
    ScriptArray<int> array16; // +16
};

void ObjectMoveTo::finalize()
{
    array8.release();
    array16.release();
}

struct ObjectRelease {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ObjectRelease::finalize()
{
    array8.release();
}

struct ObjectSetBehavior {
    void finalize();

    unsigned char unknown0[12];
    ScriptArray<int> array12; // +12
};

void ObjectSetBehavior::finalize()
{
    array12.release();
}

struct ObjectSetProperty {
    void finalize();

    unsigned char unknown0[12];
    ScriptArray<int> array12; // +12
};

void ObjectSetProperty::finalize()
{
    array12.release();
}

struct ObjectStop {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ObjectStop::finalize()
{
    array8.release();
}

struct ObjectSetRandomDestination {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ObjectSetRandomDestination::finalize()
{
    array8.release();
}

struct ObjectSetNearestWaterEdgeDestination {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ObjectSetNearestWaterEdgeDestination::finalize()
{
    array8.release();
}

struct ObjectToEscape {
    void finalize();

    unsigned char unknown0[16];
    ScriptArray<int> array16; // +16
};

void ObjectToEscape::finalize()
{
    array16.release();
}

struct ObjectToProtect {
    void finalize();

    unsigned char unknown0[12];
    ScriptArray<int> array12; // +12
};

void ObjectToProtect::finalize()
{
    array12.release();
}

struct ObjectEnableCollisions {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ObjectEnableCollisions::finalize()
{
    array8.release();
}

struct ObjectDisableCollisions {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ObjectDisableCollisions::finalize()
{
    array8.release();
}

struct ObjectApplyDamage {
    void finalize();

    unsigned char unknown0[16];
    ScriptArray<int> array16; // +16
};

void ObjectApplyDamage::finalize()
{
    array16.release();
}

struct ObjectSetPath {
    void finalize();

    unsigned char unknown0[12];
    ScriptArray<int> array12; // +12
    ScriptArray<int> array20; // +20
};

void ObjectSetPath::finalize()
{
    array12.release();
    array20.release();
}
}
