// Reconstructed from Miami retail assembly.
// ScriptCommand<T>::readData forwards to the command's data record, which is
// stored at +8. Only the explicitly instantiated readData bodies are emitted.
class IStreamBase;

namespace Data {
struct ActorGetOut {
    void read(IStreamBase* stream);
};
struct ActorDriveRecklessly {
    void read(IStreamBase* stream);
};
struct ActorDriveTo {
    void read(IStreamBase* stream);
};
struct ActorSail {
    void read(IStreamBase* stream);
};
struct ActorSteerTowardDeepWater {
    void read(IStreamBase* stream);
};
struct ActorAllowCatchup {
    void read(IStreamBase* stream);
};
struct ActorApproachIntersection {
    void read(IStreamBase* stream);
};
struct ActorCorrectCrash {
    void read(IStreamBase* stream);
};
struct ActorStopForObject {
    void read(IStreamBase* stream);
};
struct ActorPitManeuver {
    void read(IStreamBase* stream);
};
struct ActorCutoffManeuver {
    void read(IStreamBase* stream);
};
struct ActorBumpManeuver {
    void read(IStreamBase* stream);
};
struct ActorCopStop {
    void read(IStreamBase* stream);
};
struct ActorFollow {
    void read(IStreamBase* stream);
};
struct ActorFollowPath {
    void read(IStreamBase* stream);
};
struct ActorFollowTarget {
    void read(IStreamBase* stream);
};
struct ActorRunTo {
    void read(IStreamBase* stream);
};
struct ActorSetAnim {
    void read(IStreamBase* stream);
};
struct ActorSetAnim2 {
    void read(IStreamBase* stream);
};
struct ActorSetMood {
    void read(IStreamBase* stream);
};
struct ActorSetWeapon {
    void read(IStreamBase* stream);
};
struct ActorShutdown {
    void read(IStreamBase* stream);
};
struct ActorSpyTarget {
    void read(IStreamBase* stream);
};
struct ActorStayWithin {
    void read(IStreamBase* stream);
};
struct ActorArrestTarget {
    void read(IStreamBase* stream);
};
struct ActorUpdateVehicleInteraction {
    void read(IStreamBase* stream);
};
struct ActorWaitAndSet {
    void read(IStreamBase* stream);
};
struct ActorWaitCurrentAnimAndSet {
    void read(IStreamBase* stream);
};
struct ActorWalkTo {
    void read(IStreamBase* stream);
};
struct ActorKnockOut {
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

template void ScriptCommand<Data::ActorGetOut>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorDriveRecklessly>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorDriveTo>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorSail>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorSteerTowardDeepWater>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorAllowCatchup>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorApproachIntersection>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorCorrectCrash>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorStopForObject>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorPitManeuver>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorCutoffManeuver>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorBumpManeuver>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorCopStop>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorFollow>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorFollowPath>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorFollowTarget>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorRunTo>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorSetAnim>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorSetAnim2>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorSetMood>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorSetWeapon>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorShutdown>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorSpyTarget>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorStayWithin>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorArrestTarget>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorUpdateVehicleInteraction>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorWaitAndSet>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorWaitCurrentAnimAndSet>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorWalkTo>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorKnockOut>::readData(IStreamBase*);
