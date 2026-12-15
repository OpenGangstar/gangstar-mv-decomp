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

struct ActorShutdown {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorShutdown::finalize()
{
    array8.release();
}

struct ActorSpyTarget {
    void finalize();

    unsigned char unknown0[16];
    ScriptArray<int> array16; // +16
};

void ActorSpyTarget::finalize()
{
    array16.release();
}

struct ActorStayWithin {
    void finalize();

    unsigned char unknown0[16];
    ScriptArray<int> array16; // +16
};

void ActorStayWithin::finalize()
{
    array16.release();
}

struct ActorArrestTarget {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorArrestTarget::finalize()
{
    array8.release();
}

struct ActorUpdateVehicleInteraction {
    void finalize();

    unsigned char unknown0[12];
    ScriptArray<int> array12; // +12
    ScriptArray<int> array20; // +20
};

void ActorUpdateVehicleInteraction::finalize()
{
    array12.release();
    array20.release();
}

struct ActorWaitAndSet {
    void finalize();

    unsigned char unknown0[12];
    ScriptArray<int> array12; // +12
};

void ActorWaitAndSet::finalize()
{
    array12.release();
}

struct ActorWaitCurrentAnimAndSet {
    void finalize();

    unsigned char unknown0[16];
    ScriptArray<int> array16; // +16
};

void ActorWaitCurrentAnimAndSet::finalize()
{
    array16.release();
}

struct ActorWalkTo {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
    ScriptArray<int> array16; // +16
};

void ActorWalkTo::finalize()
{
    array8.release();
    array16.release();
}

struct ActorKnockOut {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorKnockOut::finalize()
{
    array8.release();
}

struct ActorDown {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorDown::finalize()
{
    array8.release();
}

struct ActorStunned {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorStunned::finalize()
{
    array8.release();
}

struct ActorSetTargetDestination {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorSetTargetDestination::finalize()
{
    array8.release();
}

struct ActorRaiseWeapon {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorRaiseWeapon::finalize()
{
    array8.release();
}

struct ActorLowerWeapon {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorLowerWeapon::finalize()
{
    array8.release();
}

struct ActorMeleeHit {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorMeleeHit::finalize()
{
    array8.release();
}

struct ActorMeleeKick {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorMeleeKick::finalize()
{
    array8.release();
}

struct ActorMeleeFlinch {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorMeleeFlinch::finalize()
{
    array8.release();
}

struct ActorMeleeAttack {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorMeleeAttack::finalize()
{
    array8.release();
}

struct ActorShoot {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorShoot::finalize()
{
    array8.release();
}

struct ActorStopShooting {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorStopShooting::finalize()
{
    array8.release();
}

struct ActorStartBurst {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorStartBurst::finalize()
{
    array8.release();
}

struct ActorReload {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorReload::finalize()
{
    array8.release();
}

struct ActorReloadWeapon {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorReloadWeapon::finalize()
{
    array8.release();
}

struct ActorEquipWeapon {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorEquipWeapon::finalize()
{
    array8.release();
}

struct ActorEquipMeleeWeapon {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorEquipMeleeWeapon::finalize()
{
    array8.release();
}

struct ActorUnequipWeapon {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorUnequipWeapon::finalize()
{
    array8.release();
}

struct ActorAcquireTarget {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorAcquireTarget::finalize()
{
    array8.release();
}

struct ActorReposition {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorReposition::finalize()
{
    array8.release();
}

struct ActorCombat {
    void finalize();

    unsigned char unknown0[8];
    ScriptArray<int> array8; // +8
};

void ActorCombat::finalize()
{
    array8.release();
}

struct ActorRun {
    void finalize();

    unsigned char unknown0[12];
    ScriptArray<int> array12; // +12
};

void ActorRun::finalize()
{
    array12.release();
}
}
