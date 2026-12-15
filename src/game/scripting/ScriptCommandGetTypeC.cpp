// Reconstructed from Miami retail assembly.
// ScriptCommand<T>::getType accessors; the command type is stored at +12.
// Partial ABI view: only the explicitly instantiated getType bodies are
// emitted.
namespace Data {
struct ObjectDisable;
struct MissionStoreID;
struct MissionChapterEndAchievement;
struct MissionObjective;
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

template int ScriptCommand<Data::ObjectDisable>::getType() const;
template int ScriptCommand<Data::MissionStoreID>::getType() const;
template int ScriptCommand<Data::MissionChapterEndAchievement>::getType() const;
template int ScriptCommand<Data::MissionObjective>::getType() const;
