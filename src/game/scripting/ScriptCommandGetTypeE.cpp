// Reconstructed from Miami retail assembly.
// ScriptCommand<T>::getType accessors; the command type is stored at +12.
// Partial ABI view: only the explicitly instantiated getType bodies are
// emitted.
namespace Data {
struct ActorWaitGetOut;
struct ActorWaitGetIn;
struct ActorGuard;
struct ActorSearchForWanted;
struct ActorFaceTarget;
struct ActorMove;
struct ActorStop;
struct ActorWalk;
struct ActorRun;
struct ActorCombat;
struct ActorReposition;
struct ActorAcquireTarget;
struct ActorUnequipWeapon;
struct ActorEquipMeleeWeapon;
struct ActorEquipWeapon;
struct ActorReloadWeapon;
struct ActorReload;
struct ActorStartBurst;
struct ActorStopShooting;
struct ActorShoot;
struct ActorMeleeAttack;
struct ActorMeleeFlinch;
struct ActorMeleeKick;
struct ActorMeleeHit;
struct ActorLowerWeapon;
struct ActorRaiseWeapon;
struct ActorSetTargetDestination;
struct ActorStunned;
struct ActorDown;
struct ActorKnockOut;
}

template <class T>
class ScriptCommand {
public:
    int getType() const;

private:
    unsigned char unknown0[12];
    int type; // +12
};

template <class T>
int ScriptCommand<T>::getType() const
{
    return type;
}

template int ScriptCommand<Data::ActorWaitGetOut>::getType() const;
template int ScriptCommand<Data::ActorWaitGetIn>::getType() const;
template int ScriptCommand<Data::ActorGuard>::getType() const;
template int ScriptCommand<Data::ActorSearchForWanted>::getType() const;
template int ScriptCommand<Data::ActorFaceTarget>::getType() const;
template int ScriptCommand<Data::ActorMove>::getType() const;
template int ScriptCommand<Data::ActorStop>::getType() const;
template int ScriptCommand<Data::ActorWalk>::getType() const;
template int ScriptCommand<Data::ActorRun>::getType() const;
template int ScriptCommand<Data::ActorCombat>::getType() const;
template int ScriptCommand<Data::ActorReposition>::getType() const;
template int ScriptCommand<Data::ActorAcquireTarget>::getType() const;
template int ScriptCommand<Data::ActorUnequipWeapon>::getType() const;
template int ScriptCommand<Data::ActorEquipMeleeWeapon>::getType() const;
template int ScriptCommand<Data::ActorEquipWeapon>::getType() const;
template int ScriptCommand<Data::ActorReloadWeapon>::getType() const;
template int ScriptCommand<Data::ActorReload>::getType() const;
template int ScriptCommand<Data::ActorStartBurst>::getType() const;
template int ScriptCommand<Data::ActorStopShooting>::getType() const;
template int ScriptCommand<Data::ActorShoot>::getType() const;
template int ScriptCommand<Data::ActorMeleeAttack>::getType() const;
template int ScriptCommand<Data::ActorMeleeFlinch>::getType() const;
template int ScriptCommand<Data::ActorMeleeKick>::getType() const;
template int ScriptCommand<Data::ActorMeleeHit>::getType() const;
template int ScriptCommand<Data::ActorLowerWeapon>::getType() const;
template int ScriptCommand<Data::ActorRaiseWeapon>::getType() const;
template int ScriptCommand<Data::ActorSetTargetDestination>::getType() const;
template int ScriptCommand<Data::ActorStunned>::getType() const;
template int ScriptCommand<Data::ActorDown>::getType() const;
template int ScriptCommand<Data::ActorKnockOut>::getType() const;
