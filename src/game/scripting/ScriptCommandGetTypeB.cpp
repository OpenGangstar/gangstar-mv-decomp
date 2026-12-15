// Reconstructed from Miami retail assembly.
// ScriptCommand<T>::getType accessors; the command type is stored at +12.
// Partial ABI view: only the explicitly instantiated getType bodies are
// emitted.
namespace Data {
struct StoryWaitWantedLevel;
struct StoryDropWanted;
struct StoryRaiseWanted;
struct StorySetWanted;
struct ScriptUnlock;
struct ScriptRewindStop;
struct ScriptPlay;
struct ScriptLock;
struct ScriptAssign;
struct PropAttach;
struct PlayerWaitForTargetInSniperSight;
struct PlayerSwitch;
struct PlayerRestorePosition;
struct PlayerStorePosition;
struct ObjectPlayVFX;
struct ObjectPlaySFX;
struct ObjectSetPath;
struct ObjectApplyDamage;
struct ObjectDisableCollisions;
struct ObjectEnableCollisions;
struct ObjectToProtect;
struct ObjectToEscape;
struct ObjectSetNearestWaterEdgeDestination;
struct ObjectSetRandomDestination;
struct ObjectStop;
struct ObjectSetProperty;
struct ObjectSetBehavior;
struct ObjectRelease;
struct ObjectMoveTo;
struct ObjectEnable;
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

template int ScriptCommand<Data::StoryWaitWantedLevel>::getType() const;
template int ScriptCommand<Data::StoryDropWanted>::getType() const;
template int ScriptCommand<Data::StoryRaiseWanted>::getType() const;
template int ScriptCommand<Data::StorySetWanted>::getType() const;
template int ScriptCommand<Data::ScriptUnlock>::getType() const;
template int ScriptCommand<Data::ScriptRewindStop>::getType() const;
template int ScriptCommand<Data::ScriptPlay>::getType() const;
template int ScriptCommand<Data::ScriptLock>::getType() const;
template int ScriptCommand<Data::ScriptAssign>::getType() const;
template int ScriptCommand<Data::PropAttach>::getType() const;
template int ScriptCommand<Data::PlayerWaitForTargetInSniperSight>::getType() const;
template int ScriptCommand<Data::PlayerSwitch>::getType() const;
template int ScriptCommand<Data::PlayerRestorePosition>::getType() const;
template int ScriptCommand<Data::PlayerStorePosition>::getType() const;
template int ScriptCommand<Data::ObjectPlayVFX>::getType() const;
template int ScriptCommand<Data::ObjectPlaySFX>::getType() const;
template int ScriptCommand<Data::ObjectSetPath>::getType() const;
template int ScriptCommand<Data::ObjectApplyDamage>::getType() const;
template int ScriptCommand<Data::ObjectDisableCollisions>::getType() const;
template int ScriptCommand<Data::ObjectEnableCollisions>::getType() const;
template int ScriptCommand<Data::ObjectToProtect>::getType() const;
template int ScriptCommand<Data::ObjectToEscape>::getType() const;
template int ScriptCommand<Data::ObjectSetNearestWaterEdgeDestination>::getType() const;
template int ScriptCommand<Data::ObjectSetRandomDestination>::getType() const;
template int ScriptCommand<Data::ObjectStop>::getType() const;
template int ScriptCommand<Data::ObjectSetProperty>::getType() const;
template int ScriptCommand<Data::ObjectSetBehavior>::getType() const;
template int ScriptCommand<Data::ObjectRelease>::getType() const;
template int ScriptCommand<Data::ObjectMoveTo>::getType() const;
template int ScriptCommand<Data::ObjectEnable>::getType() const;
