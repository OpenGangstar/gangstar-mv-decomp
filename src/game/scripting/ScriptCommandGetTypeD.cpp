// Reconstructed from Miami retail assembly.
// ScriptCommand<T>::getType accessors; the command type is stored at +12.
// Partial ABI view: only the explicitly instantiated getType bodies are
// emitted.
namespace Data {
struct MissionStop;
struct MissionStart;
struct FactionStatus;
struct ItemRemoveAll;
struct ItemPlace;
struct HudHighlight;
struct GameSave;
struct Dialog;
struct CineExplosion;
struct CineFadeOut;
struct CineFadeIn;
struct CineStop;
struct CineStart;
struct ControlsSetLock;
struct CamToggleSniperScope;
struct CamSet;
struct CamDefault;
struct VehicleBounce;
struct VehicleSetLock;
struct VehicleStopChase;
struct VehicleStartChase;
struct VehicleChasePlayer;
struct VehicleSetSpeed;
struct VehicleDriveTo;
struct VehicleDestroy;
struct ActorCanFight;
struct ActorSneakFrom;
struct ActorLeaveCover;
struct ActorTakeCover;
struct ActorWaitStop;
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

template int ScriptCommand<Data::MissionStop>::getType() const;
template int ScriptCommand<Data::MissionStart>::getType() const;
template int ScriptCommand<Data::FactionStatus>::getType() const;
template int ScriptCommand<Data::ItemRemoveAll>::getType() const;
template int ScriptCommand<Data::ItemPlace>::getType() const;
template int ScriptCommand<Data::HudHighlight>::getType() const;
template int ScriptCommand<Data::GameSave>::getType() const;
template int ScriptCommand<Data::Dialog>::getType() const;
template int ScriptCommand<Data::CineExplosion>::getType() const;
template int ScriptCommand<Data::CineFadeOut>::getType() const;
template int ScriptCommand<Data::CineFadeIn>::getType() const;
template int ScriptCommand<Data::CineStop>::getType() const;
template int ScriptCommand<Data::CineStart>::getType() const;
template int ScriptCommand<Data::ControlsSetLock>::getType() const;
template int ScriptCommand<Data::CamToggleSniperScope>::getType() const;
template int ScriptCommand<Data::CamSet>::getType() const;
template int ScriptCommand<Data::CamDefault>::getType() const;
template int ScriptCommand<Data::VehicleBounce>::getType() const;
template int ScriptCommand<Data::VehicleSetLock>::getType() const;
template int ScriptCommand<Data::VehicleStopChase>::getType() const;
template int ScriptCommand<Data::VehicleStartChase>::getType() const;
template int ScriptCommand<Data::VehicleChasePlayer>::getType() const;
template int ScriptCommand<Data::VehicleSetSpeed>::getType() const;
template int ScriptCommand<Data::VehicleDriveTo>::getType() const;
template int ScriptCommand<Data::VehicleDestroy>::getType() const;
template int ScriptCommand<Data::ActorCanFight>::getType() const;
template int ScriptCommand<Data::ActorSneakFrom>::getType() const;
template int ScriptCommand<Data::ActorLeaveCover>::getType() const;
template int ScriptCommand<Data::ActorTakeCover>::getType() const;
template int ScriptCommand<Data::ActorWaitStop>::getType() const;
