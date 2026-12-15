// Reconstructed from Miami retail assembly.
// ScriptCommand<T>::readData forwards to the command's data record, which is
// stored at +8. Only the explicitly instantiated readData bodies are emitted.
class IStreamBase;

namespace Data {
struct ActorDown {
    void read(IStreamBase* stream);
};
struct ActorStunned {
    void read(IStreamBase* stream);
};
struct ActorSetTargetDestination {
    void read(IStreamBase* stream);
};
struct ActorRaiseWeapon {
    void read(IStreamBase* stream);
};
struct ActorLowerWeapon {
    void read(IStreamBase* stream);
};
struct ActorMeleeHit {
    void read(IStreamBase* stream);
};
struct ActorMeleeKick {
    void read(IStreamBase* stream);
};
struct ActorMeleeFlinch {
    void read(IStreamBase* stream);
};
struct ActorMeleeAttack {
    void read(IStreamBase* stream);
};
struct ActorShoot {
    void read(IStreamBase* stream);
};
struct ActorStopShooting {
    void read(IStreamBase* stream);
};
struct ActorStartBurst {
    void read(IStreamBase* stream);
};
struct ActorReload {
    void read(IStreamBase* stream);
};
struct ActorReloadWeapon {
    void read(IStreamBase* stream);
};
struct ActorEquipWeapon {
    void read(IStreamBase* stream);
};
struct ActorEquipMeleeWeapon {
    void read(IStreamBase* stream);
};
struct ActorUnequipWeapon {
    void read(IStreamBase* stream);
};
struct ActorAcquireTarget {
    void read(IStreamBase* stream);
};
struct ActorReposition {
    void read(IStreamBase* stream);
};
struct ActorCombat {
    void read(IStreamBase* stream);
};
struct ActorRun {
    void read(IStreamBase* stream);
};
struct ActorWalk {
    void read(IStreamBase* stream);
};
struct ActorStop {
    void read(IStreamBase* stream);
};
struct ActorMove {
    void read(IStreamBase* stream);
};
struct ActorFaceTarget {
    void read(IStreamBase* stream);
};
struct ActorSearchForWanted {
    void read(IStreamBase* stream);
};
struct ActorGuard {
    void read(IStreamBase* stream);
};
struct ActorWaitGetIn {
    void read(IStreamBase* stream);
};
struct ActorWaitGetOut {
    void read(IStreamBase* stream);
};
struct ActorWaitStop {
    void read(IStreamBase* stream);
};
}

template <class T>
class ScriptCommand {
public:
    void readData(IStreamBase* stream);

private:
    unsigned char unknown0[8];
    T data; // +8
};

template <class T>
void ScriptCommand<T>::readData(IStreamBase* stream)
{
    data.read(stream);
}

template void ScriptCommand<Data::ActorDown>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorStunned>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorSetTargetDestination>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorRaiseWeapon>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorLowerWeapon>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorMeleeHit>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorMeleeKick>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorMeleeFlinch>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorMeleeAttack>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorShoot>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorStopShooting>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorStartBurst>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorReload>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorReloadWeapon>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorEquipWeapon>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorEquipMeleeWeapon>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorUnequipWeapon>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorAcquireTarget>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorReposition>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorCombat>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorRun>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorWalk>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorStop>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorMove>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorFaceTarget>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorSearchForWanted>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorGuard>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorWaitGetIn>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorWaitGetOut>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorWaitStop>::readData(IStreamBase*);
