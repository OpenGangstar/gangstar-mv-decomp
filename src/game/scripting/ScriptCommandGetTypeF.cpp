// Reconstructed from Miami retail assembly.
// ScriptCommand<T>::getType accessors; the command type is stored at +12.
// Partial ABI view: only the explicitly instantiated getType bodies are
// emitted.
namespace Data {
struct ActorWalkTo;
struct ActorWaitCurrentAnimAndSet;
struct ActorWaitAndSet;
struct ActorUpdateVehicleInteraction;
struct ActorArrestTarget;
struct ActorStayWithin;
struct ActorSpyTarget;
struct ActorShutdown;
struct ActorSetWeapon;
struct ActorSetMood;
struct ActorSetAnim2;
struct ActorSetAnim;
struct ActorRunTo;
struct ActorFollowTarget;
struct ActorFollowPath;
struct ActorFollow;
struct ActorCopStop;
struct ActorBumpManeuver;
struct ActorCutoffManeuver;
struct ActorPitManeuver;
struct ActorStopForObject;
struct ActorCorrectCrash;
struct ActorApproachIntersection;
struct ActorDriveWell;
struct ActorAllowCatchup;
struct ActorSteerTowardDeepWater;
struct ActorSail;
struct ActorDriveTo;
struct ActorDriveRecklessly;
struct ActorDriveBad;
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

template int ScriptCommand<Data::ActorWalkTo>::getType() const;
template int ScriptCommand<Data::ActorWaitCurrentAnimAndSet>::getType() const;
template int ScriptCommand<Data::ActorWaitAndSet>::getType() const;
template int ScriptCommand<Data::ActorUpdateVehicleInteraction>::getType() const;
template int ScriptCommand<Data::ActorArrestTarget>::getType() const;
template int ScriptCommand<Data::ActorStayWithin>::getType() const;
template int ScriptCommand<Data::ActorSpyTarget>::getType() const;
template int ScriptCommand<Data::ActorShutdown>::getType() const;
template int ScriptCommand<Data::ActorSetWeapon>::getType() const;
template int ScriptCommand<Data::ActorSetMood>::getType() const;
template int ScriptCommand<Data::ActorSetAnim2>::getType() const;
template int ScriptCommand<Data::ActorSetAnim>::getType() const;
template int ScriptCommand<Data::ActorRunTo>::getType() const;
template int ScriptCommand<Data::ActorFollowTarget>::getType() const;
template int ScriptCommand<Data::ActorFollowPath>::getType() const;
template int ScriptCommand<Data::ActorFollow>::getType() const;
template int ScriptCommand<Data::ActorCopStop>::getType() const;
template int ScriptCommand<Data::ActorBumpManeuver>::getType() const;
template int ScriptCommand<Data::ActorCutoffManeuver>::getType() const;
template int ScriptCommand<Data::ActorPitManeuver>::getType() const;
template int ScriptCommand<Data::ActorStopForObject>::getType() const;
template int ScriptCommand<Data::ActorCorrectCrash>::getType() const;
template int ScriptCommand<Data::ActorApproachIntersection>::getType() const;
template int ScriptCommand<Data::ActorDriveWell>::getType() const;
template int ScriptCommand<Data::ActorAllowCatchup>::getType() const;
template int ScriptCommand<Data::ActorSteerTowardDeepWater>::getType() const;
template int ScriptCommand<Data::ActorSail>::getType() const;
template int ScriptCommand<Data::ActorDriveTo>::getType() const;
template int ScriptCommand<Data::ActorDriveRecklessly>::getType() const;
template int ScriptCommand<Data::ActorDriveBad>::getType() const;
