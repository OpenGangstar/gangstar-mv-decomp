// Reconstructed from Miami retail assembly.
// Data::*::read for script-command records holding one int at +4 and, for
// the second group, a bool at +8. Ints are byte-swapped on big-endian hosts.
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

struct ScriptCommandPure {
    void read(IStreamBase* stream);

    unsigned char unknown0[4];
    int value; // +4
};

void ScriptCommandPure::read(IStreamBase* stream)
{
    StreamReader::readAs(stream, &value);
    swapOnBigEndian(value);
}

struct ActorDriveBad {
    void read(IStreamBase* stream);

    unsigned char unknown0[4];
    int value; // +4
};

void ActorDriveBad::read(IStreamBase* stream)
{
    StreamReader::readAs(stream, &value);
    swapOnBigEndian(value);
}

struct ActorDriveWell {
    void read(IStreamBase* stream);

    unsigned char unknown0[4];
    int value; // +4
};

void ActorDriveWell::read(IStreamBase* stream)
{
    StreamReader::readAs(stream, &value);
    swapOnBigEndian(value);
}

struct CineStop {
    void read(IStreamBase* stream);

    unsigned char unknown0[4];
    int value; // +4
};

void CineStop::read(IStreamBase* stream)
{
    StreamReader::readAs(stream, &value);
    swapOnBigEndian(value);
}

struct GameSave {
    void read(IStreamBase* stream);

    unsigned char unknown0[4];
    int value; // +4
};

void GameSave::read(IStreamBase* stream)
{
    StreamReader::readAs(stream, &value);
    swapOnBigEndian(value);
}

struct ItemRemoveAll {
    void read(IStreamBase* stream);

    unsigned char unknown0[4];
    int value; // +4
};

void ItemRemoveAll::read(IStreamBase* stream)
{
    StreamReader::readAs(stream, &value);
    swapOnBigEndian(value);
}

struct MissionStop {
    void read(IStreamBase* stream);

    unsigned char unknown0[4];
    int value; // +4
};

void MissionStop::read(IStreamBase* stream)
{
    StreamReader::readAs(stream, &value);
    swapOnBigEndian(value);
}

struct PlayerStorePosition {
    void read(IStreamBase* stream);

    unsigned char unknown0[4];
    int value; // +4
};

void PlayerStorePosition::read(IStreamBase* stream)
{
    StreamReader::readAs(stream, &value);
    swapOnBigEndian(value);
}

struct PlayerRestorePosition {
    void read(IStreamBase* stream);

    unsigned char unknown0[4];
    int value; // +4
};

void PlayerRestorePosition::read(IStreamBase* stream)
{
    StreamReader::readAs(stream, &value);
    swapOnBigEndian(value);
}

struct ScriptRewindStop {
    void read(IStreamBase* stream);

    unsigned char unknown0[4];
    int value; // +4
};

void ScriptRewindStop::read(IStreamBase* stream)
{
    StreamReader::readAs(stream, &value);
    swapOnBigEndian(value);
}

struct StoryRemAllFail {
    void read(IStreamBase* stream);

    unsigned char unknown0[4];
    int value; // +4
};

void StoryRemAllFail::read(IStreamBase* stream)
{
    StreamReader::readAs(stream, &value);
    swapOnBigEndian(value);
}

struct StoryWaitEscape {
    void read(IStreamBase* stream);

    unsigned char unknown0[4];
    int value; // +4
};

void StoryWaitEscape::read(IStreamBase* stream)
{
    StreamReader::readAs(stream, &value);
    swapOnBigEndian(value);
}

struct RaceWaitEnded {
    void read(IStreamBase* stream);

    unsigned char unknown0[4];
    int value; // +4
};

void RaceWaitEnded::read(IStreamBase* stream)
{
    StreamReader::readAs(stream, &value);
    swapOnBigEndian(value);
}

struct TutorialHide {
    void read(IStreamBase* stream);

    unsigned char unknown0[4];
    int value; // +4
};

void TutorialHide::read(IStreamBase* stream)
{
    StreamReader::readAs(stream, &value);
    swapOnBigEndian(value);
}

struct CamToggleSniperScope {
    void read(IStreamBase* stream);

    unsigned char unknown0[4];
    int value; // +4
    bool flag; // +8
};

void CamToggleSniperScope::read(IStreamBase* stream)
{
    StreamReader::readAs(stream, &value);
    swapOnBigEndian(value);
    StreamReader::readAs(stream, &flag);
}

struct ControlsSetLock {
    void read(IStreamBase* stream);

    unsigned char unknown0[4];
    int value; // +4
    bool flag; // +8
};

void ControlsSetLock::read(IStreamBase* stream)
{
    StreamReader::readAs(stream, &value);
    swapOnBigEndian(value);
    StreamReader::readAs(stream, &flag);
}

struct CineStart {
    void read(IStreamBase* stream);

    unsigned char unknown0[4];
    int value; // +4
    bool flag; // +8
};

void CineStart::read(IStreamBase* stream)
{
    StreamReader::readAs(stream, &value);
    swapOnBigEndian(value);
    StreamReader::readAs(stream, &flag);
}

struct SystemSpawnEnable {
    void read(IStreamBase* stream);

    unsigned char unknown0[4];
    int value; // +4
    bool flag; // +8
};

void SystemSpawnEnable::read(IStreamBase* stream)
{
    StreamReader::readAs(stream, &value);
    swapOnBigEndian(value);
    StreamReader::readAs(stream, &flag);
}

struct SystemWaitForStreaming {
    void read(IStreamBase* stream);

    unsigned char unknown0[4];
    int value; // +4
    bool flag; // +8
};

void SystemWaitForStreaming::read(IStreamBase* stream)
{
    StreamReader::readAs(stream, &value);
    swapOnBigEndian(value);
    StreamReader::readAs(stream, &flag);
}

}
