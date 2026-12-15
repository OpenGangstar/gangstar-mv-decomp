// Reconstructed from Miami retail assembly.
// ScriptCommand<T>::getType accessors; the command type is stored at +12.
// Partial ABI view: only the explicitly instantiated getType bodies are
// emitted.
namespace Data {
struct VarWait;
struct VarSet;
struct TutorialShow;
struct TutorialPop;
struct TutorialHide;
struct TimeSet;
struct RaceWaitEnded;
struct RaceAddRival;
struct RaceStart;
struct SystemDebug;
struct SystemWaitForStreaming;
struct SystemPreventSpawnInFrontOfVehicle;
struct SystemSpawnEnable;
struct SystemRepeatRandom;
struct SystemRandom;
struct SystemStopSfx;
struct SystemPlaySfx;
struct SystemStopMusic;
struct SystemPlayMusic;
struct StoryWaitStolen;
struct StoryWaitPhoto;
struct StoryWaitKilled;
struct StoryWaitCheckpointVehicle;
struct StoryWaitCheckpoint;
struct StoryWaitBeaten;
struct StoryWait;
struct StoryWaitEscape;
struct StoryTimer;
struct StoryRemAllFail;
struct StoryLockWantedLevel;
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

template int ScriptCommand<Data::VarWait>::getType() const;
template int ScriptCommand<Data::VarSet>::getType() const;
template int ScriptCommand<Data::TutorialShow>::getType() const;
template int ScriptCommand<Data::TutorialPop>::getType() const;
template int ScriptCommand<Data::TutorialHide>::getType() const;
template int ScriptCommand<Data::TimeSet>::getType() const;
template int ScriptCommand<Data::RaceWaitEnded>::getType() const;
template int ScriptCommand<Data::RaceAddRival>::getType() const;
template int ScriptCommand<Data::RaceStart>::getType() const;
template int ScriptCommand<Data::SystemDebug>::getType() const;
template int ScriptCommand<Data::SystemWaitForStreaming>::getType() const;
template int ScriptCommand<Data::SystemPreventSpawnInFrontOfVehicle>::getType() const;
template int ScriptCommand<Data::SystemSpawnEnable>::getType() const;
template int ScriptCommand<Data::SystemRepeatRandom>::getType() const;
template int ScriptCommand<Data::SystemRandom>::getType() const;
template int ScriptCommand<Data::SystemStopSfx>::getType() const;
template int ScriptCommand<Data::SystemPlaySfx>::getType() const;
template int ScriptCommand<Data::SystemStopMusic>::getType() const;
template int ScriptCommand<Data::SystemPlayMusic>::getType() const;
template int ScriptCommand<Data::StoryWaitStolen>::getType() const;
template int ScriptCommand<Data::StoryWaitPhoto>::getType() const;
template int ScriptCommand<Data::StoryWaitKilled>::getType() const;
template int ScriptCommand<Data::StoryWaitCheckpointVehicle>::getType() const;
template int ScriptCommand<Data::StoryWaitCheckpoint>::getType() const;
template int ScriptCommand<Data::StoryWaitBeaten>::getType() const;
template int ScriptCommand<Data::StoryWait>::getType() const;
template int ScriptCommand<Data::StoryWaitEscape>::getType() const;
template int ScriptCommand<Data::StoryTimer>::getType() const;
template int ScriptCommand<Data::StoryRemAllFail>::getType() const;
template int ScriptCommand<Data::StoryLockWantedLevel>::getType() const;
