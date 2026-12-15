// Reconstructed from Miami retail assembly.
// ScriptCommand<T>::readData forwards to the command's data record, which is
// stored at +8. Only the explicitly instantiated readData bodies are emitted.
class IStreamBase;

namespace Data {
struct MissionStoreID {
    void read(IStreamBase* stream);
};
struct ScriptLock {
    void read(IStreamBase* stream);
};
struct ScriptPlay {
    void read(IStreamBase* stream);
};
struct ScriptUnlock {
    void read(IStreamBase* stream);
};
struct StorySetWanted {
    void read(IStreamBase* stream);
};
struct StoryRaiseWanted {
    void read(IStreamBase* stream);
};
struct StoryDropWanted {
    void read(IStreamBase* stream);
};
struct StoryTimer {
    void read(IStreamBase* stream);
};
struct StoryWait {
    void read(IStreamBase* stream);
};
struct SystemPlayMusic {
    void read(IStreamBase* stream);
};
struct SystemStopMusic {
    void read(IStreamBase* stream);
};
struct ObjectApplyDamage {
    void read(IStreamBase* stream);
};
struct ObjectSetPath {
    void read(IStreamBase* stream);
};
struct ObjectPlaySFX {
    void read(IStreamBase* stream);
};
struct ObjectPlayVFX {
    void read(IStreamBase* stream);
};
struct PlayerSwitch {
    void read(IStreamBase* stream);
};
struct PlayerWaitForTargetInSniperSight {
    void read(IStreamBase* stream);
};
struct PropAttach {
    void read(IStreamBase* stream);
};
struct ScriptAssign {
    void read(IStreamBase* stream);
};
struct StoryWaitBeaten {
    void read(IStreamBase* stream);
};
struct StoryWaitCheckpoint {
    void read(IStreamBase* stream);
};
struct StoryWaitCheckpointVehicle {
    void read(IStreamBase* stream);
};
struct StoryWaitKilled {
    void read(IStreamBase* stream);
};
struct StoryWaitPhoto {
    void read(IStreamBase* stream);
};
struct StoryWaitStolen {
    void read(IStreamBase* stream);
};
struct SystemPreventSpawnInFrontOfVehicle {
    void read(IStreamBase* stream);
};
struct SystemDebug {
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

template void ScriptCommand<Data::MissionStoreID>::readData(IStreamBase*);
template void ScriptCommand<Data::ScriptLock>::readData(IStreamBase*);
template void ScriptCommand<Data::ScriptPlay>::readData(IStreamBase*);
template void ScriptCommand<Data::ScriptUnlock>::readData(IStreamBase*);
template void ScriptCommand<Data::StorySetWanted>::readData(IStreamBase*);
template void ScriptCommand<Data::StoryRaiseWanted>::readData(IStreamBase*);
template void ScriptCommand<Data::StoryDropWanted>::readData(IStreamBase*);
template void ScriptCommand<Data::StoryTimer>::readData(IStreamBase*);
template void ScriptCommand<Data::StoryWait>::readData(IStreamBase*);
template void ScriptCommand<Data::SystemPlayMusic>::readData(IStreamBase*);
template void ScriptCommand<Data::SystemStopMusic>::readData(IStreamBase*);
template void ScriptCommand<Data::ObjectApplyDamage>::readData(IStreamBase*);
template void ScriptCommand<Data::ObjectSetPath>::readData(IStreamBase*);
template void ScriptCommand<Data::ObjectPlaySFX>::readData(IStreamBase*);
template void ScriptCommand<Data::ObjectPlayVFX>::readData(IStreamBase*);
template void ScriptCommand<Data::PlayerSwitch>::readData(IStreamBase*);
template void ScriptCommand<Data::PlayerWaitForTargetInSniperSight>::readData(IStreamBase*);
template void ScriptCommand<Data::PropAttach>::readData(IStreamBase*);
template void ScriptCommand<Data::ScriptAssign>::readData(IStreamBase*);
template void ScriptCommand<Data::StoryWaitBeaten>::readData(IStreamBase*);
template void ScriptCommand<Data::StoryWaitCheckpoint>::readData(IStreamBase*);
template void ScriptCommand<Data::StoryWaitCheckpointVehicle>::readData(IStreamBase*);
template void ScriptCommand<Data::StoryWaitKilled>::readData(IStreamBase*);
template void ScriptCommand<Data::StoryWaitPhoto>::readData(IStreamBase*);
template void ScriptCommand<Data::StoryWaitStolen>::readData(IStreamBase*);
template void ScriptCommand<Data::SystemPreventSpawnInFrontOfVehicle>::readData(IStreamBase*);
template void ScriptCommand<Data::SystemDebug>::readData(IStreamBase*);
