// Reconstructed from Miami retail assembly.
// ScriptCommand<T>::readData for records whose only serialized field is the
// int at +12: read it with StreamReader::readAs<int>, then byte-swap it on a
// big-endian host (the same inline swap as ASpriteData's record swaps).
class IStreamBase;

struct StreamReader {
    template <class T> static void readAs(IStreamBase* stream, T* value);
};

template <class T> inline void swapOnBigEndian(T& value)
{
    int endian = 1;
    if (*reinterpret_cast<char*>(&endian) == 0) {
        char* first = reinterpret_cast<char*>(&value);
        char* last = first + sizeof(T) - 1;
        while (first < last) {
            *first = *first ^ *last;
            *last ^= *first;
            *first ^= *last;
            ++first;
            --last;
        }
    }
}

namespace Data {
struct TutorialHide;
struct RaceWaitEnded;
struct StoryWaitEscape;
struct StoryRemAllFail;
struct ScriptRewindStop;
struct PlayerRestorePosition;
struct PlayerStorePosition;
struct MissionStop;
struct ItemRemoveAll;
struct GameSave;
struct CineStop;
struct ActorDriveWell;
struct ActorDriveBad;
}

template <class T>
class ScriptCommand {
public:
    void readData(IStreamBase* stream);

private:
    unsigned char unknown0[12];
    int value; // +12
};

template <class T>
void ScriptCommand<T>::readData(IStreamBase* stream)
{
    StreamReader::readAs(stream, &value);
    swapOnBigEndian(value);
}

template void ScriptCommand<Data::TutorialHide>::readData(IStreamBase*);
template void ScriptCommand<Data::RaceWaitEnded>::readData(IStreamBase*);
template void ScriptCommand<Data::StoryWaitEscape>::readData(IStreamBase*);
template void ScriptCommand<Data::StoryRemAllFail>::readData(IStreamBase*);
template void ScriptCommand<Data::ScriptRewindStop>::readData(IStreamBase*);
template void ScriptCommand<Data::PlayerRestorePosition>::readData(IStreamBase*);
template void ScriptCommand<Data::PlayerStorePosition>::readData(IStreamBase*);
template void ScriptCommand<Data::MissionStop>::readData(IStreamBase*);
template void ScriptCommand<Data::ItemRemoveAll>::readData(IStreamBase*);
template void ScriptCommand<Data::GameSave>::readData(IStreamBase*);
template void ScriptCommand<Data::CineStop>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorDriveWell>::readData(IStreamBase*);
template void ScriptCommand<Data::ActorDriveBad>::readData(IStreamBase*);
