// Reconstructed from Miami retail assembly.
// ScriptCommand<T>::readData forwards to the command's data record, which is
// stored at +8. Only the explicitly instantiated readData bodies are emitted.
class IStreamBase;

namespace Data {
struct ActorTakeCover {
    void read(IStreamBase* stream);
};
struct ActorLeaveCover {
    void read(IStreamBase* stream);
};
struct ActorSneakFrom {
    void read(IStreamBase* stream);
};
struct ActorCanFight {
    void read(IStreamBase* stream);
};
struct VehicleDestroy {
    void read(IStreamBase* stream);
};
struct VehicleDriveTo {
    void read(IStreamBase* stream);
};
struct VehicleSetSpeed {
    void read(IStreamBase* stream);
};
struct VehicleChasePlayer {
    void read(IStreamBase* stream);
};
struct VehicleStartChase {
    void read(IStreamBase* stream);
};
struct VehicleStopChase {
    void read(IStreamBase* stream);
};
struct VehicleSetLock {
    void read(IStreamBase* stream);
};
struct VehicleBounce {
    void read(IStreamBase* stream);
};
struct CamSet {
    void read(IStreamBase* stream);
};
struct CineExplosion {
    void read(IStreamBase* stream);
};
struct Dialog {
    void read(IStreamBase* stream);
};
struct ItemPlace {
    void read(IStreamBase* stream);
};
struct ObjectDisable {
    void read(IStreamBase* stream);
};
struct ObjectEnable {
    void read(IStreamBase* stream);
};
struct ObjectMoveTo {
    void read(IStreamBase* stream);
};
struct ObjectRelease {
    void read(IStreamBase* stream);
};
struct ObjectSetBehavior {
    void read(IStreamBase* stream);
};
struct ObjectSetProperty {
    void read(IStreamBase* stream);
};
struct ObjectStop {
    void read(IStreamBase* stream);
};
struct ObjectSetRandomDestination {
    void read(IStreamBase* stream);
};
struct ObjectSetNearestWaterEdgeDestination {
    void read(IStreamBase* stream);
};
struct ObjectToEscape {
    void read(IStreamBase* stream);
};
struct ObjectToProtect {
    void read(IStreamBase* stream);
};
struct ObjectEnableCollisions {
    void read(IStreamBase* stream);
};
struct ObjectDisableCollisions {
    void read(IStreamBase* stream);
};
struct CineFadeOut {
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

template void ScriptCommand<Data::ActorTakeCover>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorLeaveCover>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorSneakFrom>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorCanFight>::readData(IStreamBase*);
template void ScriptCommand<Data::VehicleDestroy>::readData(IStreamBase*);
template void ScriptCommand<Data::VehicleDriveTo>::readData(IStreamBase*);
template void ScriptCommand<Data::VehicleSetSpeed>::readData(IStreamBase*);
template void ScriptCommand<Data::VehicleChasePlayer>::readData(IStreamBase*);
template void ScriptCommand<Data::VehicleStartChase>::readData(IStreamBase*);
template void ScriptCommand<Data::VehicleStopChase>::readData(IStreamBase*);
template void ScriptCommand<Data::VehicleSetLock>::readData(IStreamBase*);
template void ScriptCommand<Data::VehicleBounce>::readData(IStreamBase*);
template void ScriptCommand<Data::CamSet>::readData(IStreamBase*);
template void ScriptCommand<Data::CineExplosion>::readData(IStreamBase*);
template void ScriptCommand<Data::Dialog>::readData(IStreamBase*);
template void ScriptCommand<Data::ItemPlace>::readData(IStreamBase*);
template void ScriptCommand<Data::ObjectDisable>::readData(IStreamBase*);
template void ScriptCommand<Data::ObjectEnable>::readData(IStreamBase*);
template void ScriptCommand<Data::ObjectMoveTo>::readData(IStreamBase*);
template void ScriptCommand<Data::ObjectRelease>::readData(IStreamBase*);
template void ScriptCommand<Data::ObjectSetBehavior>::readData(IStreamBase*);
template void ScriptCommand<Data::ObjectSetProperty>::readData(IStreamBase*);
template void ScriptCommand<Data::ObjectStop>::readData(IStreamBase*);
template void ScriptCommand<Data::ObjectSetRandomDestination>::readData(IStreamBase*);
template void ScriptCommand<Data::ObjectSetNearestWaterEdgeDestination>::readData(IStreamBase*);
template void ScriptCommand<Data::ObjectToEscape>::readData(IStreamBase*);
template void ScriptCommand<Data::ObjectToProtect>::readData(IStreamBase*);
template void ScriptCommand<Data::ObjectEnableCollisions>::readData(IStreamBase*);
template void ScriptCommand<Data::ObjectDisableCollisions>::readData(IStreamBase*);
template void ScriptCommand<Data::CineFadeOut>::readData(IStreamBase*);
