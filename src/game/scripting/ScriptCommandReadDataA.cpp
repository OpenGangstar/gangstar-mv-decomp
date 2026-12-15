// Reconstructed from Miami retail assembly.
// ScriptCommand<T>::readData forwards to the command's data record, which is
// stored at +8. Only the explicitly instantiated readData bodies are emitted.
class IStreamBase;

namespace Data {
struct RaceStart {
    void read(IStreamBase* stream);
};
struct RaceAddRival {
    void read(IStreamBase* stream);
};
struct CamDefault {
    void read(IStreamBase* stream);
};
struct CineFadeIn {
    void read(IStreamBase* stream);
};
struct SystemPlaySfx {
    void read(IStreamBase* stream);
};
struct SystemStopSfx {
    void read(IStreamBase* stream);
};
struct SystemRandom {
    void read(IStreamBase* stream);
};
struct SystemRepeatRandom {
    void read(IStreamBase* stream);
};
struct TimeSet {
    void read(IStreamBase* stream);
};
struct TutorialPop {
    void read(IStreamBase* stream);
};
struct TutorialShow {
    void read(IStreamBase* stream);
};
struct VarSet {
    void read(IStreamBase* stream);
};
struct VarWait {
    void read(IStreamBase* stream);
};
struct CamToggleSniperScope {
    void read(IStreamBase* stream);
};
struct ControlsSetLock {
    void read(IStreamBase* stream);
};
struct CineStart {
    void read(IStreamBase* stream);
};
struct FactionStatus {
    void read(IStreamBase* stream);
};
struct StoryWaitWantedLevel {
    void read(IStreamBase* stream);
};
struct StoryLockWantedLevel {
    void read(IStreamBase* stream);
};
struct SystemSpawnEnable {
    void read(IStreamBase* stream);
};
struct SystemWaitForStreaming {
    void read(IStreamBase* stream);
};
struct ActorAttack {
    void read(IStreamBase* stream);
};
struct ActorDie {
    void read(IStreamBase* stream);
};
struct ActorGoTo {
    void read(IStreamBase* stream);
};
struct ActorStartHurdle {
    void read(IStreamBase* stream);
};
struct ActorUpdateHurdle {
    void read(IStreamBase* stream);
};
struct ActorStartClimb {
    void read(IStreamBase* stream);
};
struct ActorExitClimb {
    void read(IStreamBase* stream);
};
struct ActorDrive {
    void read(IStreamBase* stream);
};
struct ActorGetIn {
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

template void ScriptCommand<Data::RaceStart>::readData(IStreamBase*);
template void ScriptCommand<Data::RaceAddRival>::readData(IStreamBase*);
template void ScriptCommand<Data::CamDefault>::readData(IStreamBase*);
template void ScriptCommand<Data::CineFadeIn>::readData(IStreamBase*);
template void ScriptCommand<Data::SystemPlaySfx>::readData(IStreamBase*);
template void ScriptCommand<Data::SystemStopSfx>::readData(IStreamBase*);
template void ScriptCommand<Data::SystemRandom>::readData(IStreamBase*);
template void ScriptCommand<Data::SystemRepeatRandom>::readData(IStreamBase*);
template void ScriptCommand<Data::TimeSet>::readData(IStreamBase*);
template void ScriptCommand<Data::TutorialPop>::readData(IStreamBase*);
template void ScriptCommand<Data::TutorialShow>::readData(IStreamBase*);
template void ScriptCommand<Data::VarSet>::readData(IStreamBase*);
template void ScriptCommand<Data::VarWait>::readData(IStreamBase*);
template void ScriptCommand<Data::CamToggleSniperScope>::readData(IStreamBase*);
template void ScriptCommand<Data::ControlsSetLock>::readData(IStreamBase*);
template void ScriptCommand<Data::CineStart>::readData(IStreamBase*);
template void ScriptCommand<Data::FactionStatus>::readData(IStreamBase*);
template void ScriptCommand<Data::StoryWaitWantedLevel>::readData(IStreamBase*);
template void ScriptCommand<Data::StoryLockWantedLevel>::readData(IStreamBase*);
template void ScriptCommand<Data::SystemSpawnEnable>::readData(IStreamBase*);
template void ScriptCommand<Data::SystemWaitForStreaming>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorAttack>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorDie>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorGoTo>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorStartHurdle>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorUpdateHurdle>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorStartClimb>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorExitClimb>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorDrive>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorGetIn>::readData(IStreamBase*);
