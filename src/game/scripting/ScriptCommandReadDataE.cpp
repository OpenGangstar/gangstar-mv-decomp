// Reconstructed from Miami retail assembly.
// ScriptCommand<T>::readData forwards to the command's data record, which is
// stored at +8. Only the explicitly instantiated readData bodies are emitted.
class IStreamBase;

namespace Data {
struct HudHighlight {
    void read(IStreamBase* stream);
};
struct MissionStart {
    void read(IStreamBase* stream);
};
struct MissionObjective {
    void read(IStreamBase* stream);
};
struct MissionChapterEndAchievement {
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

template void ScriptCommand<Data::HudHighlight>::readData(IStreamBase*);
template void ScriptCommand<Data::MissionStart>::readData(IStreamBase*);
template void ScriptCommand<Data::MissionObjective>::readData(IStreamBase*);
template void ScriptCommand<Data::MissionChapterEndAchievement>::readData(IStreamBase*);
